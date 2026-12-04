import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Telemedicina / Videoconsulta Médica.
class DoctorVideoCallIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const DoctorVideoCallIcon({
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
          painter: _DoctorVideoCallPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _DoctorVideoCallPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _DoctorVideoCallPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _screen = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.5, 5.5, 14.0, 13.0),
    const Radius.circular(2.6),
  );

  static final Path _cameraWing = Path()
    ..moveTo(16.5, 9.8)
    ..lineTo(21.2, 7.2)
    ..lineTo(21.2, 16.8)
    ..lineTo(16.5, 14.2)
    ..close();

  static final Path _medicalCross = Path()
    ..moveTo(9.5, 8.8)
    ..lineTo(9.5, 15.2)
    ..moveTo(6.3, 12.0)
    ..lineTo(12.7, 12.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_screen, mainStroke);
    canvas.drawPath(_cameraWing, mainStroke);

    canvas.drawPath(
      _medicalCross,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _DoctorVideoCallPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
