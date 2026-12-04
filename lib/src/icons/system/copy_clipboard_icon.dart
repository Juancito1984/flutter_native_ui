import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Copiar al Portapapeles.
class CopyClipboardIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CopyClipboardIcon({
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
          painter: _CopyClipboardPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CopyClipboardPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _CopyClipboardPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _frontSheet = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.5, 8.5, 11.5, 12.0),
    const Radius.circular(2.4),
  );

  static final Path _backSheet = Path()
    ..moveTo(5.8, 15.8)
    ..lineTo(5.4, 15.8)
    ..cubicTo(4.3, 15.8, 3.5, 15.0, 3.5, 13.9)
    ..lineTo(3.5, 5.4)
    ..cubicTo(3.5, 4.3, 4.3, 3.5, 5.4, 3.5)
    ..lineTo(13.9, 3.5)
    ..cubicTo(15.0, 3.5, 15.8, 4.3, 15.8, 5.4)
    ..lineTo(15.8, 5.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _backSheet,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.drawRRect(
      _frontSheet,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _CopyClipboardPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
