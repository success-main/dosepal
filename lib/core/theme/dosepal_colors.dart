import 'package:flutter/material.dart';

/// Official DosePal futuristic healthcare colour tokens.
class DosePalColors {
  const DosePalColors._();

  // Brand core
  static const Color midnightNavy = Color(0xFF071426);
  static const Color deepBackground = Color(0xFF0B1220);
  static const Color darkSurface = Color(0xFF111C30);
  static const Color darkSurfaceElevated = Color(0xFF16243D);
  static const Color darkBorder = Color(0xFF223453);

  static const Color electricBlue = Color(0xFF247BFF);
  static const Color electricBlueHover = Color(0xFF1A64D9);
  static const Color cyan = Color(0xFF36D9F5);
  static const Color cyanSoft = Color(0xFF173D52);

  // Light surfaces
  static const Color white = Color(0xFFFFFFFF);
  static const Color softBackground = Color(0xFFF4F7FB);
  static const Color lightSurfaceElevated = Color(0xFFFAFBFD);
  static const Color lightBorder = Color(0xFFDDE5F0);

  // Text hierarchy
  static const Color lightTextPrimary = Color(0xFF0A1628);
  static const Color lightTextSecondary = Color(0xFF4A5B73);
  static const Color lightTextMuted = Color(0xFF6B7C93);

  static const Color darkTextPrimary = Color(0xFFF2F6FC);
  static const Color darkTextSecondary = Color(0xFF9FB0C8);
  static const Color darkTextMuted = Color(0xFF7B8FA8);

  // Semantic statuses
  static const Color successGreen = Color(0xFF16A36A);
  static const Color successGreenSoftLight = Color(0xFFE6F7EF);
  static const Color successGreenSoftDark = Color(0xFF0F2D22);

  static const Color warningAmber = Color(0xFFF4A62A);
  static const Color warningAmberTextLight = Color(0xFF8A5400);
  static const Color warningAmberSoftLight = Color(0xFFFFF5E3);
  static const Color warningAmberSoftDark = Color(0xFF33250B);

  static const Color errorRed = Color(0xFFE5484D);
  static const Color errorRedSoftLight = Color(0xFFFDECEC);
  static const Color errorRedSoftDark = Color(0xFF351317);

  static const Color infoBlueSoftLight = Color(0xFFEAF2FF);
  static const Color infoBlueSoftDark = Color(0xFF122645);
}

/// Theme extension providing convenient access to DosePal semantic colors.
@immutable
class DosePalSemanticColors extends ThemeExtension<DosePalSemanticColors> {
  const DosePalSemanticColors({
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningText,
    required this.warningSoft,
    required this.error,
    required this.errorSoft,
    required this.infoSoft,
    required this.accentCyan,
    required this.glassTint,
  });

  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningText;
  final Color warningSoft;
  final Color error;
  final Color errorSoft;
  final Color infoSoft;
  final Color accentCyan;
  final Color glassTint;

  static const DosePalSemanticColors light = DosePalSemanticColors(
    surfaceElevated: DosePalColors.lightSurfaceElevated,
    border: DosePalColors.lightBorder,
    textPrimary: DosePalColors.lightTextPrimary,
    textSecondary: DosePalColors.lightTextSecondary,
    textMuted: DosePalColors.lightTextMuted,
    success: DosePalColors.successGreen,
    successSoft: DosePalColors.successGreenSoftLight,
    warning: DosePalColors.warningAmber,
    warningText: DosePalColors.warningAmberTextLight,
    warningSoft: DosePalColors.warningAmberSoftLight,
    error: DosePalColors.errorRed,
    errorSoft: DosePalColors.errorRedSoftLight,
    infoSoft: DosePalColors.infoBlueSoftLight,
    accentCyan: Color(0xFF0A84A3),
    glassTint: Color(0xD9FFFFFF),
  );

  static const DosePalSemanticColors dark = DosePalSemanticColors(
    surfaceElevated: DosePalColors.darkSurfaceElevated,
    border: DosePalColors.darkBorder,
    textPrimary: DosePalColors.darkTextPrimary,
    textSecondary: DosePalColors.darkTextSecondary,
    textMuted: DosePalColors.darkTextMuted,
    success: Color(0xFF28C986),
    successSoft: DosePalColors.successGreenSoftDark,
    warning: DosePalColors.warningAmber,
    warningText: Color(0xFFFFC86A),
    warningSoft: DosePalColors.warningAmberSoftDark,
    error: Color(0xFFFF6B70),
    errorSoft: DosePalColors.errorRedSoftDark,
    infoSoft: DosePalColors.infoBlueSoftDark,
    accentCyan: DosePalColors.cyan,
    glassTint: Color(0xCC111C30),
  );

  @override
  DosePalSemanticColors copyWith({
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningText,
    Color? warningSoft,
    Color? error,
    Color? errorSoft,
    Color? infoSoft,
    Color? accentCyan,
    Color? glassTint,
  }) {
    return DosePalSemanticColors(
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningText: warningText ?? this.warningText,
      warningSoft: warningSoft ?? this.warningSoft,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      infoSoft: infoSoft ?? this.infoSoft,
      accentCyan: accentCyan ?? this.accentCyan,
      glassTint: glassTint ?? this.glassTint,
    );
  }

  @override
  DosePalSemanticColors lerp(
    ThemeExtension<DosePalSemanticColors>? other,
    double t,
  ) {
    if (other is! DosePalSemanticColors) return this;
    return DosePalSemanticColors(
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningText: Color.lerp(warningText, other.warningText, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
      infoSoft: Color.lerp(infoSoft, other.infoSoft, t)!,
      accentCyan: Color.lerp(accentCyan, other.accentCyan, t)!,
      glassTint: Color.lerp(glassTint, other.glassTint, t)!,
    );
  }
}

extension DosePalColorsContext on BuildContext {
  DosePalSemanticColors get dpColors =>
      Theme.of(this).extension<DosePalSemanticColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? DosePalSemanticColors.dark
          : DosePalSemanticColors.light);
}
