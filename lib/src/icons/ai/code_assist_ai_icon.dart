import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Asistente de Código IA (`</>` + destello).
class CodeAssistAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CodeAssistAiIcon({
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
          painter: _CodeAssistAiPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CodeAssistAiPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _CodeAssistAiPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _brackets = Path()
    ..moveTo(7.8, 8.0)
    ..lineTo(3.2, 12.6)
    ..lineTo(7.8, 17.2)
    ..moveTo(15.2, 8.0)
    ..lineTo(19.8, 12.6)
    ..lineTo(15.2, 17.2)
    ..moveTo(12.8, 7.2)
    ..lineTo(10.2, 18.0);

  static final Path _sparkle = Path()
    ..moveTo(19.4, 2.5)
    ..cubicTo(19.4, 4.1, 20.5, 5.2, 22.1, 5.2)
    ..cubicTo(20.5, 5.2, 19.4, 6.3, 19.4, 7.9)
    ..cubicTo(19.4, 6.3, 18.3, 5.2, 16.7, 5.2)
    ..cubicTo(18.3, 5.2, 19.4, 4.1, 19.4, 2.5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _brackets,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _sparkle,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _CodeAssistAiPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
