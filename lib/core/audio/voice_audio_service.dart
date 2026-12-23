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

/// Manages private Firebase Storage caching, offline `just_audio` playback,
/// and graceful on-device `flutter_tts` fallback when no cloud audio is cached.
class VoiceAudioService {
  VoiceAudioService({this._storage});

  final FirebaseStorage? _storage;
  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  final _statusController = StreamController<VoicePlaybackStatus>.broadcast();
  Stream<VoicePlaybackStatus> get statusStream => _statusController.stream;

  Future<void> _setStatus(VoicePlaybackStatus status) async {
    if (!_statusController.isClosed) _statusController.add(status);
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
  /// script with on-device TTS where supported.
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
      await _tts.setSpeechRate((clampedSpeed * 0.5).clamp(0.25, 0.85));
      await _tts.setVolume(clampedVolume);
      await _setStatus(
        const VoicePlaybackStatus(
          isPlaying: true,
          source: VoicePlaybackSource.onDeviceTtsFallback,
        ),
      );
      _tts.setCompletionHandler(() {
        _setStatus(
          const VoicePlaybackStatus(
            isPlaying: false,
            source: VoicePlaybackSource.onDeviceTtsFallback,
          ),
        );
      });
      await _tts.speak(script);
      return VoicePlaybackSource.onDeviceTtsFallback;
    } catch (e) {
      AppLogger.warning('VoiceAudioService', 'TTS fallback unavailable', e);
      await _setStatus(
        VoicePlaybackStatus(
          isPlaying: false,
          source: VoicePlaybackSource.none,
          errorMessage:
              'Voice playback is unavailable on this browser or device. Follow your written instructions below.',
        ),
      );
      return VoicePlaybackSource.none;
    }
  }

  Future<void> stop() async {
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
    await _player.dispose();
    await _statusController.close();
  }
}
