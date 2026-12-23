import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/env_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key});

  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _savePin() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(appLockServiceProvider).setPin(_pinController.text);
      final user = ref.read(sessionProvider).user;
      if (user != null) {
        await ref.read(dosePalDaoProvider).recordAuditEvent(
              uid: user.uid,
              category: 'security',
              action: 'pin_lock_configured',
              enqueueSync: user.isCloudAuthenticated,
            );
      }
      await ref.read(appLockStateProvider.notifier).refreshConfiguration();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('6-digit PIN saved securely.')),
        );
        context.pop();
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configure App PIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Set a 6-digit PIN', style: theme.textTheme.headlineSmall),
                      const SizedBox(height: 6),
                      Text(
                        'Your PIN is stored using a random salt and stretched SHA-256 hash inside secure platform storage — never in plaintext.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: DosePalSpacing.lg),
                      if (_error != null) ...[
                        InfoNoticeBanner(
                          icon: Icons.error_outline_rounded,
                          title: 'Could not save PIN',
                          message: _error!,
                          toneColor: colors.error,
                          backgroundColor: colors.errorSoft,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                      ],
                      TextFormField(
                        controller: _pinController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        maxLength: EnvConfig.pinLength,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) =>
                            (v == null || v.length != EnvConfig.pinLength)
                                ? 'Enter exactly ${EnvConfig.pinLength} digits.'
                                : null,
                        decoration: const InputDecoration(
                          labelText: 'New PIN',
                          counterText: '',
                          prefixIcon: Icon(Icons.pin_outlined),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                      TextFormField(
                        controller: _confirmController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        maxLength: EnvConfig.pinLength,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) => v != _pinController.text
                            ? 'PINs do not match.'
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Confirm PIN',
                          counterText: '',
                          prefixIcon: Icon(Icons.lock_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.lg),
                      FilledButton(
                        onPressed: _saving ? null : _savePin,
                        child: const Text('Save PIN'),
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
