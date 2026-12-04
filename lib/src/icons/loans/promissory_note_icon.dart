import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de pagaré o contrato de préstamo con firma.
class PromissoryNoteIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PromissoryNoteIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF424242));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF1976D2));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PromissoryNotePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PromissoryNotePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PromissoryNotePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final docPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final penPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Hoja con esquina superior doblada
    final docPath = Path()
      ..moveTo(4.5, 3.5)
      ..lineTo(14.0, 3.5)
      ..lineTo(19.5, 9.0)
      ..lineTo(19.5, 20.5)
      ..lineTo(4.5, 20.5)
      ..close();
    canvas.drawPath(docPath, docPaint);

    // Doblez de la esquina
    final foldPath = Path()
      ..moveTo(14.0, 3.5)
      ..lineTo(14.0, 9.0)
      ..lineTo(19.5, 9.0);
    canvas.drawPath(foldPath, docPaint);

    // Cláusulas / líneas de texto del documento
    final linePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(7.5, 9.0), const Offset(11.5, 9.0), linePaint);
    canvas.drawLine(
        const Offset(7.5, 12.0), const Offset(16.5, 12.0), linePaint);
    canvas.drawLine(
        const Offset(7.5, 14.5), const Offset(14.5, 14.5), linePaint);

    // Firma caligráfica / rúbrica del deudor en la parte inferior
    final signaturePath = Path()
      ..moveTo(7.5, 18.2)
      ..cubicTo(9.0, 16.5, 10.5, 19.0, 12.0, 17.5)
      ..lineTo(15.5, 18.0);
    canvas.drawPath(signaturePath, penPaint);
  }

  @override
  bool shouldRepaint(covariant _PromissoryNotePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
