import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de atril de partituras y modo presentación en vivo.
class MusicStandPresentationIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const MusicStandPresentationIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _MusicStandPresentationPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _MusicStandPresentationPainter extends CustomPainter {
  static final RRect _deskRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(4.2, 3.8, 15.6, 9.6),
    const Radius.circular(1.6),
  );

  static final Path _tripodPath = Path()
    ..moveTo(12.0, 13.4)
    ..lineTo(12.0, 20.6)
    ..moveTo(12.0, 17.0)
    ..lineTo(7.4, 20.6)
    ..moveTo(12.0, 17.0)
    ..lineTo(16.6, 20.6);

  final Color primaryColor;
  final Color accentColor;

  const _MusicStandPresentationPainter({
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
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Bandeja del atril con partitura / acordes
    canvas.drawRRect(_deskRRect, accentFill);
    canvas.drawRRect(_deskRRect, primaryStroke);

    // Líneas de letra y acordes sobre el atril
    canvas.drawLine(
        const Offset(7.2, 7.0), const Offset(11.0, 7.0), accentStroke);
    canvas.drawLine(
        const Offset(13.2, 7.0), const Offset(16.8, 7.0), accentStroke);
    canvas.drawLine(
      const Offset(7.2, 10.2),
      const Offset(16.8, 10.2),
      primaryStroke..strokeWidth = 1.35,
    );

    // Mástil y trípode inferior
    canvas.drawPath(_tripodPath, primaryStroke..strokeWidth = 1.65);
  }

  @override
  bool shouldRepaint(covariant _MusicStandPresentationPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
