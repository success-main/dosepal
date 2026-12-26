import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/app_lock_screen.dart';
import '../../features/auth/presentation/email_verification_screen.dart';
import '../../features/auth/presentation/firebase_setup_screen.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/pin_setup_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/sign_in_screen.dart';
import '../../features/caregivers/presentation/caregivers_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/inventory/presentation/inventory_screen.dart';
import '../../features/medications/presentation/medication_detail_screen.dart';
import '../../features/medications/presentation/medication_form_screen.dart';
import '../../features/medications/presentation/medications_screen.dart';
import '../../features/modules/phase_screens.dart';
import '../../features/notifications/presentation/notifications_centre_screen.dart';
import '../../features/onboarding/presentation/intro_onboarding_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/profile/presentation/change_password_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/profile/presentation/health_profile_screen.dart';
import '../../features/profile/presentation/help_centre_screen.dart';
import '../../features/profile/presentation/privacy_security_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/scheduling/presentation/schedule_calendar_screen.dart';
import '../../features/voice_call/presentation/voice_call_screen.dart';
import '../providers/app_providers.dart';
import 'app_routes.dart';
import 'app_shell_scaffold.dart';

class _RouterRefreshNotifier extends ChangeNotifier {
  void trigger() => notifyListeners();
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.onDispose(refresh.dispose);

  ref.listen(introSeenProvider, (_, _) => refresh.trigger());
  ref.listen(sessionProvider, (_, _) => refresh.trigger());
  ref.listen(appLockStateProvider, (_, _) => refresh.trigger());
  ref.listen(activeProfileProvider, (_, _) => refresh.trigger());

  return GoRouter(
    initialLocation: AppRoutes.loading,
    refreshListenable: refresh,
    redirect: (context, state) {
      final introSeen = ref.read(introSeenProvider);
      final session = ref.read(sessionProvider);
      final lock = ref.read(appLockStateProvider);
      final profileAsync = ref.read(activeProfileProvider);
      final loc = state.matchedLocation;

      if (loc == AppRoutes.firebaseSetup || loc == AppRoutes.introReplay) {
        return null;
      }

      if (introSeen == null || !session.isInitialized || !lock.isInitialized) {
        return loc == AppRoutes.loading ? null : AppRoutes.loading;
      }

      if (!session.isSignedIn) {
        if (!introSeen) {
          return loc == AppRoutes.intro ? null : AppRoutes.intro;
        }
        final onAuthRoute = loc == AppRoutes.signIn ||
            loc == AppRoutes.register ||
            loc == AppRoutes.forgotPassword;
        return onAuthRoute ? null : AppRoutes.signIn;
      }

      final user = session.user!;

      if (user.isCloudAuthenticated && !user.emailVerified) {
        return loc == AppRoutes.verifyEmail ? null : AppRoutes.verifyEmail;
      }

      if (lock.isLocked) {
        return loc == AppRoutes.appLock ? null : AppRoutes.appLock;
      }

      if (profileAsync.isLoading && !profileAsync.hasValue) {
        return loc == AppRoutes.loading ? null : AppRoutes.loading;
      }

      final profile = profileAsync.asData?.value;
      final needsOnboarding =
          profile == null || !profile.onboardingCompleted;

      if (needsOnboarding) {
        return loc == AppRoutes.onboarding ? null : AppRoutes.onboarding;
      }

      final onGate = loc == AppRoutes.loading ||
          loc == AppRoutes.signIn ||
          loc == AppRoutes.register ||
          loc == AppRoutes.forgotPassword ||
          loc == AppRoutes.verifyEmail ||
          loc == AppRoutes.appLock ||
          loc == AppRoutes.onboarding;
      if (onGate) return AppRoutes.home;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.loading,
        builder: (_, _) => const DosePalSplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.intro,
        builder: (_, _) => const IntroOnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.introReplay,
        builder: (_, _) => const IntroOnboardingScreen(replayMode: true),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (_, _) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, _) => const EmailVerificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.firebaseSetup,
        builder: (_, _) => const FirebaseSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.appLock,
        builder: (_, _) => const AppLockScreen(),
      ),
      GoRoute(
        path: AppRoutes.pinSetup,
        builder: (_, _) => const PinSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShellScaffold(
          location: state.matchedLocation,
          onNavigate: (route) => context.go(route),
          child: child,
        ),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: DashboardScreen()),
          ),
          GoRoute(
            path: AppRoutes.medications,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: MedicationsScreen()),
          ),
          GoRoute(
            path: AppRoutes.schedule,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: ScheduleCalendarScreen()),
          ),
          GoRoute(
            path: AppRoutes.reports,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: ReportsScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: ProfileScreen()),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.addMedication,
        builder: (_, state) => MedicationFormScreen(
          medicationId: state.uri.queryParameters['id'],
        ),
      ),
      GoRoute(
        path: '${AppRoutes.medicationDetail}/:id',
        builder: (_, state) => MedicationDetailScreen(
          medicationId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.voiceCall}/:reminderId',
        builder: (_, state) => VoiceCallScreen(
          reminderId: state.pathParameters['reminderId']!,
          initialAction: state.uri.queryParameters['action'],
          fallbackMedicationId: state.uri.queryParameters['medId'],
        ),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (_, _) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.changePassword,
        builder: (_, _) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.healthProfile,
        builder: (_, _) => const HealthProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.voiceCallSettings,
        builder: (_, _) => const VoiceCallSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.inventory,
        builder: (_, _) => const InventoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.caregivers,
        builder: (_, _) => const CaregiversScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, _) => const NotificationsCentreScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacySecurity,
        builder: (_, _) => const PrivacySecurityScreen(),
      ),
      GoRoute(
        path: AppRoutes.helpCentre,
        builder: (_, _) => const HelpCentreScreen(),
      ),
    ],
  );
});
