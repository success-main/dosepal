import 'dart:async';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../security/app_logger.dart';

enum VoicePlaybackSource {
  cachedCloudAudio,
  onDeviceTtsFallback,
  none,
}

class VoicePlaybackStatus {
  const VoicePlaybackStatus({
    required this.isPlaying,
    required this.source,
    this.errorMessage,
  });

  final bool isPlaying;
  final VoicePlaybackSource source;
  final String? errorMessage;

  static const VoicePlaybackStatus idle = VoicePlaybackStatus(
    isPlaying: false,
    source: VoicePlaybackSource.none,
  );
}

/// Manages looping offline incoming-call ringtone playback, private Firebase
/// Storage TTS audio caching, offline `just_audio` playback, and graceful
/// on-device `flutter_tts` fallback.
class VoiceAudioService {
  VoiceAudioService({this._storage});

  final FirebaseStorage? _storage;
  final AudioPlayer _ringPlayer = AudioPlayer();
  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  final _statusController = StreamController<VoicePlaybackStatus>.broadcast();
  Stream<VoicePlaybackStatus> get statusStream => _statusController.stream;

  bool _isRinging = false;
  bool get isRinging => _isRinging;

  Future<void> _setStatus(VoicePlaybackStatus status) async {
    if (!_statusController.isClosed) _statusController.add(status);
  }

  /// Starts looping the bundled offline DosePal incoming-call chime.
  /// Works on Android, iOS, and Web (subject to browser autoplay policy).
  Future<void> startRinging({double volume = 1.0}) async {
    if (_isRinging) return;
    _isRinging = true;
    try {
      await _player.stop();
      await _tts.stop();
      await _ringPlayer.setAsset('assets/audio/dosepal_ringtone.wav');
      await _ringPlayer.setLoopMode(LoopMode.one);
      await _ringPlayer.setVolume(volume.clamp(0.0, 1.0));
      unawaited(
        _ringPlayer.play().catchError((Object e) {
          AppLogger.info('VoiceAudioService', 'Ringtone autoplay deferred: $e');
        }),
      );
    } catch (e) {
      _isRinging = false;
      AppLogger.warning('VoiceAudioService', 'Could not start ringtone', e);
    }
  }

  /// Dynamically updates ringtone volume (e.g. Mute Ring button).
  Future<void> setRingVolume(double volume) async {
    try {
      await _ringPlayer.setVolume(volume.clamp(0.0, 1.0));
    } catch (_) {}
  }

  /// Stops looping incoming-call ringtone immediately.
  Future<void> stopRinging() async {
    _isRinging = false;
    try {
      await _ringPlayer.stop();
    } catch (_) {}
  }

  /// Downloads private audio bytes via authenticated Firebase Storage SDK
  /// (never public URLs) into application-private local storage.
  Future<String?> downloadAndCachePrivateAudio({
    required String uid,
    required String medicationId,
    required int version,
    required String storagePath,
  }) async {
    if (kIsWeb || _storage == null) return null;
    try {
      final ref = _storage.ref(storagePath);
      final bytes = await ref.getData(8 * 1024 * 1024);
      if (bytes == null || bytes.isEmpty) return null;

      final docs = await getApplicationSupportDirectory();
      final dir = Directory(p.join(docs.path, 'dosepal_voice_cache', uid));
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      final file = File(p.join(dir.path, '${medicationId}_v$version.mp3'));
      await file.writeAsBytes(bytes, flush: true);
      return file.path;
    } catch (e) {
      AppLogger.warning(
        'VoiceAudioService',
        'Could not cache cloud TTS audio; fallback TTS remains available',
        e,
      );
      return null;
    }
  }

