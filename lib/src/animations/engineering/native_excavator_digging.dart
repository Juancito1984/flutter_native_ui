import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Excavadora en Movimiento de Excavación.
class NativeExcavatorDigging extends StatefulWidget {
  final double size;
  final Color? excavatorColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeExcavatorDigging({
    super.key,
    this.size = 56.0,
    this.excavatorColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeExcavatorDigging> createState() => _NativeExcavatorDiggingState();
}

class _NativeExcavatorDiggingState extends State<NativeExcavatorDigging>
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
      widget.repeat ? NativeAnimationMode.repeatReverse : NativeAnimationMode.forward;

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
  void didUpdateWidget(covariant NativeExcavatorDigging oldWidget) {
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
        widget.excavatorColor == null ? NativeUiTheme.resolve(context) : null;
    final color = widget.excavatorColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _ExcavatorDiggingPainter(
            animation: _controller,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _ExcavatorDiggingPainter extends CustomPainter {
  static final RRect _trackRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2, 16, 14, 5),
    const Radius.circular(2.5),
  );
  static final RRect _cabinRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5, 10, 8, 6),
    const Radius.circular(1.5),
  );
  static final Path _armPath = Path()
    ..moveTo(0, 0)
    ..lineTo(5, -7)
    ..lineTo(10, -2)
    ..lineTo(11, 3);

  final Animation<double> animation;
  final Color color;

  _ExcavatorDiggingPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Track Base
    canvas.drawRRect(_trackRRect, strokePaint);

    // Cabin
    canvas.drawRRect(_cabinRRect, fillPaint);

    // Moving Arm
    final armAngle = math.sin(animation.value * math.pi) * 0.25;
    canvas.save();
    canvas.translate(11, 11);
    canvas.rotate(armAngle);
    canvas.drawPath(_armPath, strokePaint..strokeWidth = 2.0);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ExcavatorDiggingPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
