import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de explosión de confeti para celebraciones, goles y logros (60-120 FPS).
class NativeConfettiBurst extends StatefulWidget {
  final double size;
  final List<Color>? colors;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeConfettiBurst({
    super.key,
    this.size = 64.0,
    this.colors,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeConfettiBurst> createState() => _NativeConfettiBurstState();
}

class _NativeConfettiBurstState extends State<NativeConfettiBurst>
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
      reducedMotionValue: 0.45,
    );
  }

  @override
  void didUpdateWidget(covariant NativeConfettiBurst oldWidget) {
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
        reducedMotionValue: 0.45,
      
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
    final paletteColors = (widget.colors == null || widget.colors!.isEmpty)
        ? _defaultColors
        : widget.colors!;
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _ConfettiBurstPainter(
            animation: _controller,
            colors: paletteColors,
          ),
        ),
      ),
    );
  }

  static const List<Color> _defaultColors = [
    Color(0xFFFFB300),
    Color(0xFF00C853),
    Color(0xFF1E88E5),
    Color(0xFFE53935),
    Color(0xFF8E24AA),
    Color(0xFF00ACC1),
  ];
}

class _ConfettiParticle {
  final double angle;
  final double speed;
  final double spin;
  final bool isCircle;

  const _ConfettiParticle({
    required this.angle,
    required this.speed,
    required this.spin,
    required this.isCircle,
  });
}

class _ConfettiBurstPainter extends CustomPainter {
  static final RRect _pieceRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(-2.8, -1.4, 5.6, 2.8),
    const Radius.circular(0.8),
  );

  static const List<_ConfettiParticle> _particles = [
    _ConfettiParticle(
        angle: -math.pi * 0.92, speed: 22.0, spin: 4.0, isCircle: false),
    _ConfettiParticle(
        angle: -math.pi * 0.78, speed: 27.0, spin: -5.0, isCircle: true),
    _ConfettiParticle(
        angle: -math.pi * 0.65, speed: 24.0, spin: 6.0, isCircle: false),
    _ConfettiParticle(
        angle: -math.pi * 0.52, speed: 29.0, spin: -4.0, isCircle: false),
    _ConfettiParticle(
        angle: -math.pi * 0.38, speed: 25.0, spin: 5.0, isCircle: true),
    _ConfettiParticle(
        angle: -math.pi * 0.24, speed: 28.0, spin: -6.0, isCircle: false),
    _ConfettiParticle(
        angle: -math.pi * 0.10, speed: 22.0, spin: 4.5, isCircle: false),
    _ConfettiParticle(
        angle: math.pi * 0.08, speed: 18.0, spin: -3.5, isCircle: true),
    _ConfettiParticle(
        angle: math.pi * 0.28, speed: 15.0, spin: 4.0, isCircle: false),
    _ConfettiParticle(
        angle: math.pi * 0.72, speed: 16.0, spin: -4.0, isCircle: false),
    _ConfettiParticle(
        angle: math.pi * 0.90, speed: 18.0, spin: 3.5, isCircle: true),
    _ConfettiParticle(
        angle: -math.pi * 0.50, speed: 16.0, spin: 5.5, isCircle: false),
  ];

  final Animation<double> animation;
  final List<Color> colors;

  _ConfettiBurstPainter({
    required this.animation,
    required this.colors,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 64.0;
    canvas.scale(scale, scale);

    final ease = Curves.easeOutCubic.transform(t);
    final fade = t > 0.68 ? ((1.0 - t) / 0.32).clamp(0.0, 1.0) : 1.0;

    // Destello central al inicio de la explosión
    if (t < 0.32) {
      final burstAlpha = ((0.32 - t) / 0.32).clamp(0.0, 1.0);
      canvas.drawCircle(
        const Offset(32.0, 34.0),
        4.0 + t * 28.0,
        Paint()
          ..color = colors.first.withValues(alpha: burstAlpha * 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..isAntiAlias = true,
      );
    }

    // Partículas con trayectoria balística + gravedad + giro
    for (int i = 0; i < _particles.length; i++) {
      final p = _particles[i];
      final color = colors[i % colors.length].withValues(alpha: fade);
      final x = 32.0 + math.cos(p.angle) * p.speed * ease;
      final y = 34.0 + math.sin(p.angle) * p.speed * ease + (t * t * 14.0);

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      if (p.isCircle) {
        canvas.drawCircle(Offset(x, y), 2.2, paint);
      } else {
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(t * p.spin);
        canvas.drawRRect(_pieceRRect, paint);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiBurstPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.colors != colors;
}
