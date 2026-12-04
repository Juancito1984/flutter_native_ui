import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de API / Webhook con nodos entrelazados.
class ApiWebhookIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ApiWebhookIcon({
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
          painter: _ApiWebhookPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ApiWebhookPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ApiWebhookPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _links = Path()
    ..moveTo(12.0, 6.2)
    ..lineTo(6.8, 16.0)
    ..moveTo(6.8, 16.0)
    ..lineTo(17.2, 16.0)
    ..moveTo(17.2, 16.0)
    ..lineTo(12.0, 6.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Anillos exteriores de los 3 nodos
    canvas.drawArc(
      const Rect.fromLTWH(8.5, 2.7, 7.0, 7.0),
      0.5,
      4.9,
      false,
      mainStroke,
    );
    canvas.drawArc(
      const Rect.fromLTWH(3.3, 12.5, 7.0, 7.0),
      2.6,
      4.9,
      false,
      mainStroke,
    );
    canvas.drawArc(
      const Rect.fromLTWH(13.7, 12.5, 7.0, 7.0),
      -1.5,
      4.9,
      false,
      mainStroke,
    );

    canvas.drawPath(_links, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..isAntiAlias = true;
    canvas.drawCircle(const Offset(12.0, 6.2), 1.6, accentFill);
    canvas.drawCircle(const Offset(6.8, 16.0), 1.6, accentFill);
    canvas.drawCircle(const Offset(17.2, 16.0), 1.6, accentFill);
  }

  @override
  bool shouldRepaint(covariant _ApiWebhookPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
