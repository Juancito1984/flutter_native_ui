import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de microscopio de laboratorio para inspección y microsoldadura.
class MicroscopeLabIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const MicroscopeLabIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF0288D1));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _MicroscopeLabPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _MicroscopeLabPainter extends CustomPainter {
  // Tubo óptico inclinado
  static final Path _tubePath = Path()
    ..moveTo(11.4, 3.6)
    ..lineTo(14.4, 4.9)
    ..lineTo(10.8, 13.0)
    ..lineTo(7.8, 11.7)
    ..close();

  // Brazo curvo en C conectando el tubo con la base
  static final Path _armPath = Path()
    ..moveTo(13.0, 8.6)
    ..cubicTo(17.8, 8.8, 19.2, 13.4, 17.6, 19.6);

  final Color primaryColor;
  final Color accentColor;

  const _MicroscopeLabPainter({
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
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Tubo óptico y lente objetivo
    canvas.drawPath(_tubePath, accentFill);
    canvas.drawPath(_tubePath, accentStroke);
    canvas.drawLine(
      const Offset(10.6, 3.2),
      const Offset(15.2, 5.2),
      primaryStroke..strokeWidth = 1.7,
    );

    // Brazo curvo y perilla de enfoque
    canvas.drawPath(_armPath, primaryStroke..strokeWidth = 1.7);
    canvas.drawCircle(const Offset(14.8, 10.6), 1.4, accentFill);
    canvas.drawCircle(
        const Offset(14.8, 10.6), 1.4, primaryStroke..strokeWidth = 1.3);

    // Platina horizontal para placa PCB
    canvas.drawLine(
      const Offset(5.2, 16.0),
      const Offset(13.8, 16.0),
      accentStroke..strokeWidth = 1.7,
    );

    // Base sólida del microscopio
    canvas.drawLine(
      const Offset(4.2, 19.8),
      const Offset(19.8, 19.8),
      primaryStroke..strokeWidth = 1.9,
    );
  }

  @override
  bool shouldRepaint(covariant _MicroscopeLabPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
