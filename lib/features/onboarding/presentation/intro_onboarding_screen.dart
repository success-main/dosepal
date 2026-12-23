import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class _IntroSlide {
  const _IntroSlide({
    required this.badge,
    required this.badgeIcon,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.highlights,
    this.overlayIcon,
  });

  final String badge;
  final IconData badgeIcon;
  final String title;
  final String subtitle;
  final String imageAsset;
  final List<(IconData, String)> highlights;
  final IconData? overlayIcon;
}

const _slides = <_IntroSlide>[
  _IntroSlide(
    badge: 'INTELLIGENT CARE',
    badgeIcon: Icons.medication_rounded,
    title: 'Precision medication\nmanagement, reimagined.',
    subtitle:
        'Track prescriptions, complex courses, dosages, and refill stock inside one calm, ultra-fast healthcare workspace built for every screen.',
    imageAsset: 'assets/images/dosepal_hero_3d.jpg',
    highlights: [
      (Icons.calendar_month_rounded, '11 timezone & DST-safe schedule modes'),
      (Icons.inventory_2_rounded, 'Transparent stock & refill countdowns'),
      (Icons.picture_as_pdf_rounded, 'Printable PDF & CSV doctor reports'),
    ],
  ),
  _IntroSlide(
    badge: 'DOSEPAL VOICECALL™',
    badgeIcon: Icons.ring_volume_rounded,
    title: 'Spoken reminders\nthat feel unmistakably clear.',
    subtitle:
        'A simulated incoming-call experience reads your confirmed instructions aloud — with a disciplined two-attempt limit and zero false Taken logs.',
    imageAsset: 'assets/images/dosepal_onboarding_voice.jpg',
    highlights: [
      (Icons.graphic_eq_rounded, 'Cached audio playback + on-device TTS fallback'),
      (Icons.replay_rounded, 'Exactly one retry after 2 minutes if missed'),
      (Icons.verified_rounded, 'Answering never marks a dose taken automatically'),
    ],
  ),
  _IntroSlide(
    badge: 'OFFLINE-FIRST ENGINE',
    badgeIcon: Icons.offline_bolt_rounded,
    title: 'Reliable even when\nyour connection drops.',
    subtitle:
        'Every schedule, medication, dose outcome, and preference lives locally in SQLite first and synchronizes idempotently once you reconnect.',
    imageAsset: 'assets/images/dosepal_dashboard_banner.jpg',
    overlayIcon: Icons.cloud_done_rounded,
    highlights: [
      (Icons.storage_rounded, 'Local Drift/SQLite storage on Android, iOS & Web'),
      (Icons.sync_rounded, 'Conflict-safe outbox queue with retry backoff'),
      (Icons.devices_rounded, 'Consistent responsive layout on mobile & desktop'),
    ],
  ),
  _IntroSlide(
    badge: 'PRIVACY BY DESIGN',
    badgeIcon: Icons.shield_rounded,
    title: 'Your health data stays\nstrictly under your control.',
    subtitle:
        'Protected with optional biometric & PIN lock, lock-screen redaction, audit-trailed dose corrections, and owner-approved caregiver scopes.',
    imageAsset: 'assets/images/dosepal_voicecall_bg.jpg',
    overlayIcon: Icons.shield_rounded,
    highlights: [
      (Icons.fingerprint_rounded, 'Biometric unlock & salted SHA-256 6-digit PIN'),
      (Icons.visibility_off_rounded, 'Hide medication names on lock screens'),
      (Icons.group_rounded, 'Granular, revocable caregiver permissions'),
    ],
  ),
];

/// Flagship 3D visual onboarding showcase preceding sign-in (and replayable
/// anytime from the Help Centre). Uses strictly crisp vector icons and 3D art.
class IntroOnboardingScreen extends ConsumerStatefulWidget {
  const IntroOnboardingScreen({super.key, this.replayMode = false});

  final bool replayMode;

  @override
  ConsumerState<IntroOnboardingScreen> createState() =>
      _IntroOnboardingScreenState();
}

