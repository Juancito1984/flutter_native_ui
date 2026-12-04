import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Carga de esqueleto con animación Shimmer (brillo barrido).
class NativeSkeletonShimmer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Color? baseColor;
  final Color? highlightColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeSkeletonShimmer({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8.0,
    this.baseColor,
    this.highlightColor,
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeSkeletonShimmer> createState() => _NativeSkeletonShimmerState();
}

class _NativeSkeletonShimmerState extends State<NativeSkeletonShimmer>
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
      reducedMotionValue: 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeSkeletonShimmer oldWidget) {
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
        reducedMotionValue: 0.0,
      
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
    final isDark = (widget.baseColor == null || widget.highlightColor == null)
        ? NativeUiTheme.resolve(context).isDark
        : false;
    final base = widget.baseColor ??
        (isDark ? const Color(0xFF2C2C2C) : const Color(0xFFE0E0E0));
    final highlight = widget.highlightColor ??
        (isDark ? const Color(0xFF3D3D3D) : const Color(0xFFF5F5F5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final effectiveWidth = widget.width.isInfinite
              ? (constraints.hasBoundedWidth ? constraints.maxWidth : 200.0)
              : widget.width;

          return RepaintBoundary(
            child: CustomPaint(
              size: Size(effectiveWidth, widget.height),
              willChange: true,
              painter: _SkeletonShimmerPainter(
                animation: _controller,
                borderRadius: widget.borderRadius,
                baseColor: base,
                highlightColor: highlight,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SkeletonShimmerPainter extends CustomPainter {
  final Animation<double> animation;
  final double borderRadius;
  final Color baseColor;
  final Color highlightColor;

  _SkeletonShimmerPainter({
    required this.animation,
    required this.borderRadius,
    required this.baseColor,
    required this.highlightColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final t = animation.value;
    final startStop = (t - 0.3).clamp(0.0, 1.0);
    final midStop = t.clamp(0.0, 1.0);
    final endStop = (t + 0.3).clamp(0.0, 1.0);

    final gradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [baseColor, highlightColor, baseColor],
      stops: [startStop, midStop, endStop],
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..isAntiAlias = true;

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _SkeletonShimmerPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.borderRadius != borderRadius ||
      oldDelegate.baseColor != baseColor ||
      oldDelegate.highlightColor != highlightColor;
}
