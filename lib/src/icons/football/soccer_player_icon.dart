import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de silueta de jugador de fútbol.
class SoccerPlayerIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SoccerPlayerIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final ballAccent = secondaryColor ?? const Color(0xFFFFB703);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SoccerPlayerPainter(
            primaryColor: primary,
            accentColor: ballAccent,
          ),
        ),
      ),
    );
  }
}

class _SoccerPlayerPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _SoccerPlayerPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Dynamic athletic torso.
  static final Path _torsoPath = Path()
    ..moveTo(10.6, 7.6)
    ..lineTo(13.6, 8.2)
    ..lineTo(11.6, 13.6)
    ..lineTo(8.6, 12.8)
    ..close();

  // Arms stretched for balance.
  static final Path _armsPath = Path()
    ..moveTo(5.4, 8.4)
    ..lineTo(8.4, 9.6)
    ..lineTo(11.4, 8.2)
    ..lineTo(15.2, 9.8)
    ..lineTo(17.6, 8.2);

  // Standing & kicking legs.
  static final Path _legsPath = Path()
    ..moveTo(9.4, 13.0)
    ..lineTo(7.4, 16.6)
    ..lineTo(5.2, 20.4)
    ..moveTo(11.0, 13.2)
    ..lineTo(14.4, 15.2)
    ..lineTo(15.6, 19.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final playerFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final limbStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final ballFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final ballStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..isAntiAlias = true;

    // Head
    canvas.drawCircle(const Offset(13.0, 4.4), 2.1, playerFill);

    // Torso, arms, and legs
    canvas.drawPath(_torsoPath, playerFill);
    canvas.drawPath(_armsPath, limbStroke);
    canvas.drawPath(_legsPath, limbStroke..strokeWidth = 2.2);

    // Soccer ball
    canvas.drawCircle(const Offset(19.2, 19.2), 2.3, ballFill);
    canvas.drawCircle(const Offset(19.2, 19.2), 2.3, ballStroke);
    canvas.drawCircle(const Offset(19.2, 19.2), 0.7, playerFill);
  }

  @override
  bool shouldRepaint(covariant _SoccerPlayerPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
