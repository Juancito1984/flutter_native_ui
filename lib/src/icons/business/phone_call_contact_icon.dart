import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de llamada telefónica o contacto directo con cliente.
class PhoneCallContactIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PhoneCallContactIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF2E7D32));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00C853));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PhoneCallContactPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PhoneCallContactPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PhoneCallContactPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final phonePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final wavePaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Auricular telefónico clásico
    final phonePath = Path()
      ..moveTo(5.0, 7.5)
      ..cubicTo(5.0, 6.0, 6.2, 5.0, 7.8, 5.2)
      ..lineTo(9.5, 5.4)
      ..cubicTo(10.2, 5.5, 10.7, 6.0, 10.8, 6.7)
      ..lineTo(11.2, 8.8)
      ..cubicTo(11.3, 9.5, 11.0, 10.1, 10.4, 10.4)
      ..lineTo(9.6, 10.9)
      ..cubicTo(10.3, 12.8, 11.8, 14.3, 13.7, 15.0)
      ..lineTo(14.2, 14.2)
      ..cubicTo(14.5, 13.6, 15.1, 13.3, 15.8, 13.4)
      ..lineTo(17.9, 13.8)
      ..cubicTo(18.6, 13.9, 19.1, 14.4, 19.2, 15.1)
      ..lineTo(19.4, 16.8)
      ..cubicTo(19.6, 18.4, 18.4, 19.6, 16.9, 19.6)
      ..cubicTo(10.4, 19.6, 5.0, 14.2, 5.0, 7.5)
      ..close();
    canvas.drawPath(phonePath, phonePaint);

    // Ondas de llamada saliente / señal activa (arriba a la derecha)
    final arc1 = Path()
      ..addArc(const Rect.fromLTWH(13.0, 4.0, 8.0, 8.0), -1.2, 0.9);
    canvas.drawPath(arc1, wavePaint);

    final arc2 = Path()
      ..addArc(const Rect.fromLTWH(11.0, 2.0, 12.0, 12.0), -1.2, 0.9);
    canvas.drawPath(arc2, wavePaint);
  }

  @override
  bool shouldRepaint(covariant _PhoneCallContactPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
