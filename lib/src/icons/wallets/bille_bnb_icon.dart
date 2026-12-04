import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Bille BNB (Banco Nacional de Bolivia).
class BilleBnbIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const BilleBnbIcon({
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
          painter: const _BilleBnbIconPainter(),
        ),
      ),
    );
  }
}

class _BilleBnbIconPainter extends CustomPainter {
  const _BilleBnbIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Slanted bold white "B" (evenOdd for two inner counters).
  static final Path _bPath = Path()
    ..fillType = PathFillType.evenOdd
    ..moveTo(4.35, 8.75)
    ..lineTo(8.1, 8.0)
    ..cubicTo(9.45, 7.75, 10.05, 8.55, 9.75, 9.72)
    ..cubicTo(9.55, 10.42, 9.08, 10.85, 8.52, 11.08)
    ..cubicTo(9.42, 11.18, 9.85, 11.92, 9.52, 13.02)
    ..cubicTo(9.15, 14.22, 8.05, 14.78, 6.45, 15.1)
    ..lineTo(3.55, 15.68)
    ..lineTo(4.62, 9.35)
    ..quadraticBezierTo(4.68, 9.02, 4.35, 8.75)
    ..close()
    // Upper counter of "B"
    ..moveTo(5.98, 9.7)
    ..lineTo(5.72, 11.15)
    ..lineTo(7.15, 10.85)
    ..cubicTo(7.78, 10.72, 8.15, 10.35, 8.22, 9.88)
    ..cubicTo(8.28, 9.45, 7.98, 9.28, 7.38, 9.42)
    ..close()
    // Lower counter of "B"
    ..moveTo(5.52, 12.18)
    ..lineTo(5.22, 13.82)
    ..lineTo(6.78, 13.52)
    ..cubicTo(7.52, 13.38, 7.95, 12.98, 8.02, 12.42)
    ..cubicTo(8.08, 11.95, 7.75, 11.75, 7.05, 11.88)
    ..close();

  // Smooth connected slanted white "ille" following rising baseline.
  static final Path _illePath = Path()
    ..fillType = PathFillType.evenOdd
    // "i" stem with smooth rounded foot
    ..moveTo(10.05, 10.58)
    ..lineTo(11.42, 9.88)
    ..lineTo(10.82, 13.15)
    ..cubicTo(10.72, 13.68, 11.12, 13.78, 11.95, 13.32)
    ..lineTo(11.95, 14.08)
    ..cubicTo(10.62, 14.68, 9.48, 14.42, 9.65, 13.12)
    ..close()
    // First "l"
    ..moveTo(12.52, 7.38)
    ..lineTo(13.92, 7.08)
    ..lineTo(13.15, 12.48)
    ..cubicTo(13.06, 13.02, 13.45, 13.12, 14.28, 12.68)
    ..lineTo(14.28, 13.45)
    ..cubicTo(12.95, 14.05, 11.82, 13.82, 11.98, 12.45)
    ..close()
    // Second "l"
    ..moveTo(14.98, 6.88)
    ..lineTo(16.38, 6.58)
    ..lineTo(15.62, 11.95)
    ..cubicTo(15.54, 12.48, 15.92, 12.58, 16.75, 12.15)
    ..lineTo(16.75, 12.92)
    ..cubicTo(15.42, 13.52, 14.28, 13.28, 14.45, 11.92)
    ..close()
    // "e" outer body aligned cleanly on the rising baseline
    ..moveTo(19.72, 11.45)
    ..cubicTo(18.75, 12.42, 16.92, 12.65, 16.72, 11.02)
    ..cubicTo(16.55, 9.62, 17.55, 8.28, 18.88, 8.15)
    ..cubicTo(19.82, 8.05, 20.38, 8.75, 20.12, 9.62)
    ..cubicTo(19.85, 10.48, 18.88, 10.98, 17.92, 11.12)
    ..cubicTo(18.12, 11.62, 18.88, 11.62, 19.82, 10.72)
    ..close()
    // "e" upper counter
    ..moveTo(18.08, 10.35)
    ..cubicTo(18.68, 10.22, 19.12, 9.85, 19.15, 9.35)
    ..cubicTo(19.18, 8.98, 18.92, 8.85, 18.58, 9.0)
    ..cubicTo(18.22, 9.15, 17.98, 9.75, 18.08, 10.35)
    ..close();

  // Signature purple swoosh tail attached to the right side of "e".
  static final Path _purpleSwooshPath = Path()
    ..moveTo(19.65, 11.62)
    ..cubicTo(20.52, 11.25, 20.95, 10.38, 20.72, 9.52)
    ..lineTo(19.88, 10.12)
    ..cubicTo(20.02, 10.65, 19.85, 11.18, 19.65, 11.62)
    ..close();

  // Green checkmark inside the purple "i" dot.
  static final Path _checkPath = Path()
    ..moveTo(10.38, 8.72)
    ..lineTo(10.74, 9.1)
    ..lineTo(11.38, 8.18);

  // Clean white "BNB" subtitle centered below.
  static final Path _bnbPath = Path()
    // First "B"
    ..moveTo(9.95, 17.95)
    ..lineTo(9.95, 16.45)
    ..lineTo(10.68, 16.45)
    ..cubicTo(11.08, 16.45, 11.08, 17.15, 10.62, 17.18)
    ..lineTo(9.95, 17.18)
    ..moveTo(10.62, 17.18)
    ..cubicTo(11.15, 17.2, 11.15, 17.95, 10.68, 17.95)
    ..lineTo(9.95, 17.95)
    // "N"
    ..moveTo(11.55, 17.95)
    ..lineTo(11.55, 16.45)
    ..lineTo(12.55, 17.95)
    ..lineTo(12.55, 16.45)
    // Second "B"
    ..moveTo(13.12, 17.95)
    ..lineTo(13.12, 16.45)
    ..lineTo(13.85, 16.45)
    ..cubicTo(14.25, 16.45, 14.25, 17.15, 13.8, 17.18)
    ..lineTo(13.12, 17.18)
    ..moveTo(13.8, 17.18)
    ..cubicTo(14.32, 17.2, 14.32, 17.95, 13.85, 17.95)
    ..lineTo(13.12, 17.95);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF00A859)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whiteFillPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final purplePaint = Paint()
      ..color = const Color(0xFF693E98)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final checkPaint = Paint()
      ..color = const Color(0xFF00A859)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.42
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final bnbPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.34
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_bPath, whiteFillPaint);
    canvas.drawPath(_illePath, whiteFillPaint);
    canvas.drawPath(_purpleSwooshPath, purplePaint);

    // Purple dot of "i" with green checkmark
    canvas.drawCircle(const Offset(10.85, 8.65), 0.92, purplePaint);
    canvas.drawPath(_checkPath, checkPaint);

    // "BNB" subtitle
    canvas.drawPath(_bnbPath, bnbPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
