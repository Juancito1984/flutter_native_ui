import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Cloud Firestore.
class FirestoreIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const FirestoreIcon({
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
          painter: const _FirestoreIconPainter(),
        ),
      ),
    );
  }
}

class _FirestoreIconPainter extends CustomPainter {
  const _FirestoreIconPainter();

  // Official Cloud Firestore icon geometry (viewBox 0 0 224.984 250).
  static final Path _redBottomFacet = Path()
    ..moveTo(154.688, 181.25)
    ..lineTo(112.5, 200.0)
    ..lineTo(112.5, 250.0)
    ..lineTo(210.938, 206.25)
    ..close();

  static final Path _orangeLowerRight = Path()
    ..moveTo(112.455, 137.514)
    ..relativeLineTo(0.03, -0.014)
    ..relativeLineTo(112.5, 50.0)
    ..relativeLineTo(0.0, -50.0)
    ..relativeLineTo(-112.5, -50.0)
    ..relativeLineTo(-0.03, 0.014)
    ..close();

  static final Path _yellowLowerLeft = Path()
    ..moveTo(112.47, 137.514)
    ..relativeLineTo(0.0, -50.0)
    ..lineTo(0.0, 137.5)
    ..relativeLineTo(0.0, 50.0)
    ..close();

  static final Path _orangeUpperRight = Path()
    ..moveTo(112.117, 50.014)
    ..relativeLineTo(0.03, -0.014)
    ..relativeLineTo(112.5, 50.0)
    ..lineTo(224.647, 50.0)
    ..relativeLineTo(-112.5, -50.0)
    ..relativeLineTo(-0.03, 0.014)
    ..close();

  static final Path _yellowUpperLeft = Path()
    ..moveTo(112.47, 50.014)
    ..relativeLineTo(0.0, -50.0)
    ..lineTo(0.0, 50.0)
    ..relativeLineTo(0.0, 50.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Fit 224.984x250 viewBox centered inside 24x24 with clean margin.
    const fitScale = 22.0 / 250.0;
    const dx = (24.0 - 224.984 * fitScale) / 2.0;
    canvas.translate(dx, 1.0);
    canvas.scale(fitScale, fitScale);

    final redPaint = Paint()
      ..color = const Color(0xFFDD2C00)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final orangePaint = Paint()
      ..color = const Color(0xFFFF9100)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final yellowPaint = Paint()
      ..color = const Color(0xFFFFC400)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_redBottomFacet, redPaint);
    canvas.drawPath(_orangeLowerRight, orangePaint);
    canvas.drawPath(_yellowLowerLeft, yellowPaint);
    canvas.drawPath(_orangeUpperRight, orangePaint);
    canvas.drawPath(_yellowUpperLeft, yellowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
