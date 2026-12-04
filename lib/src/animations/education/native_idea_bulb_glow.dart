import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de bombilla de idea con destello resplandeciente.
class NativeIdeaBulbGlow extends StatefulWidget {
  final double size;
  final Color? bulbColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeIdeaBulbGlow({
    super.key,
    this.size = 48.0,
    this.bulbColor,
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeIdeaBulbGlow> createState() => _NativeIdeaBulbGlowState();
}

class _NativeIdeaBulbGlowState extends State<NativeIdeaBulbGlow>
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
      reducedMotionValue: 1.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeIdeaBulbGlow oldWidget) {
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
        widget.bulbColor == null ? NativeUiTheme.resolve(context) : null;
    final color = widget.bulbColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _IdeaBulbGlowPainter(
            animation: _controller,
            bulbColor: color,
          ),
        ),
      ),
    );
  }
}

class _IdeaBulbGlowPainter extends CustomPainter {
  static final Path _bulbPath = Path()
    ..moveTo(9, 18)
    ..lineTo(15, 18)
    ..lineTo(15, 16)
    ..cubicTo(18, 14, 19, 10, 17, 6.5)
    ..cubicTo(15, 3, 9, 3, 7, 6.5)
    ..cubicTo(5, 10, 6, 14, 9, 16)
    ..close();

  final Animation<double> animation;
  final Color bulbColor;

  _IdeaBulbGlowPainter({
    required this.animation,
    required this.bulbColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bulbStroke = Paint()
      ..color = bulbColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final glowAlpha = 0.3 + (animation.value * 0.7);
    final glowPaint = Paint()
      ..color = bulbColor.withValues(alpha: glowAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    // Bulb Contour
    canvas.drawPath(_bulbPath, bulbStroke);

    // Rays Glow
    canvas.drawLine(const Offset(12, 1), const Offset(12, 3), glowPaint);
    canvas.drawLine(const Offset(4, 5), const Offset(6, 6.5), glowPaint);
    canvas.drawLine(const Offset(20, 5), const Offset(18, 6.5), glowPaint);
  }

  @override
  bool shouldRepaint(covariant _IdeaBulbGlowPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.bulbColor != bulbColor;
}
