import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial del logotipo de Flutter (colores oficiales de marca).
class FlutterLogoIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const FlutterLogoIcon({
    super.key,
    this.size = 24.0,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: const _FlutterLogoPainter(),
        ),
      ),
    );
  }
}

class _FlutterLogoPainter extends CustomPainter {
  const _FlutterLogoPainter();

  static final Path _topChevron = Path()
    ..moveTo(13.8, 2.2)
    ..lineTo(4.2, 11.8)
    ..lineTo(7.2, 14.8)
    ..lineTo(19.8, 2.2)
    ..close();

  static final Path _bottomLight = Path()
    ..moveTo(13.8, 11.0)
    ..lineTo(8.7, 16.1)
    ..lineTo(11.7, 19.1)
    ..lineTo(19.8, 11.0)
    ..close();

  static final Path _bottomMedium = Path()
    ..moveTo(11.7, 19.1)
    ..lineTo(14.5, 21.8)
    ..lineTo(19.8, 21.8)
    ..lineTo(14.6, 16.6)
    ..close();

  static final Path _bottomShadow = Path()
    ..moveTo(11.7, 19.1)
    ..lineTo(16.0, 17.6)
    ..lineTo(14.6, 16.2)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final lightBlue = Paint()
      ..color = const Color(0xFF54C5F8)
      ..isAntiAlias = true;
    canvas.drawPath(_topChevron, lightBlue);
    canvas.drawPath(_bottomLight, lightBlue);

    canvas.drawPath(
      _bottomMedium,
      Paint()
        ..color = const Color(0xFF29B6F6)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _bottomShadow,
      Paint()
        ..color = const Color(0xFF01579B)
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
