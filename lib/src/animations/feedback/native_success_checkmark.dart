import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de marca de verificación de éxito (Checkmark).
class NativeSuccessCheckmark extends StatefulWidget {
  final double size;
  final Color? color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeSuccessCheckmark({
    super.key,
    this.size = 56.0,
    this.color,
    this.duration = const Duration(milliseconds: 1000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeSuccessCheckmark> createState() => _NativeSuccessCheckmarkState();
}

class _NativeSuccessCheckmarkState extends State<NativeSuccessCheckmark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener(_handleStatusChange);
  }

  NativeAnimationMode get _effectiveMode =>
      widget.repeat ? NativeAnimationMode.repeat : NativeAnimationMode.forward;

  void _handleStatusChange(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onCompleted?.call();
    }
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    syncNativeAnimationController(
      controller: _controller,
      duration: widget.duration,
      disableAnimations: MediaQuery.disableAnimationsOf(context),
      mode: _effectiveMode,
      animate: widget.animate,
    );
  }

  @override
  void didUpdateWidget(covariant NativeSuccessCheckmark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.animate != widget.animate ||
        oldWidget.repeat != widget.repeat) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: _effectiveMode,
        animate: widget.animate,
        modeChanged: oldWidget.repeat != widget.repeat,
      );
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatusChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette =
        widget.color == null ? NativeUiTheme.resolve(context) : null;
    final checkColor = widget.color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF4CAF50));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _SuccessCheckmarkPainter(
            animation: _controller,
            color: checkColor,
          ),
        ),
      ),
    );
  }
}

class _SuccessCheckmarkPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _SuccessCheckmarkPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Círculo de fondo con animación
    final circlePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..isAntiAlias = true;

    final circleProgress = (progress / 0.6).clamp(0.0, 1.0);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.57,
      6.28 * circleProgress,
      false,
      circlePaint,
    );

    // Checkmark dibujado progresivamente
    if (progress > 0.5) {
      final checkProgress = ((progress - 0.5) / 0.5).clamp(0.0, 1.0);

      final checkPaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true;

      final p1 = Offset(size.width * 0.28, size.height * 0.52);
      final p2 = Offset(size.width * 0.45, size.height * 0.68);
      final p3 = Offset(size.width * 0.72, size.height * 0.36);

      final checkPath = Path();
      if (checkProgress < 0.5) {
        final subProgress = checkProgress / 0.5;
        checkPath.moveTo(p1.dx, p1.dy);
        checkPath.lineTo(
          p1.dx + (p2.dx - p1.dx) * subProgress,
          p1.dy + (p2.dy - p1.dy) * subProgress,
        );
      } else {
        final subProgress = (checkProgress - 0.5) / 0.5;
        checkPath.moveTo(p1.dx, p1.dy);
        checkPath.lineTo(p2.dx, p2.dy);
        checkPath.lineTo(
          p2.dx + (p3.dx - p2.dx) * subProgress,
          p2.dy + (p3.dy - p2.dy) * subProgress,
        );
      }

      canvas.drawPath(checkPath, checkPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SuccessCheckmarkPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
