import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de alerta de deuda vencida o mora de pago.
class DebtAlertBadgeIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const DebtAlertBadgeIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFC62828));
    final accent = secondaryColor ?? const Color(0xFFFFB300);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _DebtAlertBadgePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _DebtAlertBadgePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _DebtAlertBadgePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final billPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final alertPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Billete / pagaré base
    final billRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3.0, 6.0, 14.0, 13.0),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(billRect, billPaint);

    // Detalle de moneda en el billete
    canvas.drawCircle(const Offset(10.0, 12.5), 2.5, billPaint);
    canvas.drawLine(const Offset(5.5, 9.5), const Offset(7.5, 9.5),
        billPaint..strokeWidth = 1.2);
    canvas.drawLine(
        const Offset(5.5, 15.5), const Offset(7.5, 15.5), billPaint);

    // Escudo / Triángulo de advertencia (alerta de mora) en esquina superior derecha
    final alertPath = Path()
      ..moveTo(18.0, 4.0)
      ..lineTo(22.0, 11.0)
      ..lineTo(14.0, 11.0)
      ..close();
    canvas.drawPath(alertPath, alertPaint);

    // Signo de exclamación dentro del triángulo de alerta
    final exclamPaint = Paint()
      ..color = const Color(0xDD000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
        const Offset(18.0, 6.5), const Offset(18.0, 8.5), exclamPaint);
    canvas.drawCircle(
        const Offset(18.0, 9.8),
        0.5,
        Paint()
          ..color = const Color(0xDD000000)
          ..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant _DebtAlertBadgePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
