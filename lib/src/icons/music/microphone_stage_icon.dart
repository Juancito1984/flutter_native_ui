import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de micrófono vocal de escenario y alabanza.
class MicrophoneStageIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const MicrophoneStageIcon({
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
          painter: _MicrophoneStagePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _MicrophoneStagePainter extends CustomPainter {
  static final Path _handlePath = Path()
    ..moveTo(13.0, 9.6)
    ..lineTo(14.4, 11.0)
    ..lineTo(6.8, 19.6)
    ..quadraticBezierTo(5.6, 20.6, 4.4, 19.4)
    ..quadraticBezierTo(3.4, 18.2, 4.4, 17.0)
    ..close();

  static final Path _cordPath = Path()
    ..moveTo(4.4, 19.6)
    ..quadraticBezierTo(3.0, 21.0, 5.2, 21.2);

  final Color primaryColor;
  final Color accentColor;

  const _MicrophoneStagePainter({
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
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Mango del micrófono
    canvas.drawPath(_handlePath, primaryStroke);

    // Interruptor sutil en el mango
    canvas.drawLine(
      const Offset(8.6, 15.2),
      const Offset(10.0, 13.8),
      accentStroke..strokeWidth = 1.5,
    );

    // Cápsula esférica de malla en extremo superior derecho
    const headCenter = Offset(16.6, 7.4);
    canvas.drawCircle(headCenter, 4.0, accentFill);
    canvas.drawCircle(headCenter, 4.0, accentStroke..strokeWidth = 1.6);

    // Banda central diagonal de la rejilla
    canvas.drawLine(
      const Offset(13.8, 4.6),
      const Offset(19.4, 10.2),
      primaryStroke..strokeWidth = 1.35,
    );

    // Cable curvado saliendo de la base
    canvas.drawPath(_cordPath, primaryStroke..strokeWidth = 1.3);
  }

  @override
  bool shouldRepaint(covariant _MicrophoneStagePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
