import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de edificio de hospital.
class HospitalBuildingIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const HospitalBuildingIcon({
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
    final redAccent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _HospitalBuildingPainter(
            primaryColor: primary,
            accentColor: redAccent,
          ),
        ),
      ),
    );
  }
}

class _HospitalBuildingPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _HospitalBuildingPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final crossFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    // Main Building Outer
    final bRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(4, 4, 16, 17),
      const Radius.circular(2),
    );
    canvas.drawRRect(bRect, strokePaint);

    // Red Cross on Top (Vibrant Crimson Accent)
    canvas.drawRect(const Rect.fromLTWH(11.2, 7, 1.6, 4), crossFill);
    canvas.drawRect(const Rect.fromLTWH(10, 8.2, 4, 1.6), crossFill);

    // Door
    canvas.drawRect(const Rect.fromLTWH(10, 16, 4, 5), strokePaint);
  }

  @override
  bool shouldRepaint(covariant _HospitalBuildingPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
