import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../auth/domain/auth_models.dart';
import '../../auth/domain/validators.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await repo.changePassword(
        currentPassword: _currentCtrl.text,
        newPassword: _newCtrl.text,
      );
      final user = ref.read(sessionProvider).user;
      if (user != null) {
        await ref.read(dosePalDaoProvider).recordAuditEvent(
              uid: user.uid,
              category: 'security',
              action: 'password_changed',
              enqueueSync: user.isCloudAuthenticated,
            );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password updated successfully.')),
        );
        context.pop();
      }
    } on AuthFailure catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(sessionProvider).user;
    final colors = context.dpColors;
    final isCloud = user?.isCloudAuthenticated == true;

    return Scaffold(
      appBar: AppBar(title: const Text('Change Password')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                child: !isCloud
                    ? InfoNoticeBanner(
                        icon: Icons.offline_pin_outlined,
                        title: 'Local Offline Mode active',
                        message:
                            'Password changes apply to Firebase cloud accounts. To protect this local device, configure a 6-digit PIN or biometric lock in Privacy & Security.',
                        toneColor: colors.warningText,
                        backgroundColor: colors.warningSoft,
                      )
                    : Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_error != null) ...[
                              InfoNoticeBanner(
                                icon: Icons.error_outline_rounded,
                                title: 'Could not update password',
                                message: _error!,
                                toneColor: colors.error,
                                backgroundColor: colors.errorSoft,
                              ),
                              const SizedBox(height: DosePalSpacing.md),
                            ],
                            TextFormField(
                              controller: _currentCtrl,
                              obscureText: true,
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Enter your current password.'
                                  : null,
                              decoration: const InputDecoration(
                                labelText: 'Current password',
                              ),
                            ),
                            const SizedBox(height: DosePalSpacing.md),
                            TextFormField(
                              controller: _newCtrl,
                              obscureText: true,
                              validator: Validators.password,
                              decoration: const InputDecoration(
                                labelText: 'New password',
                              ),
                            ),
                            const SizedBox(height: DosePalSpacing.md),
                            TextFormField(
                              controller: _confirmCtrl,
                              obscureText: true,
                              validator: (v) => v != _newCtrl.text
                                  ? 'Passwords do not match.'
                                  : null,
                              decoration: const InputDecoration(
                                labelText: 'Confirm new password',
                              ),
                            ),
                            const SizedBox(height: DosePalSpacing.lg),
                            FilledButton(
                              onPressed: _saving ? null : _submit,
                              child: const Text('Update Password'),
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
