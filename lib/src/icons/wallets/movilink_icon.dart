import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Movilink (Linkser Bolivia).
class MovilinkIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const MovilinkIcon({
    super.key,
    this.size = 24.0,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: const _MovilinkIconPainter(),
        ),
      ),
    );
  }
}

class _MovilinkIconPainter extends CustomPainter {
  const _MovilinkIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // 4 concentric white NFC/contactless arches centered above the "m".
  static final Path _wavesPath = Path()
    // Innermost arc
    ..moveTo(9.75, 11.75)
    ..quadraticBezierTo(12.0, 9.95, 14.25, 11.75)
    // Second arc
    ..moveTo(8.05, 10.1)
    ..quadraticBezierTo(12.0, 7.05, 15.95, 10.1)
    // Third arc
    ..moveTo(6.35, 8.45)
    ..quadraticBezierTo(12.0, 4.15, 17.65, 8.45)
    // Outermost arc
    ..moveTo(4.65, 6.75)
    ..quadraticBezierTo(12.0, 1.35, 19.35, 6.75);

  // Bold slightly italicized dark-slate lowercase "m".
  static final Path _mPath = Path()
    ..moveTo(5.65, 13.85)
    ..lineTo(8.12, 13.85)
    ..lineTo(7.98, 14.78)
    ..cubicTo(8.78, 14.0, 9.7, 13.65, 10.75, 13.65)
    ..cubicTo(11.75, 13.65, 12.48, 14.05, 12.88, 14.82)
    ..cubicTo(13.72, 14.0, 14.75, 13.65, 15.88, 13.65)
    ..cubicTo(17.52, 13.65, 18.48, 14.65, 18.2, 16.42)
    ..lineTo(17.48, 21.35)
    ..lineTo(14.95, 21.35)
    ..lineTo(15.62, 16.92)
    ..cubicTo(15.74, 16.1, 15.32, 15.65, 14.58, 15.65)
    ..cubicTo(13.85, 15.65, 13.32, 16.1, 13.2, 16.92)
    ..lineTo(12.55, 21.35)
    ..lineTo(10.02, 21.35)
    ..lineTo(10.68, 16.92)
    ..cubicTo(10.82, 16.1, 10.42, 15.65, 9.68, 15.65)
    ..cubicTo(8.92, 15.65, 8.38, 16.1, 8.24, 16.92)
    ..lineTo(7.58, 21.35)
    ..lineTo(5.05, 21.35)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF00B4CC)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final wavePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.48
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final mPaint = Paint()
      ..color = const Color(0xFF333F48)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.save();
    canvas.clipRRect(_badgeRect);
    canvas.drawPath(_wavesPath, wavePaint);
    canvas.drawPath(_mPath, mPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
