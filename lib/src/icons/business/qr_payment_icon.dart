import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de pago mediante código QR con emblema monetario.
class QrPaymentIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const QrPaymentIcon({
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

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF263238));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00897B));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _QrPaymentPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _QrPaymentPainter extends CustomPainter {
  static final RRect _topLeftFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.2, 3.2, 6.4, 6.4),
    const Radius.circular(1.2),
  );

  static final RRect _topRightFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(14.4, 3.2, 6.4, 6.4),
    const Radius.circular(1.2),
  );

  static final RRect _bottomLeftFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.2, 14.4, 6.4, 6.4),
    const Radius.circular(1.2),
  );

  static final Path _currencyPath = Path()
    ..moveTo(18.0, 15.2)
    ..cubicTo(16.0, 14.8, 15.6, 16.5, 17.0, 16.9)
    ..cubicTo(18.5, 17.3, 18.2, 19.0, 16.0, 18.6);

  final Color primaryColor;
  final Color accentColor;

  const _QrPaymentPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final primaryFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // 3 marcadores de posición QR
    canvas.drawRRect(_topLeftFinder, primaryStroke);
    canvas.drawRect(const Rect.fromLTWH(5.2, 5.2, 2.4, 2.4), primaryFill);

    canvas.drawRRect(_topRightFinder, primaryStroke);
    canvas.drawRect(const Rect.fromLTWH(16.4, 5.2, 2.4, 2.4), primaryFill);

    canvas.drawRRect(_bottomLeftFinder, primaryStroke);
    canvas.drawRect(const Rect.fromLTWH(5.2, 16.4, 2.4, 2.4), primaryFill);

    // Módulos centrales de datos QR
    canvas.drawRect(const Rect.fromLTWH(11.1, 4.2, 1.8, 1.8), primaryFill);
    canvas.drawRect(const Rect.fromLTWH(11.1, 8.2, 1.8, 1.8), primaryFill);
    canvas.drawRect(const Rect.fromLTWH(4.2, 11.1, 1.8, 1.8), primaryFill);
    canvas.drawRect(const Rect.fromLTWH(8.2, 11.1, 1.8, 1.8), primaryFill);
    canvas.drawRect(const Rect.fromLTWH(11.1, 11.1, 1.8, 1.8), primaryFill);

    // Insignia circular de pago ($) en esquina inferior derecha
    const badgeCenter = Offset(17.0, 17.0);
    canvas.drawCircle(badgeCenter, 4.1, accentFill);
    canvas.drawCircle(badgeCenter, 4.1, accentStroke);

    // Símbolo de moneda dentro de la insignia
    canvas.drawPath(_currencyPath, accentStroke..strokeWidth = 1.25);
    canvas.drawLine(
      const Offset(17.0, 14.3),
      const Offset(17.0, 19.6),
      accentStroke..strokeWidth = 1.15,
    );
  }

  @override
  bool shouldRepaint(covariant _QrPaymentPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
