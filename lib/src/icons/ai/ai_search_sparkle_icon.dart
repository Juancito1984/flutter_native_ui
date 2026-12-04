import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de búsqueda inteligente / semántica asistida por IA.
class AiSearchSparkleIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const AiSearchSparkleIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF7B2CBF));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _AiSearchSparklePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AiSearchSparklePainter extends CustomPainter {
  // Destello IA centrado dentro del lente de la lupa
  static final Path _sparklePath = Path()
    ..moveTo(10.6, 7.2)
    ..quadraticBezierTo(10.8, 10.2, 13.8, 10.4)
    ..quadraticBezierTo(10.8, 10.6, 10.6, 13.6)
    ..quadraticBezierTo(10.4, 10.6, 7.4, 10.4)
    ..quadraticBezierTo(10.4, 10.2, 10.6, 7.2)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _AiSearchSparklePainter({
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
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentSolid = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Lente circular y mango de la lupa
    const lensCenter = Offset(10.6, 10.4);
    canvas.drawCircle(lensCenter, 6.8, accentFill);
    canvas.drawCircle(lensCenter, 6.8, primaryStroke);
    canvas.drawLine(
      const Offset(15.6, 15.4),
      const Offset(20.4, 20.2),
      primaryStroke..strokeWidth = 2.0,
    );

    // Destello IA dentro de la lupa + chispa secundaria
    canvas.drawPath(_sparklePath, accentSolid);
    canvas.drawCircle(const Offset(18.8, 5.2), 1.0, accentSolid);
  }

  @override
  bool shouldRepaint(covariant _AiSearchSparklePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
