import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de tractor agrícola e industrial.
class TractorIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const TractorIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = (color == null || secondaryColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final yellowAccent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _TractorPainter(
            primaryColor: primary,
            accentColor: yellowAccent,
          ),
        ),
      ),
    );
  }
}

class _TractorPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _TractorPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Engine hood & chassis above the wheel arches (no overlap with wheels).
  static final Path _hoodPath = Path()
    ..moveTo(11.4, 10.6)
    ..lineTo(18.0, 11.2)
    ..quadraticBezierTo(19.4, 11.4, 19.4, 12.8)
    ..lineTo(19.4, 14.3)
    ..lineTo(15.2, 14.3)
    ..quadraticBezierTo(14.5, 16.0, 12.2, 16.0)
    ..lineTo(11.6, 16.0)
    ..arcToPoint(
      const Offset(11.4, 10.6),
      radius: const Radius.circular(5.2),
      largeArc: false,
      clockwise: false,
    )
    ..close();

  // Rear fender arch curving cleanly above the large rear wheel.
  static final Path _fenderPath = Path()
    ..moveTo(2.7, 13.0)
    ..arcToPoint(
      const Offset(11.6, 12.5),
      radius: const Radius.circular(5.1),
      largeArc: false,
      clockwise: true,
    );

  // Cab roof & windshield pillars.
  static final Path _cabPath = Path()
    ..moveTo(4.0, 5.4)
    ..lineTo(11.6, 5.4)
    ..moveTo(5.2, 5.4)
    ..lineTo(4.8, 10.9)
    ..moveTo(10.8, 5.4)
    ..lineTo(12.2, 10.6);

  // Exhaust pipe.
  static final Path _exhaustPath = Path()
    ..moveTo(15.6, 10.9)
    ..lineTo(15.6, 7.2)
    ..quadraticBezierTo(15.6, 6.2, 14.5, 6.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bodyFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final wheelStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..isAntiAlias = true;

    // Hood fill & outline
    canvas.drawPath(_hoodPath, bodyFill);
    canvas.drawPath(_hoodPath, strokePaint);

    // Cab, fender arch, and exhaust
    canvas.drawPath(_cabPath, strokePaint);
    canvas.drawPath(_fenderPath, strokePaint);
    canvas.drawPath(_exhaustPath, strokePaint);

    // Big rear wheel (baseline y = 19.8)
    canvas.drawCircle(const Offset(7.0, 16.0), 3.8, wheelStroke);
    canvas.drawCircle(const Offset(7.0, 16.0), 1.35, bodyFill);

    // Small front wheel (baseline y = 19.8)
    canvas.drawCircle(
      const Offset(18.0, 17.5),
      2.3,
      wheelStroke..strokeWidth = 1.8,
    );
    canvas.drawCircle(const Offset(18.0, 17.5), 0.85, bodyFill);
  }

  @override
  bool shouldRepaint(covariant _TractorPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
