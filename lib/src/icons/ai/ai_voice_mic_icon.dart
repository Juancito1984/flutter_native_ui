import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de entrada de voz asistida por IA con destello estelar.
class AiVoiceMicIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const AiVoiceMicIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF7B2CBF));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _AiVoiceMicPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AiVoiceMicPainter extends CustomPainter {
  static final RRect _capsuleRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(7.4, 3.6, 6.4, 10.2),
    const Radius.circular(3.2),
  );

  static final Path _cradlePath = Path()
    ..moveTo(5.0, 10.6)
    ..arcToPoint(
      const Offset(16.2, 10.6),
      radius: const Radius.circular(5.6),
      clockwise: false,
    );

  // Destello IA de 4 puntas en esquina superior derecha
  static final Path _sparklePath = Path()
    ..moveTo(18.6, 3.4)
    ..quadraticBezierTo(18.8, 5.6, 21.0, 5.8)
    ..quadraticBezierTo(18.8, 6.0, 18.6, 8.2)
    ..quadraticBezierTo(18.4, 6.0, 16.2, 5.8)
    ..quadraticBezierTo(18.4, 5.6, 18.6, 3.4)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _AiVoiceMicPainter({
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
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentSolid = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Cápsula del micrófono
    canvas.drawRRect(_capsuleRRect, accentFill);
    canvas.drawRRect(_capsuleRRect, primaryStroke);

    // Base en U y pedestal
    canvas.drawPath(_cradlePath, primaryStroke);
    canvas.drawLine(
      const Offset(10.6, 16.2),
      const Offset(10.6, 20.2),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(7.4, 20.2),
      const Offset(13.8, 20.2),
      primaryStroke,
    );

    // Destello IA y punto auxiliar de voz
    canvas.drawPath(_sparklePath, accentSolid);
    canvas.drawCircle(const Offset(19.4, 10.4), 0.9, accentSolid);
  }

  @override
  bool shouldRepaint(covariant _AiVoiceMicPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
