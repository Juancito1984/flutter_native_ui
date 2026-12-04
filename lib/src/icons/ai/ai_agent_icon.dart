import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Agente Autónomo de IA.
class AiAgentIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const AiAgentIcon({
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

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _AiAgentPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AiAgentPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _AiAgentPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _coreBody = RRect.fromRectAndRadius(
    const Rect.fromLTWH(6.5, 6.5, 11.0, 11.0),
    const Radius.circular(3.2),
  );

  static final Path _orbitConnectors = Path()
    ..moveTo(12.0, 3.0)
    ..lineTo(12.0, 6.5)
    ..moveTo(12.0, 17.5)
    ..lineTo(12.0, 21.0)
    ..moveTo(3.0, 12.0)
    ..lineTo(6.5, 12.0)
    ..moveTo(17.5, 12.0)
    ..lineTo(21.0, 12.0);

  static final Path _centerStar = Path()
    ..moveTo(12.0, 8.8)
    ..cubicTo(12.0, 10.6, 13.4, 12.0, 15.2, 12.0)
    ..cubicTo(13.4, 12.0, 12.0, 13.4, 12.0, 15.2)
    ..cubicTo(12.0, 13.4, 10.6, 12.0, 8.8, 12.0)
    ..cubicTo(10.6, 12.0, 12.0, 10.6, 12.0, 8.8)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_coreBody, mainStroke);
    canvas.drawPath(_orbitConnectors, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_centerStar, accentFill);
    canvas.drawCircle(const Offset(12.0, 2.8), 1.35, accentFill);
    canvas.drawCircle(const Offset(12.0, 21.2), 1.35, accentFill);
    canvas.drawCircle(const Offset(2.8, 12.0), 1.35, accentFill);
    canvas.drawCircle(const Offset(21.2, 12.0), 1.35, accentFill);
  }

  @override
  bool shouldRepaint(covariant _AiAgentPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
