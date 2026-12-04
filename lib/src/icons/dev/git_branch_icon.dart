import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Rama Git (`git branch`).
class GitBranchIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const GitBranchIcon({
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
          painter: _GitBranchPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _GitBranchPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _GitBranchPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _trunkAndBranch = Path()
    ..moveTo(6.5, 7.6)
    ..lineTo(6.5, 16.4)
    ..moveTo(17.5, 7.6)
    ..cubicTo(17.5, 11.4, 13.5, 13.0, 6.5, 13.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(_trunkAndBranch, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(6.5, 5.5), 2.3, mainStroke);
    canvas.drawCircle(const Offset(6.5, 18.5), 2.3, mainStroke);
    canvas.drawCircle(const Offset(17.5, 5.5), 2.3, accentFill);
  }

  @override
  bool shouldRepaint(covariant _GitBranchPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
