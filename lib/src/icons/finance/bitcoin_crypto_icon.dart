import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Binance / Cripto.
class BitcoinCryptoIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BitcoinCryptoIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final primary = color ?? const Color(0xFFF0B90B);
    final accent = secondaryColor ?? primary;

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _BitcoinCryptoPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _BitcoinCryptoPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _BitcoinCryptoPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Official Binance emblem outer chevrons & side diamonds (24x24 viewBox).
  static final Path _outerEmblemPath = Path()
    // Top chevron
    ..moveTo(11.9885, 0.0115)
    ..lineTo(19.3415, 7.3405)
    ..lineTo(16.6241, 10.0559)
    ..lineTo(11.9885, 5.4203)
    ..lineTo(7.353, 10.0798)
    ..lineTo(4.6356, 7.3644)
    ..close()
    // Bottom chevron
    ..moveTo(16.624, 13.9202)
    ..lineTo(19.3415, 16.6356)
    ..lineTo(11.9885, 23.9886)
    ..lineTo(4.6355, 16.6366)
    ..lineTo(7.353, 13.9202)
    ..lineTo(11.9885, 18.5797)
    ..close()
    // Left diamond
    ..moveTo(2.7164, 9.2836)
    ..lineTo(5.4088, 12.0)
    ..lineTo(2.7174, 14.6924)
    ..lineTo(0.0, 12.0)
    ..close()
    // Right diamond
    ..moveTo(21.2606, 9.2836)
    ..lineTo(24.0, 12.0)
    ..lineTo(21.2846, 14.7164)
    ..lineTo(18.5682, 12.0)
    ..close();

  // Official Binance center diamond.
  static final Path _centerDiamondPath = Path()
    ..moveTo(11.9886, 9.2846)
    ..lineTo(14.7049, 11.976)
    ..lineTo(11.9885, 14.6934)
    ..lineTo(9.2721, 12.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Slight uniform inset so sharp diamond apexes stay crisp inside 24x24.
    canvas.translate(1.0, 1.0);
    canvas.scale(22.0 / 24.0, 22.0 / 24.0);

    final primaryPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_outerEmblemPath, primaryPaint);
    canvas.drawPath(_centerDiamondPath, accentPaint);
  }

  @override
  bool shouldRepaint(covariant _BitcoinCryptoPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
