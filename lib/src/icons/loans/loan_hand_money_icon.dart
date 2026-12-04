import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de entrega/solicitud de dinero en préstamo (mano sosteniendo capital).
class LoanHandMoneyIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const LoanHandMoneyIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF1565C0));
    final accent = secondaryColor ?? const Color(0xFF00C853);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _LoanHandMoneyPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _LoanHandMoneyPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _LoanHandMoneyPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final handPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final moneyPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final moneyStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Mano extendida que entrega o recibe capital
    final handPath = Path()
      ..moveTo(2.0, 14.0)
      ..lineTo(5.5, 14.0)
      ..lineTo(8.5, 16.5)
      ..lineTo(14.5, 16.5)
      ..cubicTo(16.5, 16.5, 17.5, 15.2, 17.0, 13.8)
      ..lineTo(16.5, 13.0)
      ..lineTo(12.5, 13.0)
      ..lineTo(8.5, 12.0)
      ..lineTo(5.0, 12.0)
      ..lineTo(2.0, 14.0);
    canvas.drawPath(handPath, handPaint);

    // Moneda de capital flotando sobre la mano
    canvas.drawCircle(const Offset(13.0, 6.5), 4.5, moneyStroke);
    // Símbolo de valor en el centro de la moneda
    canvas.drawCircle(const Offset(13.0, 6.5), 1.8, moneyPaint);
  }

  @override
  bool shouldRepaint(covariant _LoanHandMoneyPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
