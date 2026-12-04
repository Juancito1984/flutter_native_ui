import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de alcancía de ahorro.
class PiggyBankIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PiggyBankIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFEC407A));
    final goldAccent = secondaryColor ?? const Color(0xFFFFCA28);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PiggyBankPainter(
            primaryColor: primary,
            accentColor: goldAccent,
          ),
        ),
      ),
    );
  }
}

class _PiggyBankPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PiggyBankPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Continuous piggy bank silhouette with ear, snout, belly, and legs.
  static final Path _pigBodyPath = Path()
    ..moveTo(4.4, 13.0)
    ..cubicTo(4.4, 9.2, 7.6, 6.8, 11.8, 6.8)
    ..lineTo(13.8, 6.9)
    // Pointed ear
    ..lineTo(15.2, 4.6)
    ..quadraticBezierTo(16.6, 5.2, 16.4, 7.8)
    // Forehead to snout
    ..cubicTo(17.8, 8.5, 18.8, 9.7, 19.2, 11.0)
    ..lineTo(20.6, 11.4)
    ..quadraticBezierTo(21.2, 11.6, 21.2, 12.6)
    ..lineTo(21.2, 13.4)
    ..quadraticBezierTo(21.2, 14.3, 20.5, 14.5)
    ..lineTo(19.0, 14.8)
    ..cubicTo(18.6, 16.0, 17.8, 16.8, 16.8, 17.4)
    // Front leg
    ..lineTo(16.8, 19.8)
    ..quadraticBezierTo(16.8, 20.4, 16.0, 20.4)
    ..lineTo(15.2, 20.4)
    ..quadraticBezierTo(14.5, 20.4, 14.5, 19.6)
    ..lineTo(14.3, 18.2)
    // Belly
    ..lineTo(9.9, 18.2)
    // Rear leg
    ..lineTo(9.7, 19.6)
    ..quadraticBezierTo(9.6, 20.4, 8.9, 20.4)
    ..lineTo(8.1, 20.4)
    ..quadraticBezierTo(7.4, 20.4, 7.4, 19.8)
    ..lineTo(7.4, 17.4)
    ..cubicTo(5.5, 16.4, 4.4, 14.8, 4.4, 13.0)
    ..close();

  // Curly tail.
  static final Path _tailPath = Path()
    ..moveTo(4.4, 12.4)
    ..cubicTo(2.6, 12.2, 2.2, 10.3, 3.4, 9.9)
    ..cubicTo(4.2, 9.6, 4.4, 10.8, 3.4, 11.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bodyFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final eyeFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final coinFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Gold coin dropping into the slot
    canvas.drawCircle(const Offset(11.2, 4.3), 2.1, coinFill);
    canvas.drawCircle(
      const Offset(11.2, 4.3),
      2.1,
      strokePaint..strokeWidth = 1.1,
    );

    // Piggy body & curly tail
    strokePaint.strokeWidth = 1.65;
    canvas.drawPath(_pigBodyPath, bodyFill);
    canvas.drawPath(_pigBodyPath, strokePaint);
    canvas.drawPath(_tailPath, strokePaint);

    // Eye & coin slot
    canvas.drawCircle(const Offset(16.6, 11.2), 0.95, eyeFill);
    canvas.drawLine(
      const Offset(9.5, 9.2),
      const Offset(12.9, 9.2),
      strokePaint..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _PiggyBankPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
