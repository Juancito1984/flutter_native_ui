import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Revolut (monocromático adaptativo al tema o color personalizado).
class RevolutIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const RevolutIcon({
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
          painter: _RevolutPainter(color: activeColor),
        ),
      ),
    );
  }
}

class _RevolutPainter extends CustomPainter {
  final Color color;

  const _RevolutPainter({required this.color});

  static final Path _stemPath = Path()
    ..addRect(const Rect.fromLTWH(5.5, 3.0, 3.6, 18.0));

  static final Path _rLoopPath = Path()
    ..moveTo(10.3, 3.0)
    ..lineTo(14.2, 3.0)
    ..cubicTo(17.4, 3.0, 19.3, 5.0, 19.3, 7.9)
    ..cubicTo(19.3, 10.6, 17.6, 12.4, 14.8, 12.8)
    ..lineTo(19.3, 21.0)
    ..lineTo(15.2, 21.0)
    ..lineTo(11.1, 13.2)
    ..lineTo(11.1, 10.1)
    ..lineTo(13.8, 10.1)
    ..cubicTo(15.1, 10.1, 15.8, 9.2, 15.8, 8.0)
    ..cubicTo(15.8, 6.8, 15.1, 6.0, 13.8, 6.0)
    ..lineTo(10.3, 6.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_stemPath, paint);
    canvas.drawPath(_rLoopPath, paint);
  }

  @override
  bool shouldRepaint(covariant _RevolutPainter oldDelegate) =>
      oldDelegate.color != color;
}
