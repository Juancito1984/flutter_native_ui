import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Ambulancia de Emergencia Médica.
class AmbulanceIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const AmbulanceIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _AmbulancePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AmbulancePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _AmbulancePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _bodyPath = Path()
    ..moveTo(2.5, 16.5)
    ..lineTo(2.5, 8.0)
    ..cubicTo(2.5, 6.9, 3.4, 6.0, 4.5, 6.0)
    ..lineTo(14.5, 6.0)
    ..lineTo(14.5, 16.5)
    ..moveTo(14.5, 9.0)
    ..lineTo(18.6, 9.0)
    ..lineTo(21.5, 12.6)
    ..lineTo(21.5, 16.5)
    ..lineTo(19.2, 16.5)
    ..moveTo(9.2, 16.5)
    ..lineTo(14.8, 16.5)
    ..moveTo(2.5, 16.5)
    ..lineTo(4.8, 16.5);

  static final Path _crossPath = Path()
    ..moveTo(8.5, 9.0)
    ..lineTo(8.5, 13.6)
    ..moveTo(6.2, 11.3)
    ..lineTo(10.8, 11.3);

  static final RRect _beacon = RRect.fromRectAndRadius(
    const Rect.fromLTWH(10.6, 4.1, 3.2, 1.9),
    const Radius.circular(0.8),
  );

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

    canvas.drawPath(_bodyPath, mainStroke);
    canvas.drawCircle(const Offset(7.0, 17.5), 2.1, mainStroke);
    canvas.drawCircle(const Offset(17.0, 17.5), 2.1, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawRRect(_beacon, accentFill);

    canvas.drawPath(
      _crossPath,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _AmbulancePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
