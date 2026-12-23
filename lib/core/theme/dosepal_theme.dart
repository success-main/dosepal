import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dosepal_colors.dart';
import 'dosepal_spacing.dart';
import 'dosepal_typography.dart';

/// Builds DosePal light and dark Material 3 themes with accessibility support.
class DosePalTheme {
  const DosePalTheme._();

  static ThemeData light({
    bool highContrast = false,
    bool useGoogleFonts = true,
  }) {
    final semantic = highContrast
        ? DosePalSemanticColors.light.copyWith(
            border: const Color(0xFF7B8FA8),
            textPrimary: const Color(0xFF000000),
            textSecondary: const Color(0xFF1E2B3D),
            textMuted: const Color(0xFF394A61),
          )
        : DosePalSemanticColors.light;

    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: highContrast
          ? const Color(0xFF0F56CC)
          : DosePalColors.electricBlue,
      onPrimary: DosePalColors.white,
      primaryContainer: DosePalColors.infoBlueSoftLight,
      onPrimaryContainer: DosePalColors.midnightNavy,
      secondary: highContrast ? const Color(0xFF06637A) : semantic.accentCyan,
      onSecondary: DosePalColors.white,
      secondaryContainer: const Color(0xFFE3F7FC),
      onSecondaryContainer: const Color(0xFF063A47),
      tertiary: DosePalColors.successGreen,
      onTertiary: DosePalColors.white,
      error: DosePalColors.errorRed,
      onError: DosePalColors.white,
      errorContainer: DosePalColors.errorRedSoftLight,
      onErrorContainer: const Color(0xFF6B1418),
      surface: DosePalColors.white,
      onSurface: semantic.textPrimary,
      onSurfaceVariant: semantic.textSecondary,
      outline: semantic.border,
      outlineVariant: const Color(0xFFE8EEF6),
      shadow: const Color(0x14071426),
      scrim: const Color(0x66071426),
      inverseSurface: DosePalColors.midnightNavy,
      onInverseSurface: DosePalColors.white,
      inversePrimary: DosePalColors.cyan,
    );

    final textTheme = DosePalTypography.buildTextTheme(
      primary: semantic.textPrimary,
      secondary: semantic.textSecondary,
      muted: semantic.textMuted,
      useGoogleFonts: useGoogleFonts,
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackground: DosePalColors.softBackground,
      semantic: semantic,
      textTheme: textTheme,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    );
  }

  static ThemeData dark({
    bool highContrast = false,
    bool useGoogleFonts = true,
  }) {
    final semantic = highContrast
        ? DosePalSemanticColors.dark.copyWith(
            border: const Color(0xFF5A759E),
            textPrimary: DosePalColors.white,
            textSecondary: const Color(0xFFD5E1F2),
            textMuted: const Color(0xFFAABED9),
          )
        : DosePalSemanticColors.dark;

    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: highContrast
          ? const Color(0xFF5BA0FF)
          : DosePalColors.electricBlue,
      onPrimary: highContrast
          ? DosePalColors.midnightNavy
          : DosePalColors.white,
      primaryContainer: DosePalColors.infoBlueSoftDark,
      onPrimaryContainer: const Color(0xFFDCEBFF),
      secondary: DosePalColors.cyan,
      onSecondary: DosePalColors.midnightNavy,
      secondaryContainer: DosePalColors.cyanSoft,
      onSecondaryContainer: const Color(0xFFD5F6FC),
      tertiary: semantic.success,
      onTertiary: DosePalColors.midnightNavy,
      error: semantic.error,
      onError: DosePalColors.midnightNavy,
      errorContainer: DosePalColors.errorRedSoftDark,
      onErrorContainer: const Color(0xFFFFD8DA),
      surface: DosePalColors.darkSurface,
      onSurface: semantic.textPrimary,
      onSurfaceVariant: semantic.textSecondary,
      outline: semantic.border,
      outlineVariant: const Color(0xFF1A2A45),
      shadow: const Color(0x4D000000),
      scrim: const Color(0x99000000),
      inverseSurface: DosePalColors.softBackground,
      onInverseSurface: DosePalColors.midnightNavy,
      inversePrimary: DosePalColors.electricBlue,
    );

    final textTheme = DosePalTypography.buildTextTheme(
      primary: semantic.textPrimary,
      secondary: semantic.textSecondary,
      muted: semantic.textMuted,
      useGoogleFonts: useGoogleFonts,
    );

    return _baseTheme(
      colorScheme: colorScheme,
      scaffoldBackground: DosePalColors.deepBackground,
      semantic: semantic,
      textTheme: textTheme,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    );
  }

  static ThemeData _baseTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required DosePalSemanticColors semantic,
    required TextTheme textTheme,
    required SystemUiOverlayStyle systemOverlayStyle,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      extensions: [semantic],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: systemOverlayStyle,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: semantic.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusLg),
          side: BorderSide(color: semantic.border, width: 1),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: semantic.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? DosePalColors.darkSurfaceElevated
            : DosePalColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DosePalSpacing.md,
          vertical: DosePalSpacing.sm + 2,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: semantic.textMuted),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: semantic.textSecondary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          borderSide: BorderSide(color: semantic.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          borderSide: BorderSide(color: semantic.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          borderSide: BorderSide(color: semantic.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          borderSide: BorderSide(color: semantic.error, width: 1.8),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: DosePalSpacing.lg),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: semantic.textPrimary,
          minimumSize: const Size(0, 48),
          side: BorderSide(color: semantic.border),
          padding: const EdgeInsets.symmetric(horizontal: DosePalSpacing.lg),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark
            ? DosePalColors.darkSurfaceElevated
            : DosePalColors.softBackground,
        selectedColor: colorScheme.primaryContainer,
        side: BorderSide(color: semantic.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusPill),
        ),
        labelStyle: textTheme.labelMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark
            ? DosePalColors.darkSurfaceElevated
            : DosePalColors.midnightNavy,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: DosePalColors.white,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DosePalSpacing.radiusXl),
          side: BorderSide(color: semantic.border),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(DosePalSpacing.radiusXl),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
        height: 70,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? colorScheme.primary : semantic.textMuted,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colorScheme.primary : semantic.textMuted,
            size: 22,
          );
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DosePalColors.white;
          return isDark ? semantic.textSecondary : DosePalColors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return isDark ? DosePalColors.darkBorder : const Color(0xFFC4D0E0);
        }),
      ),
    );
  }
}
