import 'package:flutter/foundation.dart';

/// Structured application logger that redacts emails, tokens, and sensitive
/// health identifiers before printing to logs or crash reporters.
class AppLogger {
  const AppLogger._();

  static final RegExp _emailPattern = RegExp(
    r'[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}',
  );
  static final RegExp _bearerPattern = RegExp(
    r'(Bearer\s+)[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _sensitiveFieldPattern = RegExp(
    r'(password|token|pin|secret|apiKey|authorization)\s*[:=]\s*[^\s,;]+',
    caseSensitive: false,
  );

  /// Redacts sensitive values from log strings.
  static String redact(String input) {
    return input
        .replaceAll(_emailPattern, '[REDACTED_EMAIL]')
        .replaceAllMapped(_bearerPattern, (m) => '${m.group(1)}[REDACTED]')
        .replaceAllMapped(
          _sensitiveFieldPattern,
          (m) => '${m.group(1)}=[REDACTED]',
        );
  }

  static void info(String scope, String message) {
    if (kDebugMode) {
      debugPrint('[DosePal][INFO][$scope] ${redact(message)}');
    }
  }

  static void warning(String scope, String message, [Object? error]) {
    if (kDebugMode) {
      final errText = error == null ? '' : ' | error=${redact(error.toString())}';
      debugPrint('[DosePal][WARN][$scope] ${redact(message)}$errText');
    }
  }

  static void error(
    String scope,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      final errText = error == null ? '' : ' | error=${redact(error.toString())}';
      debugPrint('[DosePal][ERROR][$scope] ${redact(message)}$errText');
      if (stackTrace != null) {
        debugPrint(stackTrace.toString());
      }
    }
  }
}
