import 'package:flutter/material.dart';

import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_logo.dart';

/// Animated DosePal brand splash displayed while secure storage, session,
/// app-lock, and Drift SQLite initialize. Uses zero emojis and respects
/// accessibility reduced-motion preferences.
class DosePalSplashScreen extends StatefulWidget {
  const DosePalSplashScreen({super.key});

  @override
  State<DosePalSplashScreen> createState() => _DosePalSplashScreenState();
}

class _DosePalSplashScreenState extends State<DosePalSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final disableMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      backgroundColor: DosePalColors.midnightNavy,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Subtle atmospheric 3D backdrop
          Opacity(
            opacity: 0.28,
            child: Image.asset(
              'assets/images/dosepal_voicecall_bg.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.1),
                radius: 0.9,
                colors: [
                  Color(0x66163B70),
                  Color(0xEE071426),
                  DosePalColors.deepBackground,
                ],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          final pulse = disableMotion ? 0.5 : _controller.value;
                          final ringScale = 1.0 + (pulse * 0.22);
                          return SizedBox(
                            width: 148,
                            height: 148,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Transform.scale(
                                  scale: ringScale + 0.14,
                                  child: Container(
                                    width: 112,
                                    height: 112,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: DosePalColors.cyan.withValues(
                                        alpha: 0.08 + (pulse * 0.06),
                                      ),
                                    ),
                                  ),
                                ),
                                Transform.scale(
                                  scale: ringScale,
                                  child: Container(
                                    width: 96,
                                    height: 96,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: DosePalColors.electricBlue
                                            .withValues(alpha: 0.45),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                                child!,
                              ],
                            ),
                          );
                        },
                        child: const DosePalLogo(size: 76),
                      ),
                      const SizedBox(height: DosePalSpacing.lg),
                      Text(
                        'DosePal',
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: DosePalColors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Offline-First Medication Care · VoiceCall™',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: DosePalColors.cyan,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.xxl),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          DosePalSpacing.radiusPill,
                        ),
                        child: SizedBox(
                          width: 180,
                          height: 4,
                          child: LinearProgressIndicator(
                            backgroundColor:
                                DosePalColors.white.withValues(alpha: 0.12),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              DosePalColors.cyan,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: DosePalSpacing.sm),
                      Text(
                        'Securing your local workspace',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: DosePalColors.darkTextMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
