import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de edificio bancario.
class BankBuildingIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BankBuildingIcon({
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
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final emeraldAccent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00E676));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _BankBuildingPainter(
            primaryColor: primary,
            accentColor: emeraldAccent,
          ),
        ),
      ),
    );
  }
}

class _BankBuildingPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _BankBuildingPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final columnStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final roofStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Roof Triangle (Vibrant Emerald Accent)
    final roof = Path()
      ..moveTo(2, 8)
      ..lineTo(12, 3)
      ..lineTo(22, 8)
      ..close();
    canvas.drawPath(roof, roofStroke);

    // Columns
    canvas.drawLine(const Offset(5, 8), const Offset(5, 18), columnStroke);
    canvas.drawLine(const Offset(10, 8), const Offset(10, 18), columnStroke);
    canvas.drawLine(const Offset(14, 8), const Offset(14, 18), columnStroke);
    canvas.drawLine(const Offset(19, 8), const Offset(19, 18), columnStroke);

    // Base Line
    canvas.drawLine(const Offset(2, 18), const Offset(22, 18),
        roofStroke..strokeWidth = 2.2);
  }

  @override
  bool shouldRepaint(covariant _BankBuildingPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
