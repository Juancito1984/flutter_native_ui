import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Tigo Money Bolivia.
class TigoMoneyIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const TigoMoneyIcon({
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
          painter: const _TigoMoneyIconPainter(),
        ),
      ),
    );
  }
}

class _TigoMoneyIconPainter extends CustomPainter {
  const _TigoMoneyIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Official Tigo logo vectors (viewBox 0 0 404.603 291.125, evenOdd for "o").
  static final Path _tigoLogoPath = Path()
    ..fillType = PathFillType.evenOdd
    // Eyebrow above "o"
    ..moveTo(317.47, 8.15)
    ..cubicTo(334.32, -0.2, 354.56, -0.49, 371.99, 6.27)
    ..cubicTo(382.05, 10.27, 391.64, 16.47, 397.88, 25.48)
    ..cubicTo(403.0, 33.24, 401.98, 42.86, 401.83, 51.68)
    ..cubicTo(396.61, 46.13, 391.39, 40.44, 384.94, 36.26)
    ..cubicTo(372.13, 27.42, 356.01, 24.05, 340.64, 25.8)
    ..cubicTo(321.87, 27.2, 303.5, 36.28, 292.24, 51.57)
    ..cubicTo(292.4, 44.08, 291.01, 36.14, 294.22, 29.08)
    ..cubicTo(298.49, 19.12, 308.09, 12.77, 317.47, 8.15)
    ..close()
    // Dot of "i"
    ..moveTo(107.1, 23.21)
    ..cubicTo(116.05, 20.97, 126.11, 26.67, 128.47, 35.66)
    ..cubicTo(131.91, 46.34, 122.81, 58.49, 111.64, 58.37)
    ..cubicTo(101.94, 58.95, 93.36, 50.09, 93.51, 40.51)
    ..cubicTo(93.36, 32.48, 99.32, 25.03, 107.1, 23.21)
    ..close()
    // Letter "t"
    ..moveTo(18.99, 40.8)
    ..cubicTo(22.95, 38.76, 27.54, 39.36, 31.83, 39.31)
    ..cubicTo(31.79, 48.56, 31.77, 57.81, 31.83, 67.06)
    ..cubicTo(45.94, 67.02, 60.04, 67.04, 74.15, 67.05)
    ..cubicTo(73.93, 72.17, 74.52, 77.34, 73.74, 82.42)
    ..cubicTo(72.08, 89.62, 64.55, 93.89, 57.53, 94.0)
    ..cubicTo(48.96, 94.12, 40.39, 94.08, 31.82, 94.01)
    ..cubicTo(31.77, 110.52, 31.81, 127.03, 31.81, 143.54)
    ..cubicTo(31.8, 149.98, 33.52, 157.22, 39.17, 161.03)
    ..cubicTo(44.88, 164.83, 52.11, 164.17, 58.62, 163.76)
    ..cubicTo(64.04, 163.44, 69.24, 161.77, 74.12, 159.46)
    ..cubicTo(73.74, 166.69, 75.49, 174.61, 71.41, 181.12)
    ..cubicTo(67.5, 187.53, 59.72, 190.04, 52.63, 190.78)
    ..cubicTo(42.88, 191.56, 32.76, 190.56, 23.75, 186.57)
    ..cubicTo(14.96, 182.81, 8.06, 175.11, 4.85, 166.15)
    ..cubicTo(2.19, 158.93, 1.38, 151.17, 1.49, 143.52)
    ..cubicTo(1.49, 119.51, 1.5, 95.5, 1.49, 71.49)
    ..cubicTo(1.59, 65.38, 2.28, 58.92, 5.82, 53.73)
    ..cubicTo(9.28, 48.63, 13.4, 43.65, 18.99, 40.8)
    ..close()
    // Letter "o" outer + inner counter
    ..moveTo(342.75, 64.46)
    ..cubicTo(355.25, 63.71, 368.15, 66.52, 378.63, 73.53)
    ..cubicTo(393.27, 83.26, 402.14, 100.1, 404.11, 117.35)
    ..cubicTo(405.71, 133.1, 403.56, 149.62, 395.78, 163.59)
    ..cubicTo(388.81, 176.37, 376.65, 186.29, 362.51, 189.98)
    ..cubicTo(345.32, 194.58, 325.65, 192.96, 310.9, 182.38)
    ..cubicTo(297.16, 172.85, 289.01, 156.81, 286.82, 140.48)
    ..cubicTo(284.97, 124.81, 287.15, 108.38, 294.52, 94.31)
    ..cubicTo(299.49, 84.77, 307.17, 76.56, 316.71, 71.5)
    ..cubicTo(324.67, 67.13, 333.73, 65.01, 342.75, 64.46)
    ..close()
    ..moveTo(337.13, 92.38)
    ..cubicTo(331.04, 93.87, 325.9, 98.22, 322.88, 103.64)
    ..cubicTo(318.02, 112.05, 317.43, 122.06, 317.89, 131.54)
    ..cubicTo(318.34, 140.49, 320.31, 149.93, 326.26, 156.93)
    ..cubicTo(332.7, 164.4, 343.55, 166.37, 352.88, 164.59)
    ..cubicTo(360.16, 163.11, 366.13, 157.62, 369.16, 150.97)
    ..cubicTo(373.14, 142.44, 373.54, 132.73, 372.85, 123.49)
    ..cubicTo(372.04, 114.43, 369.72, 104.73, 362.86, 98.27)
    ..cubicTo(356.17, 91.77, 345.94, 90.51, 337.13, 92.38)
    ..close()
    // Letter "g"
    ..moveTo(205.49, 69.5)
    ..cubicTo(218.21, 65.5, 231.95, 63.92, 245.13, 66.34)
    ..cubicTo(254.41, 68.15, 263.96, 73.03, 268.27, 81.86)
    ..cubicTo(271.63, 88.13, 270.28, 95.45, 270.53, 102.25)
    ..cubicTo(269.29, 102.26, 268.05, 102.27, 266.81, 102.28)
    ..cubicTo(256.5, 94.62, 243.3, 92.04, 230.69, 91.9)
    ..cubicTo(218.82, 91.69, 206.5, 96.4, 199.02, 105.85)
    ..cubicTo(193.06, 112.89, 190.67, 122.41, 191.16, 131.5)
    ..cubicTo(191.47, 141.58, 194.03, 152.4, 201.52, 159.65)
    ..cubicTo(209.53, 167.83, 221.7, 170.04, 232.71, 169.57)
    ..cubicTo(236.87, 169.31, 242.64, 168.17, 243.21, 163.15)
    ..cubicTo(243.74, 152.15, 243.58, 141.01, 241.07, 130.23)
    ..cubicTo(246.93, 130.39, 252.8, 130.05, 258.65, 130.42)
    ..cubicTo(266.15, 131.13, 273.32, 137.57, 272.81, 145.49)
    ..cubicTo(272.32, 156.44, 274.47, 168.1, 269.72, 178.4)
    ..cubicTo(265.46, 187.7, 255.49, 192.64, 245.91, 194.57)
    ..cubicTo(227.51, 198.14, 207.54, 196.49, 191.05, 187.1)
    ..cubicTo(176.96, 179.4, 166.08, 165.96, 162.07, 150.36)
    ..cubicTo(157.58, 133.08, 159.47, 113.84, 168.6, 98.35)
    ..cubicTo(176.6, 84.46, 190.33, 74.35, 205.49, 69.5)
    ..close()
    // Letter "i" stem
    ..moveTo(96.23, 69.74)
    ..cubicTo(103.33, 69.99, 111.04, 68.89, 117.42, 72.74)
    ..cubicTo(123.67, 76.22, 126.52, 83.63, 126.53, 90.5)
    ..cubicTo(126.64, 106.83, 126.54, 123.16, 126.59, 139.5)
    ..cubicTo(126.65, 144.8, 126.24, 150.16, 127.18, 155.41)
    ..cubicTo(127.72, 158.71, 129.53, 162.02, 132.64, 163.53)
    ..cubicTo(138.25, 166.51, 144.84, 165.81, 150.97, 165.86)
    ..cubicTo(150.89, 172.25, 151.65, 179.26, 148.06, 184.91)
    ..cubicTo(145.21, 189.35, 139.57, 190.61, 134.64, 190.8)
    ..cubicTo(124.61, 191.17, 113.73, 188.97, 106.35, 181.69)
    ..cubicTo(98.62, 174.19, 96.21, 162.94, 96.23, 152.52)
    ..cubicTo(96.22, 124.93, 96.21, 97.33, 96.23, 69.74)
    ..close()
    // Signature smile curve below "go"
    ..moveTo(192.49, 213.57)
    ..cubicTo(201.55, 225.12, 211.76, 236.06, 224.36, 243.79)
    ..cubicTo(239.56, 253.41, 257.74, 257.94, 275.67, 257.3)
    ..cubicTo(299.39, 256.96, 323.19, 248.58, 341.03, 232.75)
    ..cubicTo(347.61, 227.39, 352.57, 220.46, 357.7, 213.78)
    ..cubicTo(357.82, 223.58, 358.8, 233.73, 355.32, 243.12)
    ..cubicTo(351.06, 256.99, 339.83, 267.24, 328.06, 275.0)
    ..cubicTo(311.77, 285.68, 292.27, 291.89, 272.71, 291.05)
    ..cubicTo(247.54, 290.13, 222.46, 279.45, 205.43, 260.72)
    ..cubicTo(200.65, 255.52, 196.57, 249.54, 194.63, 242.68)
    ..cubicTo(191.34, 233.34, 192.19, 223.28, 192.49, 213.57)
    ..close();

