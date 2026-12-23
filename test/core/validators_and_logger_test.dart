import 'package:dosepal/core/security/app_logger.dart';
import 'package:dosepal/features/auth/domain/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators', () {
    test('validates email addresses strictly', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('patient@dosepal.example'), isNull);
    });

    test('enforces password length and mixed character requirement', () {
      expect(Validators.password('short1'), isNotNull);
      expect(Validators.password('onlyletters'), isNotNull);
      expect(Validators.password('123456789'), isNotNull);
      expect(Validators.password('SafePass123'), isNull);
    });

    test('validates full name bounds', () {
      expect(Validators.requiredName(' '), isNotNull);
      expect(Validators.requiredName('A'), isNotNull);
      expect(Validators.requiredName('Ada Lovelace'), isNull);
    });

    test('validates optional phone numbers', () {
      expect(Validators.optionalPhone(''), isNull);
      expect(Validators.optionalPhone('+234 803 000 0000'), isNull);
      expect(Validators.optionalPhone('abc'), isNotNull);
    });
  });

  group('AppLogger.redact', () {
    test('redacts emails, bearer tokens, and secret key-value fields', () {
      const raw =
          'User ada@example.com failed with Authorization: Bearer secretToken123 password=MySecret1 pin: 123456';
      final redacted = AppLogger.redact(raw);

      expect(redacted, isNot(contains('ada@example.com')));
      expect(redacted, isNot(contains('secretToken123')));
      expect(redacted, isNot(contains('MySecret1')));
      expect(redacted, isNot(contains('123456')));
      expect(redacted, contains('[REDACTED_EMAIL]'));
      expect(redacted, contains('[REDACTED]'));
    });
  });
}
