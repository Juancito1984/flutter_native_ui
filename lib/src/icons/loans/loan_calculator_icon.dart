import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de calculadora de cuotas e intereses de préstamos.
class LoanCalculatorIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const LoanCalculatorIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF303F9F));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFF7043));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _LoanCalculatorPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _LoanCalculatorPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _LoanCalculatorPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bodyPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final screenPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Chasis de la calculadora
    final bodyRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(4.5, 3.0, 15.0, 18.0),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(bodyRRect, bodyPaint);

    // Pantalla digital (acento de color)
    final screenRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(7.0, 5.5, 10.0, 4.0),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(screenRRect, screenPaint);

    // Botones numéricos y de operaciones
    final btnPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;

    // Fila 1
    canvas.drawCircle(const Offset(8.5, 12.0), 1.1, btnPaint);
    canvas.drawCircle(const Offset(12.0, 12.0), 1.1, btnPaint);
    canvas.drawCircle(const Offset(15.5, 12.0), 1.1, btnPaint);

    // Fila 2
    canvas.drawCircle(const Offset(8.5, 15.0), 1.1, btnPaint);
    canvas.drawCircle(const Offset(12.0, 15.0), 1.1, btnPaint);
    canvas.drawCircle(const Offset(15.5, 15.0), 1.1, btnPaint);

    // Botón de igual / cálculo
    canvas.drawLine(const Offset(8.5, 18.0), const Offset(15.5, 18.0),
        bodyPaint..strokeWidth = 1.4);
  }

  @override
  bool shouldRepaint(covariant _LoanCalculatorPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
