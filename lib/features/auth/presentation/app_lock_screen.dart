import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/env_config.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({super.key});

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> {
  final List<String> _digits = [];
  bool _hasPin = false;
  bool _biometricEnabled = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    Future.microtask(_initLockMethods);
  }

  Future<void> _initLockMethods() async {
    final service = ref.read(appLockServiceProvider);
    final hasPin = await service.hasPin();
    final bio = await service.isBiometricEnabled();
    if (!mounted) return;
    setState(() {
      _hasPin = hasPin;
      _biometricEnabled = bio;
    });
    if (bio) {
      await _tryBiometric();
    }
  }

  Future<void> _tryBiometric() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final ok = await ref.read(appLockServiceProvider).authenticateBiometric();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      ref.read(appLockStateProvider.notifier).unlock();
    } else if (!_hasPin) {
      setState(() => _error = 'Biometric unlock was cancelled. Tap to retry.');
    }
  }

  Future<void> _onDigit(String digit) async {
    if (_busy || _digits.length >= EnvConfig.pinLength) return;
    setState(() {
      _digits.add(digit);
      _error = null;
    });
    if (_digits.length == EnvConfig.pinLength) {
      final pin = _digits.join();
      setState(() => _busy = true);
      final result = await ref.read(appLockServiceProvider).verifyPin(pin);
      if (!mounted) return;
      if (result.success) {
        ref.read(appLockStateProvider.notifier).unlock();
        return;
      }
      setState(() {
        _busy = false;
        _digits.clear();
        if (result.isLockedOut) {
          final secs = result.lockedUntil!.difference(DateTime.now()).inSeconds;
          _error = 'Too many attempts. Try again in ${secs.clamp(1, 999)}s.';
        } else {
          _error =
              'Incorrect PIN. ${result.remainingAttempts} attempt(s) left.';
        }
      });
    }
  }

  void _onBackspace() {
    if (_digits.isEmpty || _busy) return;
    setState(() => _digits.removeLast());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.dpColors;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const DosePalLogo(size: 56),
                  const SizedBox(height: DosePalSpacing.md),
                  Text('DosePal is Locked', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    _hasPin
                        ? 'Enter your 6-digit PIN or use biometrics to view your records.'
                        : 'Confirm your identity with biometrics to continue.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  if (_error != null) ...[
                    InfoNoticeBanner(
                      icon: Icons.lock_clock_outlined,
                      title: 'Unlock required',
                      message: _error!,
                      toneColor: colors.error,
                      backgroundColor: colors.errorSoft,
                    ),
                    const SizedBox(height: DosePalSpacing.md),
                  ],
                  if (_hasPin) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(EnvConfig.pinLength, (i) {
                        final filled = i < _digits.length;
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 7),
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: filled
                                ? theme.colorScheme.primary
                                : Colors.transparent,
                            border: Border.all(
                              color: filled
                                  ? theme.colorScheme.primary
                                  : colors.border,
                              width: 2,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: DosePalSpacing.xl),
                    _PinKeypad(
                      onDigit: _onDigit,
                      onBackspace: _onBackspace,
                      onBiometric: _biometricEnabled ? _tryBiometric : null,
                    ),
                  ] else if (_biometricEnabled) ...[
                    FilledButton.icon(
                      onPressed: _busy ? null : _tryBiometric,
                      icon: const Icon(Icons.fingerprint_rounded),
                      label: const Text('Unlock with Biometrics'),
                    ),
                  ],
                  const SizedBox(height: DosePalSpacing.lg),
                  TextButton(
                    onPressed: () =>
                        ref.read(sessionProvider.notifier).signOut(),
                    child: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PinKeypad extends StatelessWidget {
  const _PinKeypad({
    required this.onDigit,
    required this.onBackspace,
    this.onBiometric,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback? onBiometric;

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['bio', '0', 'del'],
    ];

    return Column(
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final key in row)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: _buildKey(context, key),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildKey(BuildContext context, String key) {
    final colors = context.dpColors;
    if (key == 'bio') {
      return SizedBox(
        width: 72,
        height: 60,
        child: onBiometric == null
            ? const SizedBox.shrink()
            : IconButton(
                tooltip: 'Use biometrics',
                onPressed: onBiometric,
                icon: const Icon(Icons.fingerprint_rounded, size: 28),
              ),
      );
    }
    if (key == 'del') {
      return SizedBox(
        width: 72,
        height: 60,
        child: IconButton(
          tooltip: 'Delete digit',
          onPressed: onBackspace,
          icon: const Icon(Icons.backspace_outlined, size: 24),
        ),
      );
    }
    return SizedBox(
      width: 72,
      height: 60,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          side: BorderSide(color: colors.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          onTap: () => onDigit(key),
          child: Center(
            child: Text(
              key,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? DosePalColors.white
                        : colors.textPrimary,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
