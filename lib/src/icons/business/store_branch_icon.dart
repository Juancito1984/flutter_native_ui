import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de sucursal o tienda física con toldo y vitrina.
class StoreBranchIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const StoreBranchIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _StoreBranchPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _StoreBranchPainter extends CustomPainter {
  static final Path _awningPath = Path()
    ..moveTo(4.8, 4.5)
    ..lineTo(19.2, 4.5)
    ..lineTo(20.8, 9.5)
    ..arcToPoint(
      const Offset(17.2, 9.5),
      radius: const Radius.circular(1.9),
    )
    ..arcToPoint(
      const Offset(13.6, 9.5),
      radius: const Radius.circular(1.9),
    )
    ..arcToPoint(
      const Offset(10.0, 9.5),
      radius: const Radius.circular(1.9),
    )
    ..arcToPoint(
      const Offset(6.4, 9.5),
      radius: const Radius.circular(1.9),
    )
    ..arcToPoint(
      const Offset(3.2, 9.5),
      radius: const Radius.circular(1.9),
    )
    ..close();

  static final Path _wallsPath = Path()
    ..moveTo(4.8, 11.2)
    ..lineTo(4.8, 19.8)
    ..lineTo(19.2, 19.8)
    ..lineTo(19.2, 11.2);

  static final Path _doorPath = Path()
    ..moveTo(7.4, 19.8)
    ..lineTo(7.4, 14.2)
    ..quadraticBezierTo(7.4, 13.4, 8.2, 13.4)
    ..lineTo(10.8, 13.4)
    ..quadraticBezierTo(11.6, 13.4, 11.6, 14.2)
    ..lineTo(11.6, 19.8);

  static final RRect _windowRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(13.4, 13.5, 3.8, 3.4),
    const Radius.circular(0.8),
  );

  final Color primaryColor;
  final Color accentColor;

  const _StoreBranchPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Toldo superior con relleno sutil
    canvas.drawPath(_awningPath, accentFill);
    canvas.drawPath(_awningPath, accentStroke);

    // Paredes y línea base de la sucursal
    canvas.drawPath(_wallsPath, primaryPaint);
    canvas.drawLine(
      const Offset(3.0, 19.8),
      const Offset(21.0, 19.8),
      primaryPaint,
    );

    // Puerta de ingreso y vitrina
    canvas.drawPath(_doorPath, accentStroke);
    canvas.drawRRect(_windowRRect, primaryPaint..strokeWidth = 1.4);
  }

  @override
  bool shouldRepaint(covariant _StoreBranchPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
