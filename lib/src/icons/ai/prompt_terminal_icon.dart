import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Terminal de Prompts IA.
class PromptTerminalIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PromptTerminalIcon({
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
          painter: _PromptTerminalPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PromptTerminalPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PromptTerminalPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _window = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.5, 4.0, 19.0, 16.0),
    const Radius.circular(3.0),
  );

  static final Path _promptCaret = Path()
    ..moveTo(6.5, 9.5)
    ..lineTo(9.5, 12.2)
    ..lineTo(6.5, 14.9)
    ..moveTo(11.0, 15.0)
    ..lineTo(14.8, 15.0);

  static final Path _sparkle = Path()
    ..moveTo(17.5, 6.8)
    ..cubicTo(17.5, 8.2, 18.5, 9.2, 19.9, 9.2)
    ..cubicTo(18.5, 9.2, 17.5, 10.2, 17.5, 11.6)
    ..cubicTo(17.5, 10.2, 16.5, 9.2, 15.1, 9.2)
    ..cubicTo(16.5, 9.2, 17.5, 8.2, 17.5, 6.8)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_window, mainStroke);
    canvas.drawPath(_promptCaret, mainStroke);

    canvas.drawPath(
      _sparkle,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _PromptTerminalPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
