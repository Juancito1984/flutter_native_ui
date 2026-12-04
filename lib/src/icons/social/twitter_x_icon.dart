import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de X (anteriormente Twitter).
class TwitterXIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const TwitterXIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? NativeUiTheme.resolve(context).onSurface;

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _TwitterXPainter(color: activeColor),
        ),
      ),
    );
  }
}

class _TwitterXPainter extends CustomPainter {
  // Trazado oficial de X con diagonal hueca interior (Simple Icons viewBox 24x24)
  static final Path _xPath = Path()
    ..fillType = PathFillType.evenOdd
    ..moveTo(18.901, 1.153)
    ..relativeLineTo(3.68, 0.0)
    ..relativeLineTo(-8.04, 9.19)
    ..lineTo(24.0, 22.846)
    ..relativeLineTo(-7.406, 0.0)
    ..relativeLineTo(-5.8, -7.584)
    ..relativeLineTo(-6.638, 7.584)
    ..lineTo(0.474, 22.846)
    ..relativeLineTo(8.6, -9.83)
    ..lineTo(0.0, 1.154)
    ..relativeLineTo(7.594, 0.0)
    ..relativeLineTo(5.243, 6.932)
    ..close()
    // Recorte interior de la diagonal principal
    ..moveTo(17.61, 20.644)
    ..relativeLineTo(2.039, 0.0)
    ..lineTo(6.486, 3.24)
    ..lineTo(4.298, 3.24)
    ..close();

  final Color color;

  const _TwitterXPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final xPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_xPath, xPaint);
  }

  @override
  bool shouldRepaint(covariant _TwitterXPainter oldDelegate) =>
      oldDelegate.color != color;
}
