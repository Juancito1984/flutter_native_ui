import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de cejilla / capo sujetando el diapasón de guitarra.
class CapoClipIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CapoClipIcon({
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

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFB8C00));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CapoClipPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CapoClipPainter extends CustomPainter {
  static final RRect _neckRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(7.2, 3.2, 9.6, 17.6),
    const Radius.circular(1.4),
  );

  static final RRect _capoBarRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.2, 9.2, 13.6, 3.6),
    const Radius.circular(1.4),
  );

  static final Path _clampHandlePath = Path()
    ..moveTo(18.8, 10.6)
    ..quadraticBezierTo(21.2, 11.4, 20.6, 14.6)
    ..lineTo(18.8, 16.4);

  final Color primaryColor;
  final Color accentColor;

  const _CapoClipPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final stringPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Tramo del mástil y cuerdas verticales
    canvas.drawRRect(_neckRRect, primaryStroke);
    canvas.drawLine(
        const Offset(10.0, 3.4), const Offset(10.0, 20.6), stringPaint);
    canvas.drawLine(
        const Offset(12.0, 3.4), const Offset(12.0, 20.6), stringPaint);
    canvas.drawLine(
        const Offset(14.0, 3.4), const Offset(14.0, 20.6), stringPaint);

    // Barra presora del capo y palanca de sujeción lateral
    canvas.drawRRect(_capoBarRRect, accentFill);
    canvas.drawRRect(_capoBarRRect, accentStroke);
    canvas.drawPath(_clampHandlePath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _CapoClipPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
