import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Amazon Web Services (AWS, nube + flecha sonrisa `#FF9900`).
class AwsIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const AwsIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;
    final primary =
        color ?? (palette!.isDark ? palette.onSurface : const Color(0xFF232F3E));
    final accent = secondaryColor ?? const Color(0xFFFF9900);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _AwsPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AwsPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _AwsPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Nube arquitectónica estilizada
  static final Path _cloudPath = Path()
    ..moveTo(7.0, 12.2)
    ..cubicTo(5.2, 12.2, 4.0, 10.9, 4.0, 9.2)
    ..cubicTo(4.0, 7.7, 5.1, 6.5, 6.6, 6.4)
    ..cubicTo(7.4, 4.4, 9.5, 3.3, 12.0, 3.3)
    ..cubicTo(14.8, 3.3, 17.0, 5.0, 17.4, 7.3)
    ..cubicTo(19.0, 7.5, 20.1, 8.7, 20.1, 10.2)
    ..cubicTo(20.1, 11.4, 19.2, 12.2, 17.9, 12.2)
    ..close();

  // Flecha sonrisa característica de AWS
  static final Path _smileArrow = Path()
    ..moveTo(4.3, 15.6)
    ..cubicTo(8.5, 19.3, 14.5, 19.5, 18.9, 16.0)
    ..moveTo(16.7, 15.2)
    ..lineTo(19.4, 15.6)
    ..lineTo(18.6, 18.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _cloudPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _smileArrow,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.85
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _AwsPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
