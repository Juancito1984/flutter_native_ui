import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de BNB (BNB Chain / Binance Coin).
class BinanceIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const BinanceIcon({
    super.key,
    this.size = 24.0,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: const _BinanceIconPainter(),
        ),
      ),
    );
  }
}

class _BinanceIconPainter extends CustomPainter {
  const _BinanceIconPainter();

  static final Path _bnbGlyphPath = _buildBnbHexPath();

  // Official BNB Chain hexagonal emblem with exact 120-degree C3v symmetry
  // on an R = 18 isometric lattice, centered at (12.0, 12.0).
  static Path _buildBnbHexPath() {
    const double s3 = 1.7320508075688772;
    const double scale = 8.28 / 18.0;
    const double cx = 12.0;
    const double cy = 12.0;

    void addRotatedPoly(
      Path target,
      List<(double, double)> pts,
      double angleRad,
    ) {
      final cosA = math.cos(angleRad);
      final sinA = math.sin(angleRad);
      for (var i = 0; i < pts.length; i++) {
        final (x, y) = pts[i];
        final rx = cx + (x * cosA - y * sinA) * scale;
        final ry = cy + (x * sinA + y * cosA) * scale;
        if (i == 0) {
          target.moveTo(rx, ry);
        } else {
          target.lineTo(rx, ry);
        }
      }
      target.close();
    }

    final path = Path();

    // Central 3-armed "Y" core
    const centerY = <(double, double)>[
      (0.0, -4.0),
      (3.5 * s3, -7.5),
      (5.5 * s3, -5.5),
      (5.5 * s3, -1.5),
      (2.0 * s3, 2.0),
      (2.0 * s3, 9.0),
      (0.0, 11.0),
      (-2.0 * s3, 9.0),
      (-2.0 * s3, 2.0),
      (-5.5 * s3, -1.5),
      (-5.5 * s3, -5.5),
      (-3.5 * s3, -7.5),
    ];
    addRotatedPoly(path, centerY, 0.0);

    // Base outer big chevron, isometric diamond, and small corner chevron
    // rotated by 0°, 120°, and 240° to form all 9 surrounding facets.
    const bigChevron = <(double, double)>[
      (0.0, -18.0),
      (5.5 * s3, -12.5),
      (3.5 * s3, -10.5),
      (0.0, -14.0),
      (-3.5 * s3, -10.5),
      (-5.5 * s3, -12.5),
    ];
    const diamond = <(double, double)>[
      (0.0, -11.0),
      (2.0 * s3, -9.0),
      (0.0, -7.0),
      (-2.0 * s3, -9.0),
    ];
    const smallChevron = <(double, double)>[
      (0.0, 18.0),
      (2.0 * s3, 16.0),
      (2.0 * s3, 12.0),
      (0.0, 14.0),
      (-2.0 * s3, 12.0),
      (-2.0 * s3, 16.0),
    ];

    const step = 2.0 * math.pi / 3.0;
    for (var k = 0; k < 3; k++) {
      final angle = k * step;
      addRotatedPoly(path, bigChevron, angle);
      addRotatedPoly(path, diamond, angle);
      addRotatedPoly(path, smallChevron, angle);
    }

    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.translate(1.0, 1.0);
    canvas.scale(22.0 / 24.0, 22.0 / 24.0);

    final coinPaint = Paint()
      ..color = const Color(0xFFF0B90B)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final glyphPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 12.0, coinPaint);
    canvas.drawPath(_bnbGlyphPath, glyphPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
