import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de nube sincronizada con copia guardada offline.
class CloudOfflineSavedIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CloudOfflineSavedIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF0288D1));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CloudOfflineSavedPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CloudOfflineSavedPainter extends CustomPainter {
  static final Path _cloudPath = Path()
    ..moveTo(11.6, 17.6)
    ..lineTo(6.6, 17.6)
    ..cubicTo(4.4, 17.6, 2.8, 15.9, 2.8, 13.8)
    ..cubicTo(2.8, 11.9, 4.2, 10.3, 6.0, 10.0)
    ..cubicTo(6.6, 6.9, 9.3, 4.6, 12.6, 4.6)
    ..cubicTo(16.1, 4.6, 18.9, 7.2, 19.3, 10.6)
    ..cubicTo(20.0, 10.9, 20.6, 11.4, 21.0, 12.0);

  static final Path _checkPath = Path()
    ..moveTo(15.2, 16.9)
    ..lineTo(16.6, 18.3)
    ..lineTo(19.2, 15.5);

  final Color primaryColor;
  final Color accentColor;

  const _CloudOfflineSavedPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Silueta de nube (Firebase / Cloud)
    canvas.drawPath(_cloudPath, primaryFill);
    canvas.drawPath(_cloudPath, primaryStroke);

    // Insignia de respaldo local disponible offline
    const badgeCenter = Offset(17.2, 16.9);
    canvas.drawCircle(badgeCenter, 3.8, accentFill);
    canvas.drawCircle(badgeCenter, 3.8, accentStroke);
    canvas.drawPath(_checkPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _CloudOfflineSavedPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
