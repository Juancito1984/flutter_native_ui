import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de motocicleta de reparto gastronómico.
class DeliveryMotorcycleIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const DeliveryMotorcycleIcon({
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
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final greenAccent = secondaryColor ?? const Color(0xFF00E676);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _DeliveryMotorcyclePainter(
            primaryColor: primary,
            accentColor: greenAccent,
          ),
        ),
      ),
    );
  }
}

class _DeliveryMotorcyclePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _DeliveryMotorcyclePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _cargoBox = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.8, 6.2, 6.4, 5.4),
    const Radius.circular(1.2),
  );

  // Cohesive scooter body: rear fender, seat, step-through floorboard, front shield & fork.
  static final Path _scooterFramePath = Path()
    // Rear fender & tail
    ..moveTo(3.2, 15.2)
    ..cubicTo(3.8, 12.6, 8.6, 12.2, 10.6, 14.4)
    ..lineTo(10.6, 16.6)
    ..lineTo(14.5, 16.6)
    // Front leg shield rising to handlebars
    ..lineTo(16.2, 9.2)
    ..lineTo(14.0, 8.4)
    // Seat saddle
    ..moveTo(8.6, 12.2)
    ..lineTo(12.6, 12.2)
    // Front steering fork & mudguard
    ..moveTo(16.0, 10.2)
    ..lineTo(18.0, 17.0)
    ..moveTo(15.8, 14.3)
    ..quadraticBezierTo(18.5, 13.0, 20.6, 15.0);

  // Headlight dome.
  static final Path _headlightPath = Path()
    ..moveTo(16.2, 9.2)
    ..lineTo(18.0, 9.4)
    ..quadraticBezierTo(18.8, 9.8, 18.0, 10.6)
    ..lineTo(16.0, 10.6);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final frameStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final boxFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final hubFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Delivery cargo box on rear rack
    canvas.drawRRect(_cargoBox, boxFill);
    canvas.drawRRect(_cargoBox, frameStroke);
    canvas.drawLine(
      const Offset(3.2, 8.3),
      const Offset(8.8, 8.3),
      frameStroke..strokeWidth = 1.3,
    );

    // Scooter chassis & headlight
    frameStroke.strokeWidth = 1.7;
    canvas.drawPath(_scooterFramePath, frameStroke);
    canvas.drawPath(_headlightPath, frameStroke);

    // Rear & front wheels (both on baseline y = 19.7)
    canvas.drawCircle(const Offset(6.6, 17.0), 2.7, frameStroke);
    canvas.drawCircle(const Offset(6.6, 17.0), 0.75, hubFill);

    canvas.drawCircle(const Offset(18.0, 17.0), 2.7, frameStroke);
    canvas.drawCircle(const Offset(18.0, 17.0), 0.75, hubFill);
  }

  @override
  bool shouldRepaint(covariant _DeliveryMotorcyclePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
