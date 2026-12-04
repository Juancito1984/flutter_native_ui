import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Idioma / Globo Terráqueo (i18n).
class LanguageGlobeIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const LanguageGlobeIcon({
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
          painter: _LanguageGlobePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _LanguageGlobePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _LanguageGlobePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _parallels = Path()
    ..moveTo(3.4, 9.2)
    ..lineTo(20.6, 9.2)
    ..moveTo(3.4, 14.8)
    ..lineTo(20.6, 14.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 9.2, mainStroke);
    canvas.drawPath(_parallels, accentStroke);
    canvas.drawOval(const Rect.fromLTWH(8.0, 2.8, 8.0, 18.4), mainStroke);
  }

  @override
  bool shouldRepaint(covariant _LanguageGlobePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
