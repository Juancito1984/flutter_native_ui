import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Notificación Push Móvil.
class PushNotificationIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PushNotificationIcon({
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
          painter: _PushNotificationPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PushNotificationPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PushNotificationPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _cardOutline = Path()
    ..moveTo(13.2, 4.5)
    ..lineTo(6.5, 4.5)
    ..cubicTo(5.1, 4.5, 4.0, 5.6, 4.0, 7.0)
    ..lineTo(4.0, 17.5)
    ..cubicTo(4.0, 18.9, 5.1, 20.0, 6.5, 20.0)
    ..lineTo(17.0, 20.0)
    ..cubicTo(18.4, 20.0, 19.5, 18.9, 19.5, 17.5)
    ..lineTo(19.5, 10.8);

  static final Path _messageLines = Path()
    ..moveTo(7.4, 11.2)
    ..lineTo(14.5, 11.2)
    ..moveTo(7.4, 15.0)
    ..lineTo(12.2, 15.0);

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

    canvas.drawPath(_cardOutline, mainStroke);
    canvas.drawPath(_messageLines, mainStroke);

    canvas.drawCircle(
      const Offset(18.2, 5.8),
      3.0,
      Paint()
        ..color = accentColor
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _PushNotificationPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
