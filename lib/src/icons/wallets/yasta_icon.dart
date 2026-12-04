import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Yasta (Banco Unión Bolivia).
class YastaIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const YastaIcon({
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
          painter: const _YastaIconPainter(),
        ),
      ),
    );
  }
}

class _YastaIconPainter extends CustomPainter {
  const _YastaIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Three golden-yellow spark rays above the ribbon "Y".
  static final Path _sparksPath = Path()
    ..moveTo(5.1, 5.45)
    ..lineTo(5.78, 7.18)
    ..moveTo(6.85, 5.05)
    ..lineTo(6.85, 6.95)
    ..moveTo(8.58, 5.45)
    ..lineTo(7.88, 7.18);

  // Left short arm of the ribbon "Y" tucking smoothly behind main diagonal.
  static final Path _yLeftArmPath = Path()
    ..moveTo(4.95, 7.82)
    ..cubicTo(5.98, 7.75, 6.55, 8.48, 6.68, 9.65)
    ..lineTo(5.48, 12.05)
    ..lineTo(4.95, 7.82)
    ..close();

  // Main diagonal white ribbon stroke of the "Y".
  static final Path _yRibbonPath = Path()
    ..moveTo(7.45, 8.45)
    ..cubicTo(7.92, 7.62, 9.02, 7.68, 9.22, 8.62)
    ..cubicTo(9.3, 8.98, 9.12, 9.45, 8.82, 10.02)
    ..lineTo(5.78, 15.85)
    ..cubicTo(5.58, 16.25, 5.45, 16.58, 5.42, 16.95)
    ..cubicTo(4.42, 16.45, 4.08, 15.48, 4.55, 14.5)
    ..close();

  // Bold chunky lowercase "a" (reused via translation for both "a"s).
  static final Path _aGlyphPath = Path()
    ..fillType = PathFillType.evenOdd
    ..moveTo(0.28, 1.02)
    ..cubicTo(0.85, 0.68, 1.72, 0.62, 2.34, 0.9)
    ..cubicTo(2.85, 1.14, 3.04, 1.62, 3.04, 2.28)
    ..lineTo(3.04, 3.65)
    ..cubicTo(3.04, 4.12, 2.42, 4.38, 1.54, 4.38)
    ..cubicTo(0.54, 4.38, 0.0, 3.92, 0.0, 3.22)
    ..cubicTo(0.0, 2.5, 0.58, 2.12, 1.54, 2.12)
    ..lineTo(1.98, 2.12)
    ..lineTo(1.98, 2.0)
    ..cubicTo(1.98, 1.66, 1.74, 1.5, 1.32, 1.5)
    ..cubicTo(0.95, 1.5, 0.62, 1.64, 0.42, 1.75)
    ..cubicTo(0.14, 1.58, 0.08, 1.2, 0.28, 1.02)
    ..close()
    // Inner counter of "a"
    ..moveTo(1.98, 2.86)
    ..lineTo(1.58, 2.86)
    ..cubicTo(1.18, 2.86, 0.98, 3.0, 0.98, 3.22)
    ..cubicTo(0.98, 3.45, 1.18, 3.58, 1.52, 3.58)
    ..cubicTo(1.82, 3.58, 1.98, 3.48, 1.98, 3.32)
    ..close();

  // Chunky bold rounded lowercase "s".
  static final Path _sGlyphPath = Path()
    ..moveTo(13.68, 13.18)
    ..cubicTo(13.15, 12.78, 12.15, 12.72, 11.75, 13.2)
    ..cubicTo(11.4, 13.62, 11.52, 14.22, 12.28, 14.48)
    ..lineTo(12.95, 14.7)
    ..cubicTo(13.65, 14.92, 13.7, 15.52, 13.25, 15.92)
    ..cubicTo(12.7, 16.38, 11.68, 16.35, 11.18, 15.98);

  // Chunky bold rounded lowercase "t".
  static final Path _tGlyphPath = Path()
    ..moveTo(15.12, 11.92)
    ..lineTo(15.12, 15.15)
    ..cubicTo(15.12, 15.82, 15.52, 16.02, 16.12, 15.88)
    ..moveTo(14.78, 13.22)
    ..lineTo(16.18, 13.22);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF04464A),
          Color(0xFF01867D),
          Color(0xFF00BF9F),
        ],
        stops: [0.0, 0.52, 1.0],
      ).createShader(const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0))
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final sparkPaint = Paint()
      ..color = const Color(0xFFFFC500)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final whiteFillPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whiteStrokePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_sparksPath, sparkPaint);
    canvas.drawPath(_yLeftArmPath, whiteFillPaint);
    canvas.drawPath(_yRibbonPath, whiteFillPaint);

    // First "a"
    canvas.save();
    canvas.translate(7.45, 12.02);
    canvas.drawPath(_aGlyphPath, whiteFillPaint);
    canvas.restore();

    // Chunky "s" and "t"
    canvas.drawPath(_sGlyphPath, whiteStrokePaint);
    canvas.drawPath(_tGlyphPath, whiteStrokePaint);

    // Second "a"
    canvas.save();
    canvas.translate(16.92, 12.02);
    canvas.drawPath(_aGlyphPath, whiteFillPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
