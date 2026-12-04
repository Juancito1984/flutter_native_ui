import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de código QR.
class BarcodeQrIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BarcodeQrIcon({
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
          painter: _BarcodeQrPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _BarcodeQrPainter extends CustomPainter {
  static const Radius _finderRadius = Radius.circular(1.2);
  static const Radius _coreRadius = Radius.circular(0.5);
  static const Radius _moduleRadius = Radius.circular(0.4);

  // 3 marcadores de posición QR (esquinas superior izquierda, superior derecha e inferior izquierda)
  static final RRect _topLeftFrame = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.0, 3.0, 6.6, 6.6),
    _finderRadius,
  );
  static final RRect _topRightFrame = RRect.fromRectAndRadius(
    const Rect.fromLTWH(14.4, 3.0, 6.6, 6.6),
    _finderRadius,
  );
  static final RRect _bottomLeftFrame = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.0, 14.4, 6.6, 6.6),
    _finderRadius,
  );

  // Núcleos internos de los 3 marcadores de posición
  static final RRect _topLeftCore = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.0, 5.0, 2.6, 2.6),
    _coreRadius,
  );
  static final RRect _topRightCore = RRect.fromRectAndRadius(
    const Rect.fromLTWH(16.4, 5.0, 2.6, 2.6),
    _coreRadius,
  );
  static final RRect _bottomLeftCore = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.0, 16.4, 2.6, 2.6),
    _coreRadius,
  );

  // Módulos de temporización y datos primarios
  static final List<RRect> _primaryModules = [
    // Columna central de temporización
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(11.1, 2.8, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(11.1, 6.6, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(11.1, 15.0, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(11.1, 19.6, 1.8, 1.8),
      _moduleRadius,
    ),
    // Fila central de temporización
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.8, 11.1, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(6.6, 11.1, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(15.0, 11.1, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(19.6, 11.1, 1.8, 1.8),
      _moduleRadius,
    ),
    // Cuadrante de datos inferior derecho
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(13.8, 13.8, 2.0, 2.0),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(16.8, 13.8, 2.0, 2.0),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(19.8, 16.8, 2.0, 2.0),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(13.8, 19.8, 2.0, 2.0),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(16.8, 19.8, 2.0, 2.0),
      _moduleRadius,
    ),
  ];

  // Módulos destacados en color de acento (centro, alineación y ancla inferior derecha)
  static final List<RRect> _accentModules = [
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(11.1, 11.1, 1.8, 1.8),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(16.8, 16.8, 2.0, 2.0),
      _moduleRadius,
    ),
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(19.8, 19.8, 2.0, 2.0),
      _moduleRadius,
    ),
  ];

  final Color primaryColor;
  final Color accentColor;

  const _BarcodeQrPainter({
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
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final primaryFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // 3 patrones posicionadores QR (marco exterior + núcleo interior)
    canvas.drawRRect(_topLeftFrame, primaryStroke);
    canvas.drawRRect(_topLeftCore, accentFill);

    canvas.drawRRect(_topRightFrame, primaryStroke);
    canvas.drawRRect(_topRightCore, accentFill);

    canvas.drawRRect(_bottomLeftFrame, primaryStroke);
    canvas.drawRRect(_bottomLeftCore, accentFill);

    // Módulos de datos y temporización QR
    for (final module in _primaryModules) {
      canvas.drawRRect(module, primaryFill);
    }
    for (final module in _accentModules) {
      canvas.drawRRect(module, accentFill);
    }
  }

  @override
  bool shouldRepaint(covariant _BarcodeQrPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
