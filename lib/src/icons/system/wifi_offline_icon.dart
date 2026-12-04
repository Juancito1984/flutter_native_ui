import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Sin Conexión Wi-Fi / Offline.
class WifiOfflineIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const WifiOfflineIcon({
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
        (palette!.isDark ? palette.error : palette.error);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _WifiOfflinePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _WifiOfflinePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _WifiOfflinePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _wifiArcs = Path()
    ..moveTo(2.8, 9.2)
    ..cubicTo(7.8, 4.7, 16.2, 4.7, 21.2, 9.2)
    ..moveTo(5.8, 12.6)
    ..cubicTo(9.3, 9.5, 14.7, 9.5, 18.2, 12.6)
    ..moveTo(8.9, 15.9)
    ..cubicTo(10.7, 14.4, 13.3, 14.4, 15.1, 15.9);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawPath(_wifiArcs, mainStroke);
    canvas.drawCircle(
      const Offset(12.0, 19.0),
      1.35,
      Paint()
        ..color = primaryColor
        ..isAntiAlias = true,
    );

    canvas.drawLine(
      const Offset(4.0, 4.0),
      const Offset(20.0, 20.0),
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _WifiOfflinePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
