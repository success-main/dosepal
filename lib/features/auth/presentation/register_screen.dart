import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../domain/auth_models.dart';
import '../domain/validators.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _acceptedPrivacy = false;
  bool _obscurePassword = true;
  bool _submitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      context.push(AppRoutes.firebaseSetup);
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_acceptedPrivacy) {
      setState(
        () => _errorMessage =
            'Please acknowledge the privacy notice before creating an account.',
      );
      return;
    }

    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final user = await repo.registerWithEmail(
        fullName: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );
      ref.read(sessionProvider.notifier).setCloudUser(user);
    } on AuthFailure catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (_) {
      setState(() => _errorMessage = 'Account creation failed. Please retry.');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _signUpWithGoogle() async {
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

  @override
  Widget build(BuildContext context) {
    final bootstrap = ref.watch(firebaseBootstrapStateProvider);
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                radius: DosePalSpacing.radiusXl,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Start with DosePal',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Create your private account. Optional medical information can always be skipped.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: DosePalSpacing.lg),
                      if (!bootstrap.isReady) ...[
                        InfoNoticeBanner(
                          icon: Icons.info_outline_rounded,
                          title: 'Firebase setup required for cloud accounts',
                          message:
                              'Run `flutterfire configure` to enable email registration and verification. You can also use Local Offline Mode from the sign-in screen.',
                          toneColor: colors.warningText,
                          backgroundColor: colors.warningSoft,
                          actionLabel: 'Setup guide',
                          onAction: () => context.push(AppRoutes.firebaseSetup),
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                      ],
                      if (_errorMessage != null) ...[
                        InfoNoticeBanner(
                          icon: Icons.error_outline_rounded,
                          title: 'Registration issue',
                          message: _errorMessage!,
                          toneColor: colors.error,
                          backgroundColor: colors.errorSoft,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                      ],
                      TextFormField(
                        controller: _nameController,
                        enabled: bootstrap.isReady && !_submitting,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        validator: Validators.requiredName,
                        decoration: const InputDecoration(
                          labelText: 'Full name',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                      TextFormField(
                        controller: _emailController,
                        enabled: bootstrap.isReady && !_submitting,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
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
                        textInputAction: TextInputAction.next,
                        validator: Validators.password,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          helperText: '8+ characters with a letter and a number',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            tooltip: _obscurePassword
                                ? 'Show password'
                                : 'Hide password',
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                      TextFormField(
                        controller: _confirmController,
                        enabled: bootstrap.isReady && !_submitting,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        validator: (v) => v != _passwordController.text
                            ? 'Passwords do not match.'
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Confirm password',
                          prefixIcon: Icon(Icons.lock_reset_rounded),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.sm),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: _acceptedPrivacy,
                        onChanged: bootstrap.isReady && !_submitting
                            ? (v) =>
                                setState(() => _acceptedPrivacy = v ?? false)
                            : null,
                        title: Text(
                          'I consent to DosePal processing my account details for medication reminder services in line with its privacy notice.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                      FilledButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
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
                                    ? 'Create Account'
                                    : 'View Firebase Setup',
                              ),
                      ),
                      if (bootstrap.isReady &&
                          ref.watch(platformCapabilitiesProvider).supportsGoogleSignIn) ...[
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
                        OutlinedButton.icon(
                          onPressed: _submitting ? null : _signUpWithGoogle,
                          icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                          label: const Text('Sign up with Google'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
