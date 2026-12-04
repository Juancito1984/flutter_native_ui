import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de recibo de cobro o comprobante de pago emitido.
class ReceiptBillIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ReceiptBillIcon({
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
          painter: _ReceiptBillPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ReceiptBillPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ReceiptBillPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final paperPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Cuerpo de papel con borde inferior zig-zag recortado
    final receiptPath = Path()
      ..moveTo(5.0, 3.5)
      ..lineTo(19.0, 3.5)
      ..lineTo(19.0, 19.5)
      ..lineTo(17.2, 18.2)
      ..lineTo(15.5, 19.5)
      ..lineTo(13.8, 18.2)
      ..lineTo(12.0, 19.5)
      ..lineTo(10.2, 18.2)
      ..lineTo(8.5, 19.5)
      ..lineTo(6.8, 18.2)
      ..lineTo(5.0, 19.5)
      ..close();
    canvas.drawPath(receiptPath, paperPaint);

    // Líneas de detalle del ticket
    canvas.drawLine(const Offset(8.0, 7.0), const Offset(16.0, 7.0),
        paperPaint..strokeWidth = 1.3);
    canvas.drawLine(
        const Offset(8.0, 10.0), const Offset(14.0, 10.0), paperPaint);
    canvas.drawLine(
        const Offset(8.0, 13.0), const Offset(16.0, 13.0), paperPaint);

    // Símbolo de moneda / total destacado (accent $)
    canvas.drawLine(
        const Offset(8.0, 16.0), const Offset(12.0, 16.0), accentPaint);
    canvas.drawCircle(
        const Offset(15.0, 15.8),
        1.5,
        Paint()
          ..color = accentColor
          ..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant _ReceiptBillPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
