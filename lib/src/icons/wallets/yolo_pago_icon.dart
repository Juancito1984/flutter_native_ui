import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Yolo Pago (Banco Ganadero Bolivia).
class YoloPagoIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const YoloPagoIcon({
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
          painter: const _YoloPagoIconPainter(),
        ),
      ),
    );
  }
}

class _YoloPagoIconPainter extends CustomPainter {
  const _YoloPagoIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Orange bottom hill inside the purple badge.
  static final Path _orangeHillPath = Path()
    ..moveTo(1.0, 21.55)
    ..quadraticBezierTo(12.0, 18.6, 23.0, 21.55)
    ..lineTo(23.0, 23.2)
    ..lineTo(1.0, 23.2)
    ..close();

  // Bold rounded white "yolo" wordmark.
  static final Path _yoloPath = Path()
    // "y"
    ..moveTo(4.78, 7.65)
    ..lineTo(6.28, 11.42)
    ..moveTo(7.72, 7.65)
    ..cubicTo(7.32, 9.65, 6.52, 11.75, 5.22, 13.02)
    // first "o"
    ..addOval(
      Rect.fromCenter(
          center: const Offset(10.55, 9.68), width: 3.1, height: 3.72),
    )
    // "l"
    ..moveTo(13.85, 5.72)
    ..lineTo(13.85, 11.55)
    // second "o"
    ..addOval(
      Rect.fromCenter(
          center: const Offset(17.15, 9.68), width: 3.1, height: 3.72),
    );

  // Clean lighter white "pago" wordmark aligned bottom-right.
  static final Path _pagoPath = Path()
    // "p"
    ..moveTo(9.45, 17.52)
    ..lineTo(9.45, 14.52)
    ..cubicTo(10.12, 14.22, 11.2, 14.42, 11.2, 15.42)
    ..cubicTo(11.2, 16.42, 10.12, 16.65, 9.45, 16.32)
    // "a"
    ..moveTo(12.2, 14.55)
    ..cubicTo(12.82, 14.28, 13.68, 14.48, 13.68, 15.25)
    ..lineTo(13.68, 16.45)
    ..moveTo(13.68, 15.48)
    ..cubicTo(12.85, 15.35, 12.1, 15.52, 12.1, 16.0)
    ..cubicTo(12.1, 16.48, 12.88, 16.62, 13.68, 16.28)
    // "g"
    ..addOval(
      Rect.fromCenter(
          center: const Offset(15.52, 15.42), width: 1.75, height: 1.9),
    )
    ..moveTo(16.4, 14.52)
    ..lineTo(16.4, 16.82)
    ..cubicTo(16.4, 17.52, 15.5, 17.75, 14.78, 17.42)
    // "o"
    ..addOval(
      Rect.fromCenter(
          center: const Offset(18.32, 15.45), width: 1.78, height: 1.98),
    );

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF7219C7)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final hillPaint = Paint()
      ..color = const Color(0xFFFF6B00)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final yoloPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.38
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final pagoPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.56
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);

    canvas.save();
    canvas.clipRRect(_badgeRect);
    canvas.drawPath(_orangeHillPath, hillPaint);
    canvas.drawPath(_yoloPath, yoloPaint);
    canvas.drawPath(_pagoPath, pagoPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
