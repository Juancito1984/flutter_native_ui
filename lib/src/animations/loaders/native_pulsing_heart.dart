import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de corazón latiente.
class NativePulsingHeart extends StatefulWidget {
  final double size;
  final Color? color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativePulsingHeart({
    super.key,
    this.size = 44.0,
    this.color,
    this.duration = const Duration(milliseconds: 1000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativePulsingHeart> createState() => _NativePulsingHeartState();
}

class _NativePulsingHeartState extends State<NativePulsingHeart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curvedAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener(_handleStatusChange);
    _curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.15).animate(
      _curvedAnimation,
    );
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
  void didUpdateWidget(covariant NativePulsingHeart oldWidget) {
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
    _curvedAnimation.dispose();
    _controller.removeStatusListener(_handleStatusChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette =
        widget.color == null ? NativeUiTheme.resolve(context) : null;
    final heartColor = widget.color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _HeartPainter(color: heartColor),
          ),
        ),
      ),
    );
  }
}

class _HeartPainter extends CustomPainter {
  static final Path _heartPath = Path()
    ..moveTo(12, 21.35)
    ..lineTo(10.55, 20.03)
    ..cubicTo(5.4, 15.36, 2, 12.28, 2, 8.5)
    ..cubicTo(2, 5.42, 4.42, 3, 7.5, 3)
    ..cubicTo(9.24, 3, 10.91, 3.81, 12, 5.09)
    ..cubicTo(13.09, 3.81, 14.76, 3, 16.5, 3)
    ..cubicTo(19.58, 3, 22, 5.42, 22, 8.5)
    ..cubicTo(22, 12.28, 18.6, 15.36, 13.45, 20.04)
    ..close();

  final Color color;

  const _HeartPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final heartPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_heartPath, heartPaint);
  }

  @override
  bool shouldRepaint(covariant _HeartPainter oldDelegate) =>
      oldDelegate.color != color;
}
