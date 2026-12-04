import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de SQLite / Base de Datos Local Embebida.
class SqliteDbIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SqliteDbIcon({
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
        color ?? (palette!.isDark ? palette.onSurface : const Color(0xFF0F80CC));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SqliteDbPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SqliteDbPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _SqliteDbPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _card = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.5, 3.5, 17.0, 17.0),
    const Radius.circular(3.5),
  );

  // Pluma estilizada característica de SQLite
  static final Path _feather = Path()
    ..moveTo(7.5, 17.2)
    ..cubicTo(9.0, 11.4, 13.0, 7.2, 17.6, 6.2)
    ..cubicTo(16.2, 10.6, 12.6, 14.3, 7.5, 17.2)
    ..close();

  static final Path _quillStem = Path()
    ..moveTo(6.6, 18.2)
    ..lineTo(15.4, 8.6);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _card,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _feather,
      Paint()
        ..color = accentColor.withValues(alpha: 0.25)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _feather,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _quillStem,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.35
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _SqliteDbPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
