import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de botón de reproducción.
class PlayControlIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PlayControlIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF00E676));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PlayControlPainter(color: primary),
        ),
      ),
    );
  }
}

class _PlayControlPainter extends CustomPainter {
  final Color color;

  const _PlayControlPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final playPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final playPath = Path()
      ..moveTo(6, 4)
      ..lineTo(19, 12)
      ..lineTo(6, 20)
      ..close();
    canvas.drawPath(playPath, playPaint);
  }

  @override
  bool shouldRepaint(covariant _PlayControlPainter oldDelegate) =>
      oldDelegate.color != color;
}
