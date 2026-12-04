import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Compartir / Red de Nodos.
class ShareNodesIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ShareNodesIcon({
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
          painter: _ShareNodesPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ShareNodesPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ShareNodesPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _edges = Path()
    ..moveTo(8.3, 10.6)
    ..lineTo(15.4, 6.7)
    ..moveTo(8.3, 13.4)
    ..lineTo(15.4, 17.3);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawPath(_edges, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(6.0, 12.0), 2.7, mainStroke);
    canvas.drawCircle(const Offset(17.8, 5.4), 2.7, accentFill);
    canvas.drawCircle(const Offset(17.8, 18.6), 2.7, accentFill);
  }

  @override
  bool shouldRepaint(covariant _ShareNodesPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
