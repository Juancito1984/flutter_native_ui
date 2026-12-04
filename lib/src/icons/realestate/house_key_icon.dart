import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Llave y Propiedad Inmobiliaria.
class HouseKeyIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const HouseKeyIcon({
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
          painter: _HouseKeyPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _HouseKeyPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _HouseKeyPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _housePath = Path()
    ..moveTo(3.2, 10.8)
    ..lineTo(12.0, 3.5)
    ..lineTo(20.8, 10.8)
    ..moveTo(5.6, 9.5)
    ..lineTo(5.6, 20.0)
    ..lineTo(18.4, 20.0)
    ..lineTo(18.4, 9.5);

  static final Path _keyBlade = Path()
    ..moveTo(12.0, 13.0)
    ..lineTo(12.0, 17.6)
    ..moveTo(12.0, 15.8)
    ..lineTo(14.0, 15.8)
    ..moveTo(12.0, 17.6)
    ..lineTo(14.0, 17.6);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _housePath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 11.1), 1.9, accentStroke);
    canvas.drawPath(_keyBlade, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _HouseKeyPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
