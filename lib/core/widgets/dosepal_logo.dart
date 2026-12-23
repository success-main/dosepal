import 'package:flutter/material.dart';

import '../theme/dosepal_colors.dart';

/// Official DosePal 3D glass emblem with automatic vector fallback for tests
/// or constrained environments where image assets aren't bundled.
class DosePalLogo extends StatelessWidget {
  const DosePalLogo({
    super.key,
    this.size = 40,
    this.showWordmark = false,
    this.lightForeground = false,
  });

  final double size;
  final bool showWordmark;
  final bool lightForeground;

  @override
  Widget build(BuildContext context) {
    final textColor = lightForeground
        ? DosePalColors.white
        : context.dpColors.textPrimary;

    final badge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.26),
        boxShadow: [
          BoxShadow(
            color: DosePalColors.electricBlue.withValues(alpha: 0.28),
            blurRadius: size * 0.32,
            offset: Offset(0, size * 0.08),
          ),
        ],
        border: Border.all(
          color: DosePalColors.cyan.withValues(alpha: 0.38),
          width: 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/dosepal_app_icon.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                DosePalColors.midnightNavy,
                DosePalColors.electricBlue,
              ],
            ),
          ),
          child: CustomPaint(painter: _DosePalGlyphPainter()),
        ),
      ),
    );

    if (!showWordmark) return badge;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'DosePal',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: textColor,
                      letterSpacing: -0.4,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              Text(
                'VoiceCall™ Care',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: lightForeground
                          ? DosePalColors.cyan
                          : context.dpColors.accentCyan,
                      letterSpacing: 0.3,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DosePalGlyphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final crossPaint = Paint()
      ..color = DosePalColors.white
      ..style = PaintingStyle.fill;
    final strokeW = w * 0.16;
    final armLen = w * 0.46;
    final r = Radius.circular(strokeW * 0.5);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.44, h * 0.5),
          width: strokeW,
          height: armLen,
        ),
        r,
      ),
      crossPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.44, h * 0.5),
          width: armLen,
          height: strokeW,
        ),
        r,
      ),
      crossPaint,
    );
    final wavePaint = Paint()
      ..color = DosePalColors.cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.065
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.44, h * 0.5), radius: w * 0.28),
      -0.75,
      1.5,
      false,
      wavePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
