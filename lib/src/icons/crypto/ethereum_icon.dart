import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Ethereum (ETH).
class EthereumIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const EthereumIcon({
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
          painter: const _EthereumIconPainter(),
        ),
      ),
    );
  }
}

class _EthereumIconPainter extends CustomPainter {
  const _EthereumIconPainter();

  // Official Ethereum crystal facets (32x32 viewBox centered at 16,16).
  static final Path _topRightFacet = Path()
    ..moveTo(16.0, 4.2)
    ..lineTo(16.0, 12.95)
    ..lineTo(23.35, 16.25)
    ..close();

  static final Path _topLeftFacet = Path()
    ..moveTo(16.0, 4.2)
    ..lineTo(8.65, 16.25)
    ..lineTo(16.0, 12.95)
    ..close();

  static final Path _midRightFacet = Path()
    ..moveTo(16.0, 12.95)
    ..lineTo(16.0, 20.6)
    ..lineTo(23.35, 16.25)
    ..close();

  static final Path _midLeftFacet = Path()
    ..moveTo(16.0, 12.95)
    ..lineTo(8.65, 16.25)
    ..lineTo(16.0, 20.6)
    ..close();

  static final Path _bottomRightFacet = Path()
    ..moveTo(16.0, 21.95)
    ..lineTo(16.0, 27.8)
    ..lineTo(23.35, 17.65)
    ..close();

  static final Path _bottomLeftFacet = Path()
    ..moveTo(16.0, 27.8)
    ..lineTo(16.0, 21.95)
    ..lineTo(8.65, 17.65)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 32.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF627EEA)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(16.0, 16.0), 14.7, bgPaint);

    final lightFacet = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final midFacet = Paint()
      ..color = const Color(0x99FFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final deepFacet = Paint()
      ..color = const Color(0xCCFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final shadowFacet = Paint()
      ..color = const Color(0x38FFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_topRightFacet, midFacet);
    canvas.drawPath(_topLeftFacet, lightFacet);
    canvas.drawPath(_midRightFacet, shadowFacet);
    canvas.drawPath(_midLeftFacet, deepFacet);
    canvas.drawPath(_bottomRightFacet, midFacet);
    canvas.drawPath(_bottomLeftFacet, lightFacet);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
