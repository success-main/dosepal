import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers/app_providers.dart';
import 'core/router/app_router.dart';
import 'core/theme/dosepal_theme.dart';

/// Root DosePal application widget integrating Riverpod theme, accessibility
/// text scaling, reduced-motion, lifecycle app-lock trigger, and GoRouter.
class DosePalApp extends ConsumerStatefulWidget {
  const DosePalApp({super.key, this.useGoogleFonts = true});

  final bool useGoogleFonts;

  @override
  ConsumerState<DosePalApp> createState() => _DosePalAppState();
}

class _DosePalAppState extends ConsumerState<DosePalApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      ref.read(appLockStateProvider.notifier).lockIfEnabled();
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final themeMode = ref.watch(themeModeProvider);
    final highContrast = settings?.highContrast ?? false;
    final userScale = (settings?.textScaleFactor ?? 1.0).clamp(0.9, 1.5);
    final reducedMotion = settings?.reducedMotion ?? false;

    return MaterialApp.router(
      title: 'DosePal',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: DosePalTheme.light(
        highContrast: highContrast,
        useGoogleFonts: widget.useGoogleFonts,
      ),
      darkTheme: DosePalTheme.dark(
        highContrast: highContrast,
        useGoogleFonts: widget.useGoogleFonts,
      ),
      routerConfig: router,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final combinedScale =
            (media.textScaler.scale(1.0) * userScale).clamp(0.85, 1.8);
        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(combinedScale),
            disableAnimations: media.disableAnimations || reducedMotion,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
