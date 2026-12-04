import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de repertorio / setlist de canciones para culto o concierto.
class SetlistQueueIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SetlistQueueIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF00897B));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SetlistQueuePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SetlistQueuePainter extends CustomPainter {
  static final Path _notePath = Path()
    ..moveTo(16.8, 17.6)
    ..lineTo(16.8, 11.4)
    ..lineTo(20.6, 10.6)
    ..lineTo(20.6, 12.8);

  final Color primaryColor;
  final Color accentColor;

  const _SetlistQueuePainter({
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
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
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

    // Líneas ordenadas del setlist
    canvas.drawLine(
        const Offset(3.8, 6.2), const Offset(18.6, 6.2), primaryStroke);
    canvas.drawLine(
        const Offset(3.8, 10.6), const Offset(13.8, 10.6), primaryStroke);
    canvas.drawLine(
        const Offset(3.8, 15.0), const Offset(11.4, 15.0), primaryStroke);
    canvas.drawLine(
        const Offset(3.8, 19.2), const Offset(10.0, 19.2), primaryStroke);

    // Nota musical en esquina inferior derecha
    canvas.drawPath(_notePath, accentStroke);
    canvas.drawCircle(const Offset(14.8, 17.8), 2.0, accentFill);
    canvas.drawCircle(const Offset(14.8, 17.8), 2.0, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _SetlistQueuePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
