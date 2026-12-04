import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de directorio o ficha de clientes (contacto comercial).
class ClientDirectoryIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ClientDirectoryIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF1E88E5));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF43A047));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ClientDirectoryPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ClientDirectoryPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ClientDirectoryPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final linePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final badgePaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Tarjeta o carpeta de fondo
    final cardRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3, 4, 18, 16),
      const Radius.circular(3),
    );
    canvas.drawRRect(cardRRect, linePaint);

    // Silueta de usuario principal (cabeza y hombros en lado izquierdo)
    canvas.drawCircle(const Offset(8.5, 9.5), 2.2, linePaint);

    final shouldersPath = Path()
      ..moveTo(5.5, 16.0)
      ..quadraticBezierTo(5.5, 13.2, 8.5, 13.2)
      ..quadraticBezierTo(11.5, 13.2, 11.5, 16.0);
    canvas.drawPath(shouldersPath, linePaint);

    // Líneas de datos / teléfono del cliente en lado derecho
    canvas.drawLine(const Offset(13.5, 8.5), const Offset(18.5, 8.5),
        linePaint..strokeWidth = 1.4);
    canvas.drawLine(
        const Offset(13.5, 11.5), const Offset(17.5, 11.5), linePaint);
    canvas.drawLine(
        const Offset(13.5, 14.5), const Offset(16.0, 14.5), linePaint);

    // Insignia / pestaña indicadora activa (accent badge)
    canvas.drawCircle(const Offset(18.0, 5.0), 2.2, badgePaint);
  }

  @override
  bool shouldRepaint(covariant _ClientDirectoryPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
