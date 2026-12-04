import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de placa PCB con pistas de cobre, pads y componente SMD.
class CircuitBoardPcbIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CircuitBoardPcbIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF2E7D32));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFF9A825));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CircuitBoardPcbPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CircuitBoardPcbPainter extends CustomPainter {
  static final RRect _boardRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.4, 3.4, 17.2, 17.2),
    const Radius.circular(2.4),
  );

  static final RRect _smdChipRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(9.6, 9.6, 4.8, 4.8),
    const Radius.circular(0.8),
  );

  static final Path _tracesPath = Path()
    // Pista superior izquierda -> chip
    ..moveTo(7.2, 7.2)
    ..lineTo(10.6, 7.2)
    ..lineTo(10.6, 9.6)
    // Pista derecha -> chip
    ..moveTo(14.4, 11.4)
    ..lineTo(16.2, 11.4)
    ..lineTo(17.4, 10.2)
    ..lineTo(17.4, 7.6)
    // Pista inferior izquierda -> chip
    ..moveTo(9.6, 13.0)
    ..lineTo(7.4, 13.0)
    ..lineTo(6.4, 14.2)
    ..lineTo(6.4, 16.4)
    // Pista inferior derecha -> chip
    ..moveTo(13.2, 14.4)
    ..lineTo(13.2, 16.8)
    ..lineTo(16.0, 16.8);

  final Color primaryColor;
  final Color accentColor;

  const _CircuitBoardPcbPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final boardFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final boardStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Placa PCB exterior
    canvas.drawRRect(_boardRRect, boardFill);
    canvas.drawRRect(_boardRRect, boardStroke);

    // Pistas de cobre
    canvas.drawPath(_tracesPath, accentStroke);

    // Chip SMD central
    canvas.drawRRect(
        _smdChipRRect, boardFill..color = primaryColor.withValues(alpha: 0.22));
    canvas.drawRRect(_smdChipRRect, boardStroke..strokeWidth = 1.4);

    // Pads / vías de soldadura
    const pads = [
      Offset(6.8, 7.2),
      Offset(17.4, 7.0),
      Offset(6.4, 16.8),
      Offset(16.6, 16.8),
    ];
    for (final pad in pads) {
      canvas.drawCircle(pad, 1.15, accentFill);
    }
  }

  @override
  bool shouldRepaint(covariant _CircuitBoardPcbPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
