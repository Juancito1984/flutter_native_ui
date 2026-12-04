import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de reparación de smartphones y dispositivos móviles.
class SmartphoneRepairIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SmartphoneRepairIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SmartphoneRepairPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SmartphoneRepairPainter extends CustomPainter {
  // Cuerpo del smartphone con apertura en esquina inferior derecha para la llave
  static final Path _phonePath = Path()
    ..moveTo(11.6, 20.6)
    ..lineTo(7.4, 20.6)
    ..quadraticBezierTo(5.8, 20.6, 5.8, 19.0)
    ..lineTo(5.8, 4.8)
    ..quadraticBezierTo(5.8, 3.2, 7.4, 3.2)
    ..lineTo(15.2, 3.2)
    ..quadraticBezierTo(16.8, 3.2, 16.8, 4.8)
    ..lineTo(16.8, 10.6);

  // Llave de precisión en esquina inferior derecha
  static final Path _wrenchPath = Path()
    ..moveTo(19.6, 12.6)
    ..arcToPoint(
      const Offset(16.8, 15.4),
      radius: const Radius.circular(2.4),
      largeArc: true,
      clockwise: false,
    )
    ..lineTo(13.6, 18.6)
    ..arcToPoint(
      const Offset(15.0, 20.0),
      radius: const Radius.circular(1.0),
      clockwise: false,
    )
    ..lineTo(18.2, 16.8)
    ..arcToPoint(
      const Offset(20.6, 13.6),
      radius: const Radius.circular(2.4),
      clockwise: false,
    )
    ..lineTo(19.1, 15.1)
    ..lineTo(18.1, 14.1)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _SmartphoneRepairPainter({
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
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Carcasa del smartphone
    canvas.drawPath(_phonePath, primaryStroke);

    // Altavoz superior y botón / barra inferior
    canvas.drawLine(
      const Offset(10.0, 5.6),
      const Offset(12.6, 5.6),
      primaryStroke..strokeWidth = 1.35,
    );
    canvas.drawCircle(
      const Offset(10.2, 18.2),
      0.8,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // Línea de diagnóstico en pantalla
    canvas.drawLine(
      const Offset(8.6, 10.6),
      const Offset(13.4, 10.6),
      accentStroke..strokeWidth = 1.3,
    );

    // Llave técnica de reparación
    canvas.drawPath(_wrenchPath, accentFill);
    canvas.drawPath(_wrenchPath, accentStroke..strokeWidth = 1.4);
  }

  @override
  bool shouldRepaint(covariant _SmartphoneRepairPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
