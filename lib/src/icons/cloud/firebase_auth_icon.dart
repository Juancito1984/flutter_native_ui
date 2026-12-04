import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial de Firebase Authentication (Escudo de Llave).
class FirebaseAuthIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const FirebaseAuthIcon({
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
          painter: const _FirebaseAuthIconPainter(),
        ),
      ),
    );
  }
}

class _FirebaseAuthIconPainter extends CustomPainter {
  const _FirebaseAuthIconPainter();

  static final Path _shieldLeftPath = Path()
    ..moveTo(12.0, 2.0)
    ..lineTo(3.8, 5.2)
    ..cubicTo(3.8, 12.6, 7.1, 18.4, 12.0, 22.0)
    ..close();

  static final Path _shieldRightPath = Path()
    ..moveTo(12.0, 2.0)
    ..lineTo(20.2, 5.2)
    ..cubicTo(20.2, 12.6, 16.9, 18.4, 12.0, 22.0)
    ..close();

  static final Path _keyPath = Path()
    ..fillType = PathFillType.evenOdd
    // Outer key bow (ring)
    ..addOval(Rect.fromCircle(center: const Offset(12.0, 9.2), radius: 3.1))
    // Inner keyhole cutout
    ..addOval(Rect.fromCircle(center: const Offset(12.0, 9.2), radius: 1.25));

  static final Path _keyShaftPath = Path()
    ..moveTo(11.1, 11.7)
    ..lineTo(12.9, 11.7)
    ..lineTo(12.9, 17.8)
    ..arcToPoint(
      const Offset(11.1, 17.8),
      radius: const Radius.circular(0.9),
      clockwise: true,
    )
    ..close()
    // Key teeth
    ..addRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(12.6, 13.7, 2.4, 1.3),
        const Radius.circular(0.5),
      ),
    )
    ..addRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(12.6, 15.8, 1.8, 1.3),
        const Radius.circular(0.5),
      ),
    );

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final leftShieldPaint = Paint()
      ..color = const Color(0xFF1E88E5)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final rightShieldPaint = Paint()
      ..color = const Color(0xFF1565C0)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_shieldLeftPath, leftShieldPaint);
    canvas.drawPath(_shieldRightPath, rightShieldPaint);

    final keyPaint = Paint()
      ..color = const Color(0xFFFFCA28)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_keyShaftPath, keyPaint);
    canvas.drawPath(_keyPath, keyPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
