import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Apple Pay (insignia adaptativa al tema o con color personalizado).
class ApplePayIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const ApplePayIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;
    final activeColor =
        color ?? (palette!.isDark ? palette.onSurface : const Color(0xFF111111));
    final foregroundColor = color != null
        ? (color!.computeLuminance() > 0.5
            ? const Color(0xFF111111)
            : const Color(0xFFFFFFFF))
        : (palette!.isDark ? const Color(0xFF111111) : const Color(0xFFFFFFFF));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ApplePayPainter(
            badgeColor: activeColor,
            foregroundColor: foregroundColor,
          ),
        ),
      ),
    );
  }
}

class _ApplePayPainter extends CustomPainter {
  final Color badgeColor;
  final Color foregroundColor;

  const _ApplePayPainter({
    required this.badgeColor,
    required this.foregroundColor,
  });

  static final RRect _pillRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.8, 4.5, 22.4, 15.0),
    const Radius.circular(3.2),
  );

  // Silueta compacta de Apple en el lado izquierdo
  static final Path _appleBody = Path()
    ..moveTo(7.1, 9.7)
    ..cubicTo(7.6, 9.7, 8.1, 9.2, 8.8, 9.2)
    ..cubicTo(9.4, 9.2, 9.9, 9.6, 10.2, 10.2)
    ..cubicTo(9.6, 10.6, 9.2, 11.1, 9.2, 11.8)
    ..cubicTo(9.2, 12.5, 9.7, 13.0, 10.5, 13.2)
    ..cubicTo(10.2, 14.3, 9.5, 15.8, 8.7, 15.8)
    ..cubicTo(8.1, 15.8, 7.7, 15.3, 7.1, 15.3)
    ..cubicTo(6.5, 15.3, 6.1, 15.8, 5.5, 15.8)
    ..cubicTo(4.6, 15.8, 3.7, 13.8, 3.7, 11.7)
    ..cubicTo(3.7, 10.1, 4.4, 9.2, 5.4, 9.2)
    ..cubicTo(6.1, 9.2, 6.6, 9.7, 7.1, 9.7)
    ..close();

  static final Path _appleLeaf = Path()
    ..moveTo(7.0, 9.0)
    ..cubicTo(7.0, 8.0, 7.7, 7.2, 8.6, 7.1)
    ..cubicTo(8.7, 8.1, 7.9, 9.0, 7.0, 9.0)
    ..close();

  // Trazado geométrico limpio de "Pay" en el lado derecho
  static final Path _payGlyph = Path()
    // P
    ..moveTo(12.2, 15.6)
    ..lineTo(12.2, 9.4)
    ..lineTo(14.3, 9.4)
    ..cubicTo(15.6, 9.4, 16.3, 10.1, 16.3, 11.2)
    ..cubicTo(16.3, 12.3, 15.6, 13.0, 14.3, 13.0)
    ..lineTo(13.2, 13.0)
    ..moveTo(17.1, 12.6)
    ..cubicTo(17.4, 11.9, 18.7, 11.9, 18.8, 13.0)
    ..lineTo(18.8, 15.6)
    ..moveTo(18.8, 14.0)
    ..cubicTo(17.3, 14.0, 16.8, 14.5, 16.8, 15.0)
    ..cubicTo(16.8, 15.5, 17.5, 15.7, 18.3, 15.4)
    ..moveTo(19.9, 12.2)
    ..lineTo(20.9, 15.2)
    ..lineTo(21.8, 12.2)
    ..moveTo(20.9, 15.2)
    ..lineTo(20.3, 16.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = badgeColor
      ..isAntiAlias = true;
    canvas.drawRRect(_pillRect, bgPaint);

    final fgFill = Paint()
      ..color = foregroundColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawPath(_appleBody, fgFill);
    canvas.drawPath(_appleLeaf, fgFill);

    final fgStroke = Paint()
      ..color = foregroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.05
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    canvas.drawPath(_payGlyph, fgStroke);
  }

  @override
  bool shouldRepaint(covariant _ApplePayPainter oldDelegate) =>
      oldDelegate.badgeColor != badgeColor ||
      oldDelegate.foregroundColor != foregroundColor;
}
