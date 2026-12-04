import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Solana (SOL).
class SolanaIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const SolanaIcon({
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
          painter: const _SolanaIconPainter(),
        ),
      ),
    );
  }
}

class _SolanaIconPainter extends CustomPainter {
  const _SolanaIconPainter();

  // Official Solana Simple Icons SVG geometry (24x24 viewBox).
  static final Path _solanaPath = Path()
    // Bottom bar
    ..moveTo(23.876, 18.031)
    ..relativeLineTo(-3.962, 4.14)
    ..relativeArcToPoint(
      const Offset(-0.306, 0.21),
      radius: const Radius.circular(0.9),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(-0.367, 0.074),
      radius: const Radius.circular(0.9),
      clockwise: true,
    )
    ..lineTo(0.46, 22.455)
    ..relativeArcToPoint(
      const Offset(-0.252, -0.073),
      radius: const Radius.circular(0.47),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(-0.17, -0.196),
      radius: const Radius.circular(0.45),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(-0.031, -0.255),
      radius: const Radius.circular(0.44),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(0.117, -0.23),
      radius: const Radius.circular(0.44),
      clockwise: true,
    )
    ..relativeLineTo(3.965, -4.139)
    ..relativeArcToPoint(
      const Offset(0.305, -0.21),
      radius: const Radius.circular(0.9),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(0.366, -0.075),
      radius: const Radius.circular(0.9),
      clockwise: true,
    )
    ..relativeLineTo(18.78, 0.0)
    ..relativeArcToPoint(
      const Offset(0.252, 0.074),
      radius: const Radius.circular(0.47),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(0.17, 0.196),
      radius: const Radius.circular(0.45),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(0.031, 0.255),
      radius: const Radius.circular(0.44),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(-0.117, 0.23),
      radius: const Radius.circular(0.44),
      clockwise: true,
    )
    ..close()
    // Middle bar
    ..moveTo(19.914, 9.696)
    ..relativeArcToPoint(
      const Offset(-0.306, -0.21),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.367, -0.075),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..lineTo(0.46, 9.411)
    ..relativeArcToPoint(
      const Offset(-0.252, 0.073),
      radius: const Radius.circular(0.47),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.17, 0.197),
      radius: const Radius.circular(0.45),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.031, 0.254),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.117, 0.23),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeLineTo(3.965, 4.14)
    ..relativeArcToPoint(
      const Offset(0.305, 0.21),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.366, 0.074),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeLineTo(18.78, 0.0)
    ..relativeArcToPoint(
      const Offset(0.252, -0.073),
      radius: const Radius.circular(0.47),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.17, -0.196),
      radius: const Radius.circular(0.45),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.031, -0.255),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.117, -0.23),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..close()
    // Top bar
    ..moveTo(0.46, 6.723)
    ..relativeLineTo(18.782, 0.0)
    ..relativeArcToPoint(
      const Offset(0.367, -0.075),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.306, -0.21),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeLineTo(3.962, -4.14)
    ..relativeArcToPoint(
      const Offset(0.117, -0.23),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.032, -0.254),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.17, -0.196),
      radius: const Radius.circular(0.45),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.252, -0.073),
      radius: const Radius.circular(0.47),
      clockwise: false,
    )
    ..lineTo(4.76, 1.545)
    ..relativeArcToPoint(
      const Offset(-0.366, 0.074),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.305, 0.21),
      radius: const Radius.circular(0.9),
      clockwise: false,
    )
    ..lineTo(0.125, 5.97)
    ..relativeArcToPoint(
      const Offset(-0.117, 0.23),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.03, 0.254),
      radius: const Radius.circular(0.44),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.17, 0.196),
      radius: const Radius.circular(0.45),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(0.252, 0.074),
      radius: const Radius.circular(0.47),
      clockwise: false,
    )
    ..close();

  static const Rect _bounds = Rect.fromLTWH(0.0, 0.0, 24.0, 24.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.translate(1.2, 1.2);
    canvas.scale(0.9, 0.9);

    final gradientPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        stops: [0.0, 0.5, 1.0],
        colors: [
          Color(0xFF00FFA3),
          Color(0xFF03E1FF),
          Color(0xFF9945FF),
        ],
      ).createShader(_bounds)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_solanaPath, gradientPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