  /// Plays cached audio if available offline; otherwise speaks the confirmed
  /// script with on-device TTS where supported. Always stops ringing first.
  Future<VoicePlaybackSource> playVoiceReminder({
    required String script,
    String? localCachePath,
    double speakingSpeed = 1.0,
    double volume = 1.0,
    String languageCode = 'en-US',
  }) async {
    await stop();
    final clampedVolume = volume.clamp(0.1, 1.0);
    final clampedSpeed = speakingSpeed.clamp(0.6, 1.5);

    // Tier 1: Cached private MP3 (native platforms only)
    if (!kIsWeb && localCachePath != null && localCachePath.isNotEmpty) {
      try {
        final file = File(localCachePath);
        if (await file.exists()) {
          await _player.setFilePath(file.path);
          await _player.setVolume(clampedVolume);
          await _player.setSpeed(clampedSpeed);
          await _setStatus(
            const VoicePlaybackStatus(
              isPlaying: true,
              source: VoicePlaybackSource.cachedCloudAudio,
            ),
          );
          await _player.play();
          await _setStatus(
            const VoicePlaybackStatus(
              isPlaying: false,
              source: VoicePlaybackSource.cachedCloudAudio,
            ),
          );
          return VoicePlaybackSource.cachedCloudAudio;
        }
      } catch (e) {
        AppLogger.warning(
          'VoiceAudioService',
          'Cached audio playback failed; falling back to on-device TTS',
          e,
        );
      }
    }

    // Tier 2: On-device TTS fallback
    try {
      await _tts.setLanguage(languageCode);
      // flutter_tts uses 1.0 as normal speed on Web, ~0.5 on Android/iOS.
      final ttsRate =
          kIsWeb ? clampedSpeed.clamp(0.6, 1.5) : (clampedSpeed * 0.5).clamp(0.25, 0.85);
      await _tts.setSpeechRate(ttsRate);
      await _tts.setVolume(clampedVolume);

      _tts.setCompletionHandler(() {
        unawaited(
          _setStatus(
            const VoicePlaybackStatus(
              isPlaying: false,
              source: VoicePlaybackSource.onDeviceTtsFallback,
            ),
          ),
        );
      });
      _tts.setCancelHandler(() {
        unawaited(
          _setStatus(
            const VoicePlaybackStatus(
              isPlaying: false,
              source: VoicePlaybackSource.onDeviceTtsFallback,
            ),
          ),
        );
      });
      _tts.setErrorHandler((dynamic _) {
        unawaited(
          _setStatus(
            const VoicePlaybackStatus(
              isPlaying: false,
              source: VoicePlaybackSource.none,
              errorMessage:
                  'Voice playback was interrupted. Read your confirmed instructions below.',
            ),
          ),
        );
      });

      await _setStatus(
        const VoicePlaybackStatus(
          isPlaying: true,
          source: VoicePlaybackSource.onDeviceTtsFallback,
        ),
      );
      await _tts.speak(script);
      return VoicePlaybackSource.onDeviceTtsFallback;
    } catch (e) {
      AppLogger.warning('VoiceAudioService', 'TTS fallback unavailable', e);
      await _setStatus(
        const VoicePlaybackStatus(
          isPlaying: false,
          source: VoicePlaybackSource.none,
          errorMessage:
              'Voice playback is unavailable on this browser or device. Follow your written instructions below.',
        ),
      );
      return VoicePlaybackSource.none;
    }
  }

  /// Dynamically adjusts active voice playback volume.
  Future<void> setVoiceVolume(double volume) async {
    final clamped = volume.clamp(0.0, 1.0);
    try {
      await _player.setVolume(clamped);
    } catch (_) {}
    try {
      await _tts.setVolume(clamped);
    } catch (_) {}
  }

  Future<void> stop() async {
    await stopRinging();
    try {
      await _player.stop();
    } catch (_) {}
    try {
      await _tts.stop();
    } catch (_) {}
    await _setStatus(VoicePlaybackStatus.idle);
  }

  Future<void> dispose() async {
    await stop();
    await _ringPlayer.dispose();
    await _player.dispose();
    await _statusController.close();
  }
}
