import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../domain/auth_models.dart';
import '../domain/validators.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _submitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitEmail() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      context.push(AppRoutes.firebaseSetup);
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final user = await repo.signInWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      );
      ref.read(sessionProvider.notifier).setCloudUser(user);
    } on AuthFailure catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (_) {
      setState(
        () => _errorMessage = 'Could not sign in right now. Please try again.',
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _signInGoogle() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      context.push(AppRoutes.firebaseSetup);
      return;
    }
    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final user = await repo.signInWithGoogle();
      ref.read(sessionProvider.notifier).setCloudUser(user);
    } on AuthFailure catch (e) {
      setState(() => _errorMessage = e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _signInApple() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      context.push(AppRoutes.firebaseSetup);
      return;
    }
    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final user = await repo.signInWithApple();
      ref.read(sessionProvider.notifier).setCloudUser(user);
    } on AuthFailure catch (e) {
      setState(() => _errorMessage = e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _continueOffline() async {
    setState(() => _submitting = true);
    try {
      await ref.read(sessionProvider.notifier).startLocalOfflineWorkspace();
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bootstrap = ref.watch(firebaseBootstrapStateProvider);
    final caps = ref.watch(platformCapabilitiesProvider);
    final colors = context.dpColors;
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final authForm = DosePalCard(
      padding: const EdgeInsets.all(DosePalSpacing.xl),
      radius: DosePalSpacing.radiusXl,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!wide) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(DosePalSpacing.radiusLg),
                child: SizedBox(
                  height: 118,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/dosepal_hero_3d.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const ColoredBox(
                          color: DosePalColors.midnightNavy,
                        ),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xD9071426),
                              Color(0x66071426),
                            ],
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(DosePalSpacing.md),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: DosePalLogo(
                            size: 44,
                            showWordmark: true,
                            lightForeground: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: DosePalSpacing.lg),
            ],
            Text('Sign in to DosePal', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text(
              'Access your medication schedules, DosePal VoiceCall™ preferences, and history.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            if (!bootstrap.isReady) ...[
              InfoNoticeBanner(
                icon: Icons.cloud_off_rounded,
                title: 'Cloud backend not yet connected',
                message:
                    'Firebase project options have not been added yet. Configure Firebase for cloud sign-in and multi-device sync, or use Local Offline Mode on this device.',
                toneColor: colors.warningText,
                backgroundColor: colors.warningSoft,
                actionLabel: 'View Firebase setup guide',
                onAction: () => context.push(AppRoutes.firebaseSetup),
              ),
              const SizedBox(height: DosePalSpacing.md),
            ],
            if (_errorMessage != null) ...[
              InfoNoticeBanner(
                icon: Icons.error_outline_rounded,
                title: 'Unable to sign in',
                message: _errorMessage!,
                toneColor: colors.error,
                backgroundColor: colors.errorSoft,
              ),
              const SizedBox(height: DosePalSpacing.md),
            ],
            TextFormField(
              controller: _emailController,
              enabled: bootstrap.isReady && !_submitting,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: Validators.email,
              decoration: const InputDecoration(
                labelText: 'Email address',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: DosePalSpacing.md),
            TextFormField(
              controller: _passwordController,
              enabled: bootstrap.isReady && !_submitting,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _submitEmail(),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Enter your password.' : null,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _submitting
                    ? null
                    : () => context.push(AppRoutes.forgotPassword),
                child: const Text('Forgot password?'),
              ),
            ),
            const SizedBox(height: DosePalSpacing.xs),
            FilledButton(
              onPressed: _submitting ? null : _submitEmail,
              child: _submitting && bootstrap.isReady
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: DosePalColors.white,
                      ),
                    )
                  : Text(
                      bootstrap.isReady
                          ? 'Sign In'
                          : 'Configure Firebase to Sign In',
                    ),
            ),
            if (bootstrap.isReady &&
                (caps.supportsGoogleSignIn || caps.supportsAppleSignIn)) ...[
              const SizedBox(height: DosePalSpacing.md),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('or', style: theme.textTheme.bodySmall),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: DosePalSpacing.md),
              if (caps.supportsGoogleSignIn)
                OutlinedButton.icon(
                  onPressed: _submitting ? null : _signInGoogle,
                  icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                  label: const Text('Continue with Google'),
                ),
              if (caps.supportsAppleSignIn) ...[
                const SizedBox(height: DosePalSpacing.xs),
                OutlinedButton.icon(
                  onPressed: _submitting ? null : _signInApple,
                  icon: const Icon(Icons.apple_rounded, size: 20),
                  label: const Text('Continue with Apple'),
                ),
              ],
            ],
            const SizedBox(height: DosePalSpacing.md),
            OutlinedButton.icon(
              onPressed: _submitting ? null : _continueOffline,
              icon: const Icon(Icons.offline_pin_outlined, size: 20),
              label: const Text('Continue in Local Offline Mode'),
            ),
            const SizedBox(height: 6),
            Text(
              'Local Offline Mode stores your profile securely on this device in SQLite without cloud sync or fake account credentials.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: DosePalSpacing.md),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'New to DosePal?',
                  style: theme.textTheme.bodyMedium,
                ),
                TextButton(
                  onPressed: () => context.push(AppRoutes.register),
                  child: const Text('Create account'),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: wide
            ? Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: _AuthHeroPanel(),
                  ),
                  Expanded(
                    flex: 6,
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(DosePalSpacing.xxl),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: authForm,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(DosePalSpacing.md),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: authForm,
                  ),
                ),
              ),
      ),
    );
  }
}

class _AuthHeroPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/dosepal_hero_3d.jpg',
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              const ColoredBox(color: DosePalColors.midnightNavy),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xCC071426),
                Color(0xB80A1E3A),
                Color(0xE8071426),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(DosePalSpacing.xxxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const DosePalLogo(
                size: 46,
                showWordmark: true,
                lightForeground: true,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusBadge(
                    label: 'OFFLINE-FIRST DIGITAL HEALTH',
                    color: DosePalColors.cyan,
                    backgroundColor: DosePalColors.cyan.withValues(alpha: 0.16),
                    icon: Icons.verified_user_outlined,
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  Text(
                    'Never miss what\nmatters most.',
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: DosePalColors.white,
                      fontSize: 38,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  Text(
                    'Structured medication management paired with DosePal VoiceCall™ spoken reminders — built to stay dependable even when connectivity drops.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: DosePalColors.darkTextPrimary,
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.xl),
                  const _HeroFeature(
                    icon: Icons.ring_volume_outlined,
                    text: 'Personalised simulated incoming-call medication reminders',
                  ),
                  const SizedBox(height: DosePalSpacing.sm),
                  const _HeroFeature(
                    icon: Icons.offline_bolt_outlined,
                    text: 'Local SQLite storage with idempotent cloud sync',
                  ),
                  const SizedBox(height: DosePalSpacing.sm),
                  const _HeroFeature(
                    icon: Icons.shield_outlined,
                    text: 'Private by default with granular caregiver permissions',
                  ),
                ],
              ),
              Text(
                'DosePal is a medication tracking and reminder tool, not a diagnostic service.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: DosePalColors.darkTextSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroFeature extends StatelessWidget {
  const _HeroFeature({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: DosePalColors.cyan, size: 20),
        const SizedBox(width: DosePalSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: DosePalColors.darkTextPrimary,
                ),
          ),
        ),
      ],
    );
  }
}
