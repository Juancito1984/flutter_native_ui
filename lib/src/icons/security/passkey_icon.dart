import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de autenticación sin contraseña con Passkey (FIDO2 / WebAuthn).
class PasskeyIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PasskeyIcon({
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
          painter: _PasskeyPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PasskeyPainter extends CustomPainter {
  static final Path _shouldersPath = Path()
    ..moveTo(3.4, 19.6)
    ..cubicTo(3.4, 15.6, 6.2, 13.8, 9.5, 13.8)
    ..cubicTo(11.1, 13.8, 12.4, 14.3, 13.4, 15.1);

  static final Path _keyTeethPath = Path()
    ..moveTo(18.0, 14.2)
    ..lineTo(18.0, 20.6)
    ..moveTo(18.0, 17.8)
    ..lineTo(20.2, 17.8)
    ..moveTo(18.0, 20.2)
    ..lineTo(19.8, 20.2);

  final Color primaryColor;
  final Color accentColor;

  const _PasskeyPainter({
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
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Perfil de usuario autenticado
    canvas.drawCircle(const Offset(9.5, 7.6), 3.4, primaryStroke);
    canvas.drawPath(_shouldersPath, primaryStroke);

    // Llave criptográfica Passkey (cabeza circular + dientes)
    const keyHead = Offset(18.0, 11.4);
    canvas.drawCircle(keyHead, 2.7, accentFill);
    canvas.drawCircle(keyHead, 2.7, accentStroke);
    canvas.drawCircle(
      keyHead,
      0.8,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(_keyTeethPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _PasskeyPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
