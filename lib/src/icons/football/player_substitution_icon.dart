import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de sustitución o cambio de jugador en partido.
class PlayerSubstitutionIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PlayerSubstitutionIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFFE53935));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PlayerSubstitutionPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PlayerSubstitutionPainter extends CustomPainter {
  // Flecha superior (entra jugador -> derecha/arriba)
  static final Path _inArrowPath = Path()
    ..moveTo(4.2, 10.4)
    ..lineTo(4.2, 8.6)
    ..quadraticBezierTo(4.2, 6.4, 6.4, 6.4)
    ..lineTo(19.2, 6.4);

  static final Path _inHeadPath = Path()
    ..moveTo(16.0, 3.6)
    ..lineTo(19.4, 6.4)
    ..lineTo(16.0, 9.2);

  // Flecha inferior (sale jugador -> izquierda/abajo)
  static final Path _outArrowPath = Path()
    ..moveTo(19.8, 13.6)
    ..lineTo(19.8, 15.4)
    ..quadraticBezierTo(19.8, 17.6, 17.6, 17.6)
    ..lineTo(4.8, 17.6);

  static final Path _outHeadPath = Path()
    ..moveTo(8.0, 14.8)
    ..lineTo(4.6, 17.6)
    ..lineTo(8.0, 20.4);

  final Color primaryColor;
  final Color accentColor;

  const _PlayerSubstitutionPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final outPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final inPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Ingreso del suplente (accent)
    canvas.drawPath(_inArrowPath, inPaint);
    canvas.drawPath(_inHeadPath, inPaint);

    // Salida del titular (primary)
    canvas.drawPath(_outArrowPath, outPaint);
    canvas.drawPath(_outHeadPath, outPaint);
  }

  @override
  bool shouldRepaint(covariant _PlayerSubstitutionPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
