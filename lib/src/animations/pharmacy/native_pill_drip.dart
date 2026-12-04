import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de cápsula con goteo de sustancia activa.
class NativePillDrip extends StatefulWidget {
  final double size;
  final Color? pillColor;
  final Color? dropColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativePillDrip({
    super.key,
    this.size = 48.0,
    this.pillColor,
    this.dropColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativePillDrip> createState() => _NativePillDripState();
}

class _NativePillDripState extends State<NativePillDrip>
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
  void didUpdateWidget(covariant NativePillDrip oldWidget) {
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
    final palette = (widget.pillColor == null || widget.dropColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primaryPill = widget.pillColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFE53935));
    final activeDrop = widget.dropColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF0288D1));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _PillDripPainter(
            animation: _controller,
            pillColor: primaryPill,
            dropColor: activeDrop,
          ),
        ),
      ),
    );
  }
}

class _PillDripPainter extends CustomPainter {
  static final RRect _pillRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(4, 5, 16, 8),
    const Radius.circular(4),
  );

  final Animation<double> animation;
  final Color pillColor;
  final Color dropColor;

  _PillDripPainter({
    required this.animation,
    required this.pillColor,
    required this.dropColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final strokePaint = Paint()
      ..color = pillColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..isAntiAlias = true;

    // Horizontal Capsule
    canvas.drawRRect(_pillRRect, strokePaint);

    // Drip Drop Line
    final dropY = 13.0 + (progress * 8.0);
    final dropAlpha = (1.0 - progress).clamp(0.0, 1.0);
    final dropPaint = Paint()
      ..color = dropColor.withValues(alpha: dropAlpha)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(12.0, dropY),
      1.8 * (1.0 - progress * 0.4),
      dropPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _PillDripPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.pillColor != pillColor ||
      oldDelegate.dropColor != dropColor;
}
