import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de estrella con explosión de destellos para favoritos y reseñas (60–120 FPS).
class NativeStarBurst extends StatefulWidget {
  final double size;
  final Color starColor;
  final Color sparkleColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeStarBurst({
    super.key,
    this.size = 56.0,
    this.starColor = const Color(0xFFFFB300),
    this.sparkleColor = const Color(0xFFFF6D00),
    this.duration = const Duration(milliseconds: 950),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeStarBurst> createState() => _NativeStarBurstState();
}

class _NativeStarBurstState extends State<NativeStarBurst>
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
  void didUpdateWidget(covariant NativeStarBurst oldWidget) {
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
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _StarBurstPainter(
            animation: _controller,
            starColor: widget.starColor,
            sparkleColor: widget.sparkleColor,
          ),
        ),
      ),
    );
  }
}

class _StarBurstPainter extends CustomPainter {
  final Animation<double> animation;
  final Color starColor;
  final Color sparkleColor;

  _StarBurstPainter({
    required this.animation,
    required this.starColor,
    required this.sparkleColor,
  }) : super(repaint: animation);

  static final Path _starPath = _buildStar();

  static Path _buildStar() {
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final angle = (i * math.pi / 5) - math.pi / 2;
      final r = i.isEven ? 7.2 : 3.2;
      final x = math.cos(angle) * r;
      final y = math.sin(angle) * r;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Anillo expansivo
    if (t > 0.05 && t < 0.85) {
      final ringT = ((t - 0.05) / 0.8).clamp(0.0, 1.0);
      canvas.drawCircle(
        const Offset(12.0, 12.0),
        4.0 + ringT * 7.5,
        Paint()
          ..color = sparkleColor.withValues(alpha: (1.0 - ringT) * 0.65)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6 * (1.0 - ringT)
          ..isAntiAlias = true,
      );
    }

    // 8 chispas radiales
    if (t > 0.15) {
      final burstT = ((t - 0.15) / 0.85).clamp(0.0, 1.0);
      final alpha = (1.0 - burstT).clamp(0.0, 1.0);
      final dotPaint = Paint()
        ..color = sparkleColor.withValues(alpha: alpha)
        ..isAntiAlias = true;
      for (int i = 0; i < 8; i++) {
        final angle = i * math.pi / 4;
        final dist = 5.5 + burstT * 6.0;
        canvas.drawCircle(
          Offset(12.0 + math.cos(angle) * dist, 12.0 + math.sin(angle) * dist),
          1.25 * (1.0 - burstT * 0.5),
          dotPaint,
        );
      }
    }

    // Estrella central con rebote elástico
    final starScale = t < 0.5
        ? Curves.elasticOut.transform((t * 2.0).clamp(0.0, 1.0))
        : 1.0;

    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(0.35 + 0.65 * starScale);
    canvas.drawPath(
      _starPath,
      Paint()
        ..color = starColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _StarBurstPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.starColor != starColor ||
      oldDelegate.sparkleColor != sparkleColor;
}
