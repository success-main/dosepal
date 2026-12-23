import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Builds deterministic, privacy-respecting VoiceCall™ spoken scripts strictly
/// from user-confirmed medication details. Never invents dosage instructions.
class VoiceScriptBuilder {
  const VoiceScriptBuilder._();

  static String buildScript({
    required String userFirstName,
    required String medicationName,
    required String dosage,
    required String dosageUnit,
    required String confirmedInstructions,
    required bool privacyMode,
  }) {
    final safeName =
        userFirstName.trim().isEmpty ? 'there' : userFirstName.trim();
    if (privacyMode) {
      return 'Hello $safeName. This is your DosePal medication reminder. '
          'It is time for your scheduled medication. Please open DosePal and '
          'follow your saved instructions. Have you taken your medication?';
    }

    final cleanMed = medicationName.trim();
    final cleanDose = '${dosage.trim()} ${dosageUnit.trim()}'.trim();
    final cleanInstr = confirmedInstructions.trim();
    final instructionClause = cleanInstr.isEmpty
        ? 'Please follow your saved instruction.'
        : 'Your saved instruction says: $cleanInstr.';

    return 'Hello $safeName. This is your DosePal medication reminder. '
        'It is time for your scheduled medication, $cleanMed, $cleanDose. '
        '$instructionClause Have you taken your medication?';
  }

  /// Deterministic SHA-256 fingerprint so audio regenerates only when the
  /// spoken text, selected voice, speaking speed, or language changes.
  static String contentHash({
    required String script,
    required String voicePreference,
    required double speakingSpeed,
    required String languageCode,
  }) {
    final payload =
        '$languageCode|$voicePreference|${speakingSpeed.toStringAsFixed(2)}|$script';
    return sha256.convert(utf8.encode(payload)).toString();
  }
}
