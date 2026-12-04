import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Corona Pro / Suscripción Premium.
class CrownProIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CrownProIcon({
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
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CrownProPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CrownProPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _CrownProPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _crownPath = Path()
    ..moveTo(3.4, 8.2)
    ..lineTo(7.4, 12.6)
    ..lineTo(12.0, 6.2)
    ..lineTo(16.6, 12.6)
    ..lineTo(20.6, 8.2)
    ..lineTo(19.0, 17.5)
    ..lineTo(5.0, 17.5)
    ..close();

  static final RRect _baseBar = RRect.fromRectAndRadius(
    const Rect.fromLTWH(4.6, 19.0, 14.8, 1.8),
    const Radius.circular(0.9),
  );

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _crownPath,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _crownPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawRRect(_baseBar, accentFill);
    canvas.drawCircle(const Offset(3.4, 7.6), 1.3, accentFill);
    canvas.drawCircle(const Offset(12.0, 5.4), 1.4, accentFill);
    canvas.drawCircle(const Offset(20.6, 7.6), 1.3, accentFill);
  }

  @override
  bool shouldRepaint(covariant _CrownProPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
