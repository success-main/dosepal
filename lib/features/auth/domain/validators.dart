/// Shared input validation rules for authentication, onboarding, and profile.
class Validators {
  const Validators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'Enter your email address.';
    if (!_emailRegex.hasMatch(v)) return 'Enter a valid email address.';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Enter your password.';
    if (v.length < 8) return 'Use at least 8 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(v) || !RegExp(r'\d').hasMatch(v)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  static String? requiredName(String? value, {String label = 'Full name'}) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'Enter your $label.';
    if (v.length < 2) return '$label must be at least 2 characters.';
    if (v.length > 120) return '$label must be 120 characters or fewer.';
    return null;
  }

  static String? optionalPhone(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return null;
    if (!RegExp(r'^[+\d\s()\-]{7,24}$').hasMatch(v)) {
      return 'Enter a valid phone number.';
    }
    return null;
  }
}