  // Gently curving white horizontal divider line.
  static final Path _dividerPath = Path()
    ..moveTo(1.0, 14.95)
    ..quadraticBezierTo(12.0, 15.85, 23.0, 14.95);

  // Clean bold italic yellow "money" wordmark.
  static final Path _moneyPath = Path()
    // "m"
    ..moveTo(4.02, 20.15)
    ..lineTo(4.68, 17.28)
    ..moveTo(4.56, 17.95)
    ..cubicTo(4.95, 17.18, 6.18, 17.05, 6.12, 18.08)
    ..lineTo(5.65, 20.15)
    ..moveTo(6.1, 18.02)
    ..cubicTo(6.52, 17.18, 7.72, 17.05, 7.65, 18.08)
    ..lineTo(7.18, 20.15)
    // "o"
    ..moveTo(10.68, 18.7)
    ..cubicTo(10.52, 19.65, 9.75, 20.22, 9.05, 20.15)
    ..cubicTo(8.35, 20.08, 7.98, 19.42, 8.15, 18.52)
    ..cubicTo(8.32, 17.58, 9.05, 17.05, 9.75, 17.12)
    ..cubicTo(10.48, 17.2, 10.85, 17.85, 10.68, 18.7)
    ..close()
    // "n"
    ..moveTo(11.35, 20.15)
    ..lineTo(12.0, 17.28)
    ..moveTo(11.88, 18.0)
    ..cubicTo(12.38, 17.15, 13.62, 17.05, 13.5, 18.18)
    ..lineTo(13.02, 20.15)
    // "e"
    ..moveTo(14.32, 18.6)
    ..lineTo(16.75, 18.6)
    ..cubicTo(16.92, 17.65, 16.32, 17.12, 15.62, 17.12)
    ..cubicTo(14.8, 17.12, 14.22, 17.82, 14.12, 18.72)
    ..cubicTo(14.02, 19.65, 14.62, 20.18, 15.48, 20.18)
    ..cubicTo(15.95, 20.18, 16.35, 20.0, 16.58, 19.78)
    // "y"
    ..moveTo(17.78, 17.28)
    ..lineTo(18.38, 19.95)
    ..moveTo(20.05, 17.28)
    ..lineTo(18.12, 20.42)
    ..cubicTo(17.78, 21.0, 17.4, 21.35, 16.85, 21.48);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF00377B)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whiteFillPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final dividerPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.48
      ..isAntiAlias = true;

    final moneyPaint = Paint()
      ..color = const Color(0xFFFFC20E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.82
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);

    canvas.save();
    canvas.clipRRect(_badgeRect);

    // Official Tigo white wordmark + eyebrow + smile
    canvas.save();
    canvas.translate(5.05, 3.6);
    canvas.scale(0.0342, 0.0342);
    canvas.drawPath(_tigoLogoPath, whiteFillPaint);
    canvas.restore();

    // Curved divider line
    canvas.drawPath(_dividerPath, dividerPaint);

    // Bold italic yellow "money"
    canvas.drawPath(_moneyPath, moneyPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
