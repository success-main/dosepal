/// Canonical GoRouter paths for DosePal.
class AppRoutes {
  const AppRoutes._();

  static const String loading = '/loading';
  static const String intro = '/welcome';
  static const String introReplay = '/help-centre/tour';
  static const String signIn = '/auth/sign-in';
  static const String register = '/auth/register';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyEmail = '/auth/verify-email';
  static const String firebaseSetup = '/setup/firebase';
  static const String appLock = '/security/lock';
  static const String pinSetup = '/security/pin-setup';
  static const String onboarding = '/onboarding';

  // Primary shell destinations
  static const String home = '/';
  static const String medications = '/medications';
  static const String schedule = '/schedule';
  static const String reports = '/reports';
  static const String profile = '/profile';

  // Secondary destinations
  static const String addMedication = '/medications/add';
  static const String medicationDetail = '/medications/detail';
  static const String voiceCall = '/voice-call';
  static const String editProfile = '/profile/edit';
  static const String changePassword = '/profile/change-password';
  static const String healthProfile = '/health-profile';
  static const String voiceCallSettings = '/voice-call-settings';
  static const String inventory = '/inventory';
  static const String caregivers = '/caregivers';
  static const String notifications = '/notifications';
  static const String privacySecurity = '/privacy-security';
  static const String helpCentre = '/help-centre';
}
