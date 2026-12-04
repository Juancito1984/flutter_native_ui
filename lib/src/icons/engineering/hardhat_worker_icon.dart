import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de casco de obrero / ingeniero.
class HardhatWorkerIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const HardhatWorkerIcon({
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
    final hatAccent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _HardhatWorkerPainter(
            primaryColor: primary,
            accentColor: hatAccent,
          ),
        ),
      ),
    );
  }
}

class _HardhatWorkerPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _HardhatWorkerPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final hatPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final rimPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Hardhat Dome (Vibrant Golden Yellow Accent Fill)
    final domePath = Path()
      ..moveTo(6, 12)
      ..cubicTo(6, 6, 18, 6, 18, 12)
      ..close();
    canvas.drawPath(domePath, hatPaint);

    // Hardhat Rim/Brim
    canvas.drawLine(const Offset(3, 13), const Offset(21, 13), rimPaint);
  }

  @override
  bool shouldRepaint(covariant _HardhatWorkerPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
