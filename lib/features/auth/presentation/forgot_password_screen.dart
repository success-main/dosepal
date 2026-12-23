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

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  bool _submitting = false;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendReset() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      context.push(AppRoutes.firebaseSetup);
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await repo.sendPasswordResetEmail(_emailController.text);
      setState(() => _sent = true);
    } on AuthFailure catch (e) {
      setState(() => _error = e.message);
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
      appBar: AppBar(title: const Text('Account recovery')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                radius: DosePalSpacing.radiusXl,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Reset your password',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Enter your email address and Firebase Authentication will send a secure password reset link.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: DosePalSpacing.lg),
                      if (!bootstrap.isReady) ...[
                        InfoNoticeBanner(
                          icon: Icons.cloud_off_rounded,
                          title: 'Cloud auth not configured',
                          message:
                              'Password reset emails require an active Firebase project configuration.',
                          toneColor: colors.warningText,
                          backgroundColor: colors.warningSoft,
                          actionLabel: 'View setup guide',
                          onAction: () => context.push(AppRoutes.firebaseSetup),
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                      ],
                      if (_sent)
                        InfoNoticeBanner(
                          icon: Icons.mark_email_read_outlined,
                          title: 'Reset email requested',
                          message:
                              'If an account matches that address, a reset link has been sent. Check your inbox and spam folder.',
                          toneColor: colors.success,
                          backgroundColor: colors.successSoft,
                        )
                      else ...[
                        if (_error != null) ...[
                          InfoNoticeBanner(
                            icon: Icons.error_outline_rounded,
                            title: 'Could not send email',
                            message: _error!,
                            toneColor: colors.error,
                            backgroundColor: colors.errorSoft,
                          ),
                          const SizedBox(height: DosePalSpacing.md),
                        ],
                        TextFormField(
                          controller: _emailController,
                          enabled: bootstrap.isReady && !_submitting,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.email,
                          decoration: const InputDecoration(
                            labelText: 'Email address',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.lg),
                        FilledButton(
                          onPressed: _submitting ? null : _sendReset,
                          child: Text(
                            bootstrap.isReady
                                ? 'Send Reset Link'
                                : 'View Firebase Setup',
                          ),
                        ),
                      ],
                      const SizedBox(height: DosePalSpacing.sm),
                      TextButton(
                        onPressed: () => context.pop(),
                        child: const Text('Back to sign in'),
                      ),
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
