import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de documento de identidad / verificación KYC del cliente.
class IdCardKycIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const IdCardKycIcon({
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
          painter: _IdCardKycPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _IdCardKycPainter extends CustomPainter {
  // Marco de credencial abierto en esquina inferior derecha para insignia KYC
  static final Path _cardPath = Path()
    ..moveTo(13.6, 18.6)
    ..lineTo(4.6, 18.6)
    ..quadraticBezierTo(3.0, 18.6, 3.0, 17.0)
    ..lineTo(3.0, 6.6)
    ..quadraticBezierTo(3.0, 5.0, 4.6, 5.0)
    ..lineTo(19.4, 5.0)
    ..quadraticBezierTo(21.0, 5.0, 21.0, 6.6)
    ..lineTo(21.0, 12.2);

  static final Path _shouldersPath = Path()
    ..moveTo(5.6, 15.2)
    ..cubicTo(5.6, 13.4, 7.0, 12.8, 8.2, 12.8)
    ..cubicTo(9.4, 12.8, 10.8, 13.4, 10.8, 15.2);

  static final Path _checkPath = Path()
    ..moveTo(16.0, 16.8)
    ..lineTo(17.2, 18.0)
    ..lineTo(19.6, 15.5);

  final Color primaryColor;
  final Color accentColor;

  const _IdCardKycPainter({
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
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Marco de la tarjeta de identidad
    canvas.drawPath(_cardPath, primaryStroke);

    // Avatar del cliente (izquierda)
    canvas.drawCircle(
        const Offset(8.2, 9.6), 1.8, primaryStroke..strokeWidth = 1.45);
    canvas.drawPath(_shouldersPath, primaryStroke);

    // Líneas de datos del documento (derecha)
    canvas.drawLine(
      const Offset(13.2, 9.0),
      const Offset(18.0, 9.0),
      primaryStroke..strokeWidth = 1.4,
    );
    canvas.drawLine(
      const Offset(13.2, 11.8),
      const Offset(16.8, 11.8),
      primaryStroke,
    );

    // Insignia de identidad verificada KYC
    const badgeCenter = Offset(17.7, 16.8);
    canvas.drawCircle(badgeCenter, 3.5, accentFill);
    canvas.drawCircle(badgeCenter, 3.5, accentStroke);
    canvas.drawPath(_checkPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _IdCardKycPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
