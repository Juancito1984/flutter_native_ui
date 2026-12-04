import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Edificio de Departamentos / Condominio.
class ApartmentBuildingIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ApartmentBuildingIcon({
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
          painter: _ApartmentBuildingPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ApartmentBuildingPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ApartmentBuildingPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _towers = Path()
    ..moveTo(5.0, 20.5)
    ..lineTo(5.0, 4.2)
    ..cubicTo(5.0, 3.6, 5.5, 3.2, 6.1, 3.2)
    ..lineTo(14.9, 3.2)
    ..cubicTo(15.5, 3.2, 16.0, 3.6, 16.0, 4.2)
    ..lineTo(16.0, 20.5)
    ..moveTo(16.0, 9.2)
    ..lineTo(19.5, 9.2)
    ..lineTo(19.5, 20.5)
    ..moveTo(3.0, 20.5)
    ..lineTo(21.0, 20.5);

  static const List<Rect> _windows = [
    Rect.fromLTWH(7.4, 6.0, 2.0, 2.0),
    Rect.fromLTWH(11.6, 6.0, 2.0, 2.0),
    Rect.fromLTWH(7.4, 10.0, 2.0, 2.0),
    Rect.fromLTWH(11.6, 10.0, 2.0, 2.0),
    Rect.fromLTWH(7.4, 14.0, 2.0, 2.0),
    Rect.fromLTWH(11.6, 14.0, 2.0, 2.0),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _towers,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    for (final w in _windows) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(w, const Radius.circular(0.4)),
        accentFill,
      );
    }

    canvas.drawRect(
      const Rect.fromLTWH(9.4, 17.4, 2.2, 3.1),
      Paint()
        ..color = primaryColor
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _ApartmentBuildingPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
