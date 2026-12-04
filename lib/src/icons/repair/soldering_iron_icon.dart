import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de cautín de microsoldadura con destello térmico en la punta.
class SolderingIronIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SolderingIronIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFF4511E));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SolderingIronPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SolderingIronPainter extends CustomPainter {
  // Mango ergonómico diagonal (arriba-derecha hacia el centro)
  static final Path _handlePath = Path()
    ..moveTo(15.2, 4.6)
    ..lineTo(19.4, 8.8)
    ..lineTo(13.2, 15.0)
    ..lineTo(9.0, 10.8)
    ..close();

  // Collar metálico y punta fina hacia abajo-izquierda
  static final Path _tipPath = Path()
    ..moveTo(9.8, 11.6)
    ..lineTo(12.4, 14.2)
    ..lineTo(7.4, 18.2)
    ..lineTo(4.0, 20.0)
    ..lineTo(5.8, 16.6)
    ..close();

  // Cable flexible saliendo del extremo superior derecho
  static final Path _cordPath = Path()
    ..moveTo(17.6, 6.4)
    ..quadraticBezierTo(19.6, 4.0, 21.0, 4.6);

  // Pequeña voluta de calor/vapor junto a la punta
  static final Path _heatWavePath = Path()
    ..moveTo(4.5, 13.8)
    ..quadraticBezierTo(3.4, 12.2, 4.8, 10.8);

  final Color primaryColor;
  final Color accentColor;

  const _SolderingIronPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Cable posterior y mango del cautín
    canvas.drawPath(_cordPath, primaryStroke..strokeWidth = 1.4);
    canvas.drawPath(_handlePath, primaryFill);
    canvas.drawPath(_handlePath, primaryStroke..strokeWidth = 1.6);

    // Anillos de agarre sobre el mango
    canvas.drawLine(
      const Offset(12.6, 8.6),
      const Offset(15.4, 11.4),
      primaryStroke..strokeWidth = 1.3,
    );

    // Punta metálica calentada
    canvas.drawPath(_tipPath, accentFill);
    canvas.drawPath(_tipPath, accentStroke);

    // Punto incandescente en la punta y onda de calor
    canvas.drawCircle(
      const Offset(4.2, 19.8),
      1.1,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(_heatWavePath, accentStroke..strokeWidth = 1.25);
  }

  @override
  bool shouldRepaint(covariant _SolderingIronPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
