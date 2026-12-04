import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de teclado de piano / sintetizador musical.
class PianoKeysIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PianoKeysIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF5E35B1));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PianoKeysPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PianoKeysPainter extends CustomPainter {
  static final RRect _frameRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.8, 5.2, 18.4, 13.6),
    const Radius.circular(2.0),
  );

  static const List<Rect> _blackKeys = [
    Rect.fromLTWH(6.3, 5.4, 2.2, 7.6),
    Rect.fromLTWH(10.9, 5.4, 2.2, 7.6),
    Rect.fromLTWH(15.5, 5.4, 2.2, 7.6),
  ];

  final Color primaryColor;
  final Color accentColor;

  const _PianoKeysPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Marco exterior del teclado
    canvas.drawRRect(_frameRRect, primaryStroke);

    // Divisiones inferiores entre teclas blancas
    canvas.drawLine(
      const Offset(7.4, 13.0),
      const Offset(7.4, 18.8),
      primaryStroke..strokeWidth = 1.35,
    );
    canvas.drawLine(
      const Offset(12.0, 13.0),
      const Offset(12.0, 18.8),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(16.6, 13.0),
      const Offset(16.6, 18.8),
      primaryStroke,
    );

    // Teclas sostenidas/bemoles destacadas en color de acento
    for (final keyRect in _blackKeys) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          keyRect,
          bottomLeft: const Radius.circular(0.8),
          bottomRight: const Radius.circular(0.8),
        ),
        accentFill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PianoKeysPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
