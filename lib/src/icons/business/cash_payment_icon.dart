import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de pago en efectivo (billete y moneda).
class CashPaymentIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CashPaymentIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF2E7D32));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFF9A825));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CashPaymentPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CashPaymentPainter extends CustomPainter {
  static final RRect _billRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.6, 4.4, 16.4, 10.2),
    const Radius.circular(1.8),
  );

  static final Path _coinStackRim = Path()
    ..moveTo(14.3, 17.8)
    ..arcToPoint(
      const Offset(20.7, 17.8),
      radius: const Radius.circular(3.5),
      clockwise: false,
    );

  final Color primaryColor;
  final Color accentColor;

  const _CashPaymentPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final primaryDot = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Cuerpo del billete
    canvas.drawRRect(_billRRect, primaryFill);
    canvas.drawRRect(_billRRect, primaryStroke);

    // Emblema circular central y marcas laterales del billete
    canvas.drawCircle(const Offset(10.8, 9.5), 2.5, primaryStroke);
    canvas.drawCircle(const Offset(5.4, 9.5), 0.75, primaryDot);
    canvas.drawCircle(const Offset(16.2, 9.5), 0.75, primaryDot);

    // Moneda destacada en la parte inferior derecha + borde de pila
    const coinCenter = Offset(17.5, 16.5);
    canvas.drawCircle(coinCenter, 3.3, accentFill);
    canvas.drawCircle(coinCenter, 3.3, accentStroke);
    canvas.drawLine(
      const Offset(17.5, 14.9),
      const Offset(17.5, 18.1),
      accentStroke..strokeWidth = 1.35,
    );
    canvas.drawPath(_coinStackRim, accentStroke..strokeWidth = 1.35);
  }

  @override
  bool shouldRepaint(covariant _CashPaymentPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
