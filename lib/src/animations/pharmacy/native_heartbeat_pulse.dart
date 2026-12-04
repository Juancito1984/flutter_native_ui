import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de pulso de electrocardiograma (ECG / Latido).
class NativeHeartbeatPulse extends StatefulWidget {
  final double width;
  final double height;
  final Color? lineColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeHeartbeatPulse({
    super.key,
    this.width = 54.0,
    this.height = 36.0,
    this.lineColor,
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeHeartbeatPulse> createState() => _NativeHeartbeatPulseState();
}

class _NativeHeartbeatPulseState extends State<NativeHeartbeatPulse>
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
      reducedMotionValue: 1.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeHeartbeatPulse oldWidget) {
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
        reducedMotionValue: 1.0,
      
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
        widget.lineColor == null ? NativeUiTheme.resolve(context) : null;
    final activeColor = widget.lineColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.width, widget.height),
          willChange: true,
          painter: _HeartbeatPulsePainter(
            animation: _controller,
            lineColor: activeColor,
          ),
        ),
      ),
    );
  }
}

class _HeartbeatPulsePainter extends CustomPainter {
  final Animation<double> animation;
  final Color lineColor;

  Size? _cachedSize;
  Path? _cachedPath;

  _HeartbeatPulsePainter({
    required this.animation,
    required this.lineColor,
  }) : super(repaint: animation);

  Path _ecgPathFor(Size size) {
    if (_cachedSize == size && _cachedPath != null) {
      return _cachedPath!;
    }
    final midY = size.height / 2;
    final w = size.width;
    final path = Path()
      ..moveTo(0, midY)
      ..lineTo(w * 0.25, midY)
      ..lineTo(w * 0.35, midY - size.height * 0.35)
      ..lineTo(w * 0.45, midY + size.height * 0.4)
      ..lineTo(w * 0.55, midY - size.height * 0.45)
      ..lineTo(w * 0.65, midY + size.height * 0.2)
      ..lineTo(w * 0.75, midY)
      ..lineTo(w, midY);
    _cachedSize = size;
    _cachedPath = path;
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final midY = size.height / 2;
    final dotX = animation.value * size.width;

    canvas.drawPath(_ecgPathFor(size), linePaint);
    canvas.drawCircle(Offset(dotX, midY), 3.0, Paint()..color = lineColor);
  }

  @override
  bool shouldRepaint(covariant _HeartbeatPulsePainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.lineColor != lineColor;
}
