import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// DosePal typography system: Manrope for headings, Inter for body text.
class DosePalTypography {
  const DosePalTypography._();

  static TextTheme buildTextTheme({
    required Color primary,
    required Color secondary,
    required Color muted,
    bool useGoogleFonts = true,
  }) {
    final baseBody = TextTheme(
      displaySmall: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.6,
        color: primary,
      ),
      headlineLarge: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.22,
        letterSpacing: -0.4,
        color: primary,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.3,
        color: primary,
      ),
      headlineSmall: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.3,
        letterSpacing: -0.2,
        color: primary,
      ),
      titleLarge: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: primary,
      ),
      titleMedium: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: primary,
      ),
      titleSmall: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: secondary,
      ),
      bodyLarge: TextStyle(
        fontSize: 15.5,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.48,
        color: secondary,
      ),
      bodySmall: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: muted,
      ),
      labelLarge: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.1,
        color: primary,
      ),
      labelMedium: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.15,
        color: secondary,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.35,
        color: muted,
      ),
    );

    if (!useGoogleFonts) {
      return baseBody;
    }

    final interTheme = GoogleFonts.interTextTheme(baseBody);
    TextStyle? heading(TextStyle? style) =>
        style == null ? null : GoogleFonts.manrope(textStyle: style);

    return interTheme.copyWith(
      displaySmall: heading(baseBody.displaySmall),
      headlineLarge: heading(baseBody.headlineLarge),
      headlineMedium: heading(baseBody.headlineMedium),
      headlineSmall: heading(baseBody.headlineSmall),
      titleLarge: heading(baseBody.titleLarge),
    );
  }
}
