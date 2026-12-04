import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de marcador guardado con rebote elástico y destellos (60–120 FPS).
class NativeBookmarkPop extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? sparkleColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeBookmarkPop({
    super.key,
    this.size = 48.0,
    this.color,
    this.sparkleColor,
    this.duration = const Duration(milliseconds: 850),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeBookmarkPop> createState() => _NativeBookmarkPopState();
}

class _NativeBookmarkPopState extends State<NativeBookmarkPop>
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
  void didUpdateWidget(covariant NativeBookmarkPop oldWidget) {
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
    final palette = (widget.color == null || widget.sparkleColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final ribbonColor = widget.color ??
        (palette!.isDark ? palette.primary : palette.primary);
    final accentColor = widget.sparkleColor ??
        (palette!.isDark ? palette.secondary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _BookmarkPopPainter(
            animation: _controller,
            ribbonColor: ribbonColor,
            sparkleColor: accentColor,
          ),
        ),
      ),
    );
  }
}

class _BookmarkPopPainter extends CustomPainter {
  final Animation<double> animation;
  final Color ribbonColor;
  final Color sparkleColor;

  _BookmarkPopPainter({
    required this.animation,
    required this.ribbonColor,
    required this.sparkleColor,
  }) : super(repaint: animation);

  static final Path _ribbon = Path()
    ..moveTo(-5.5, -7.8)
    ..cubicTo(-5.5, -8.8, -4.7, -9.5, -3.7, -9.5)
    ..lineTo(3.7, -9.5)
    ..cubicTo(4.7, -9.5, 5.5, -8.8, 5.5, -7.8)
    ..lineTo(5.5, 9.2)
    ..lineTo(0.0, 5.2)
    ..lineTo(-5.5, 9.2)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final pop = Curves.elasticOut.transform(t.clamp(0.0, 1.0));
    final ribbonScale = 0.65 + 0.35 * pop;

    if (t > 0.12 && t < 0.92) {
      final burst = ((t - 0.12) / 0.8).clamp(0.0, 1.0);
      final dotPaint = Paint()
        ..color = sparkleColor.withValues(alpha: 1.0 - burst)
        ..isAntiAlias = true;
      for (int i = 0; i < 6; i++) {
        final angle = -math.pi + (i / 5.0) * math.pi;
        final r = 5.0 + burst * 5.0;
        canvas.drawCircle(
          Offset(12.0 + math.cos(angle) * r, 5.0 + math.sin(angle) * r * 0.7),
          1.1 * (1.0 - burst * 0.4),
          dotPaint,
        );
      }
    }

    canvas.save();
    canvas.translate(12.0, 12.6);
    canvas.scale(ribbonScale);
    canvas.drawPath(
      _ribbon,
      Paint()
        ..color = ribbonColor.withValues(alpha: 0.2 + 0.8 * t)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _ribbon,
      Paint()
        ..color = ribbonColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BookmarkPopPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.ribbonColor != ribbonColor ||
      oldDelegate.sparkleColor != sparkleColor;
}
