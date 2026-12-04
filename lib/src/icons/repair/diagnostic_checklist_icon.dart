import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de orden de diagnóstico técnico y lista de verificación.
class DiagnosticChecklistIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const DiagnosticChecklistIcon({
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
          painter: _DiagnosticChecklistPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _DiagnosticChecklistPainter extends CustomPainter {
  static final RRect _clipRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.6, 2.8, 6.8, 3.0),
    const Radius.circular(1.0),
  );

  static final Path _boardPath = Path()
    ..moveTo(8.6, 4.4)
    ..lineTo(6.2, 4.4)
    ..quadraticBezierTo(4.8, 4.4, 4.8, 5.8)
    ..lineTo(4.8, 19.4)
    ..quadraticBezierTo(4.8, 20.8, 6.2, 20.8)
    ..lineTo(17.8, 20.8)
    ..quadraticBezierTo(19.2, 20.8, 19.2, 19.4)
    ..lineTo(19.2, 5.8)
    ..quadraticBezierTo(19.2, 4.4, 17.8, 4.4)
    ..lineTo(15.4, 4.4);

  static final Path _check1 = Path()
    ..moveTo(7.6, 10.1)
    ..lineTo(8.8, 11.3)
    ..lineTo(10.8, 9.0);

  static final Path _check2 = Path()
    ..moveTo(7.6, 14.3)
    ..lineTo(8.8, 15.5)
    ..lineTo(10.8, 13.2);

  final Color primaryColor;
  final Color accentColor;

  const _DiagnosticChecklistPainter({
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
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Gancho superior y cuerpo de la tabla de diagnóstico
    canvas.drawRRect(_clipRRect, accentFill);
    canvas.drawRRect(_clipRRect, primaryStroke..strokeWidth = 1.45);
    canvas.drawPath(_boardPath, primaryStroke..strokeWidth = 1.6);

    // Checks verificados en color de acento
    canvas.drawPath(_check1, accentStroke);
    canvas.drawPath(_check2, accentStroke);

    // Líneas de ítems de inspección
    canvas.drawLine(
      const Offset(12.6, 10.3),
      const Offset(16.4, 10.3),
      primaryStroke..strokeWidth = 1.4,
    );
    canvas.drawLine(
      const Offset(12.6, 14.5),
      const Offset(16.4, 14.5),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(8.2, 18.0),
      const Offset(15.6, 18.0),
      primaryStroke..strokeWidth = 1.3,
    );
  }

  @override
  bool shouldRepaint(covariant _DiagnosticChecklistPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
