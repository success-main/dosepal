import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../domain/auth_models.dart';

class EmailVerificationScreen extends ConsumerStatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  ConsumerState<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends ConsumerState<EmailVerificationScreen> {
  bool _busy = false;
  String? _statusMessage;
  bool _isError = false;

  Future<void> _resend() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) return;
    setState(() {
      _busy = true;
      _statusMessage = null;
    });
    try {
      await repo.sendEmailVerification();
      setState(() {
        _isError = false;
        _statusMessage = 'Verification email sent. Check your inbox.';
      });
    } on AuthFailure catch (e) {
      setState(() {
        _isError = true;
        _statusMessage = e.message;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _checkStatus() async {
    setState(() {
      _busy = true;
      _statusMessage = null;
    });
    try {
      await ref.read(sessionProvider.notifier).refreshCloudUser();
      final verified = ref.read(sessionProvider).user?.emailVerified ?? false;
      if (!verified && mounted) {
        setState(() {
          _isError = false;
          _statusMessage =
              'Still waiting for verification. Click the link in your email first.';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(sessionProvider).user;
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                radius: DosePalSpacing.radiusXl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: colors.infoSoft,
                          borderRadius: BorderRadius.circular(
                            DosePalSpacing.radiusLg,
                          ),
                        ),
                        child: Icon(
                          Icons.mark_email_unread_outlined,
                          size: 30,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: DosePalSpacing.lg),
                    Text(
                      'Verify your email',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    Text(
                      'We sent a verification link to ${user?.email ?? 'your email address'}. Confirm your address to protect your health records and enable multi-device sync.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    if (_statusMessage != null) ...[
                      const SizedBox(height: DosePalSpacing.md),
                      InfoNoticeBanner(
                        icon: _isError
                            ? Icons.error_outline_rounded
                            : Icons.info_outline_rounded,
                        title: _isError ? 'Action failed' : 'Verification status',
                        message: _statusMessage!,
                        toneColor: _isError ? colors.error : colors.accentCyan,
                        backgroundColor:
                            _isError ? colors.errorSoft : colors.infoSoft,
                      ),
                    ],
                    const SizedBox(height: DosePalSpacing.lg),
                    FilledButton(
                      onPressed: _busy ? null : _checkStatus,
                      child: const Text('I Have Verified My Email'),
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    OutlinedButton(
                      onPressed: _busy ? null : _resend,
                      child: const Text('Resend Verification Email'),
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    TextButton(
                      onPressed: _busy
                          ? null
                          : () => ref.read(sessionProvider.notifier).signOut(),
                      child: const Text('Sign out'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