class _IntroOnboardingScreenState extends ConsumerState<IntroOnboardingScreen> {
  final PageController _pageController = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (widget.replayMode) {
      if (mounted) context.pop();
      return;
    }
    await ref.read(introSeenProvider.notifier).markSeen();
  }

  void _next() {
    if (_index < _slides.length - 1) {
      _pageController.nextPage(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _back() {
    if (_index > 0) {
      _pageController.previousPage(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final isLast = _index == _slides.length - 1;

    return Scaffold(
      backgroundColor: DosePalColors.midnightNavy,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with DosePal 3D emblem and Skip button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DosePalSpacing.lg,
                vertical: DosePalSpacing.sm,
              ),
              child: Row(
                children: [
                  const DosePalLogo(
                    size: 38,
                    showWordmark: true,
                    lightForeground: true,
                  ),
                  const Spacer(),
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: DosePalColors.darkTextSecondary,
                    ),
                    onPressed: _finish,
                    child: Text(widget.replayMode ? 'Close' : 'Skip'),
                  ),
                ],
              ),
            ),

            // Carousel body
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, idx) {
                  final slide = _slides[idx];
                  if (wide) {
                    return _WideSlideView(slide: slide);
                  }
                  return _MobileSlideView(slide: slide);
                },
              ),
            ),

            // Bottom indicator dots + responsive navigation controls
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DosePalSpacing.lg,
                DosePalSpacing.sm,
                DosePalSpacing.lg,
                DosePalSpacing.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_slides.length, (i) {
                        final active = i == _index;
                        return AnimatedContainer(
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 240),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: active
                                ? DosePalColors.cyan
                                : DosePalColors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(
                              DosePalSpacing.radiusPill,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: DosePalSpacing.md),
                    Row(
                      children: [
                        if (_index > 0)
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: DosePalColors.white,
                              side: BorderSide(
                                color:
                                    DosePalColors.white.withValues(alpha: 0.25),
                              ),
                            ),
                            onPressed: _back,
                            icon: const Icon(Icons.arrow_back_rounded, size: 18),
                            label: const Text('Back'),
                          )
                        else
                          const SizedBox(width: 1),
                        const Spacer(),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: DosePalColors.electricBlue,
                            foregroundColor: DosePalColors.white,
                            minimumSize: const Size(168, 52),
                          ),
                          onPressed: _next,
                          icon: Icon(
                            isLast
                                ? Icons.arrow_forward_rounded
                                : Icons.chevron_right_rounded,
                            size: 20,
                          ),
                          label: Text(
                            isLast
                                ? (widget.replayMode ? 'Done' : 'Get Started')
                                : 'Next',
                          ),
                        ),
                      ],
                    ),
                    if (!widget.replayMode) ...[
                      const SizedBox(height: DosePalSpacing.xs),
                      Text(
                        'DosePal is a medication tracking tool, not a diagnostic service.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: DosePalColors.darkTextMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WideSlideView extends StatelessWidget {
  const _WideSlideView({required this.slide});

  final _IntroSlide slide;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: DosePalSpacing.xl),
          child: Row(
            children: [
              Expanded(
                flex: 6,
                child: _SlideArtFrame(
                  assetPath: slide.imageAsset,
                  height: 420,
                  overlayIcon: slide.overlayIcon,
                ),
              ),
              const SizedBox(width: DosePalSpacing.xxxl),
              Expanded(
                flex: 5,
                child: SingleChildScrollView(
                  child: _SlideCopyBlock(slide: slide),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileSlideView extends StatelessWidget {
  const _MobileSlideView({required this.slide});

  final _IntroSlide slide;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: DosePalSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: DosePalSpacing.xs),
              _SlideArtFrame(
                assetPath: slide.imageAsset,
                height: 220,
                overlayIcon: slide.overlayIcon,
              ),
              const SizedBox(height: DosePalSpacing.lg),
              _SlideCopyBlock(slide: slide),
              const SizedBox(height: DosePalSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideArtFrame extends StatelessWidget {
  const _SlideArtFrame({
    required this.assetPath,
    required this.height,
    this.overlayIcon,
  });

  final String assetPath;
  final double height;
  final IconData? overlayIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DosePalSpacing.radiusXl),
        border: Border.all(
          color: DosePalColors.cyan.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: DosePalColors.electricBlue.withValues(alpha: 0.18),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            assetPath,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: DosePalColors.darkSurface,
              child: const Center(
                child: Icon(
                  Icons.health_and_safety_rounded,
                  size: 64,
                  color: DosePalColors.cyan,
                ),
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color(0x55071426),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          if (overlayIcon != null)
            Center(
              child: Container(
                width: height > 300 ? 132 : 96,
                height: height > 300 ? 132 : 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      DosePalColors.electricBlue.withValues(alpha: 0.35),
                      DosePalColors.midnightNavy.withValues(alpha: 0.65),
                    ],
                  ),
                  border: Border.all(
                    color: DosePalColors.cyan.withValues(alpha: 0.55),
                    width: 1.6,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: DosePalColors.cyan.withValues(alpha: 0.28),
                      blurRadius: 36,
                    ),
                  ],
                ),
                child: Icon(
                  overlayIcon,
                  size: height > 300 ? 60 : 44,
                  color: DosePalColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SlideCopyBlock extends StatelessWidget {
  const _SlideCopyBlock({required this.slide});

  final _IntroSlide slide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusBadge(
          label: slide.badge,
          color: DosePalColors.cyan,
          backgroundColor: DosePalColors.cyan.withValues(alpha: 0.14),
          icon: slide.badgeIcon,
        ),
        const SizedBox(height: DosePalSpacing.md),
        Text(
          slide.title,
          style: theme.textTheme.headlineLarge?.copyWith(
            color: DosePalColors.white,
            fontSize: 28,
            height: 1.18,
          ),
        ),
        const SizedBox(height: DosePalSpacing.sm),
        Text(
          slide.subtitle,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: DosePalColors.darkTextSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: DosePalSpacing.lg),
        for (final item in slide.highlights) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(
              horizontal: DosePalSpacing.sm,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: DosePalColors.darkSurfaceElevated.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
              border: Border.all(
                color: DosePalColors.darkBorder,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: DosePalColors.electricBlue.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(DosePalSpacing.radiusSm),
                  ),
                  child: Icon(
                    item.$1,
                    size: 18,
                    color: DosePalColors.cyan,
                  ),
                ),
                const SizedBox(width: DosePalSpacing.sm),
                Expanded(
                  child: Text(
                    item.$2,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: DosePalColors.darkTextPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
