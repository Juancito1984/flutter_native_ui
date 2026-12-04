import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Campana de Notificaciones con insignia activa.
class BellNotificationIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BellNotificationIcon({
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
          painter: _BellNotificationPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _BellNotificationPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _BellNotificationPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _bellBody = Path()
    ..moveTo(18.0, 10.4)
    ..cubicTo(18.0, 6.9, 15.4, 4.5, 12.0, 4.5)
    ..cubicTo(8.6, 4.5, 6.0, 6.9, 6.0, 10.4)
    ..lineTo(6.0, 14.8)
    ..lineTo(4.0, 17.2)
    ..lineTo(20.0, 17.2)
    ..lineTo(18.0, 14.8)
    ..close();

  static final Path _clapper = Path()
    ..moveTo(9.8, 17.5)
    ..cubicTo(10.0, 19.3, 10.9, 20.3, 12.0, 20.3)
    ..cubicTo(13.1, 20.3, 14.0, 19.3, 14.2, 17.5);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(_bellBody, mainStroke);
    canvas.drawPath(_clapper, mainStroke);
    canvas.drawLine(
      const Offset(12.0, 2.7),
      const Offset(12.0, 4.5),
      mainStroke,
    );

    canvas.drawCircle(
      const Offset(17.8, 5.8),
      2.6,
      Paint()
        ..color = accentColor
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _BellNotificationPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
