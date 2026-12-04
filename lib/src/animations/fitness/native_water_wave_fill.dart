import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Gota de Agua Llenándose con Ondas de Líquido.
class NativeWaterWaveFill extends StatefulWidget {
  final double size;
  final Color waveColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  /// Nivel de llenado determinado opcional entre `0.0` y `1.0`.
  /// Cuando es `null`, el nivel sube y oscila de forma continua.
  final double? progress;

  const NativeWaterWaveFill({
    super.key,
    this.size = 56.0,
    this.waveColor = const Color(0xFF0288D1),
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
    this.progress,
  });

  @override
  State<NativeWaterWaveFill> createState() => _NativeWaterWaveFillState();
}

class _NativeWaterWaveFillState extends State<NativeWaterWaveFill>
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
      targetValue: widget.progress,
    );
  }

  @override
  void didUpdateWidget(covariant NativeWaterWaveFill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.animate != widget.animate ||
        oldWidget.repeat != widget.repeat ||
        oldWidget.progress != widget.progress) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: _effectiveMode,
        animate: widget.animate,
        modeChanged: oldWidget.repeat != widget.repeat,
        targetValue: widget.progress,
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
          painter: _WaterWaveFillPainter(
            animation: _controller,
            waveColor: widget.waveColor,
            isDeterminate: widget.progress != null,
          ),
        ),
      ),
    );
  }
}

class _WaterWaveFillPainter extends CustomPainter {
  static final Path _dropPath = Path()
    ..moveTo(12.0, 3.0)
    ..cubicTo(12.0, 3.0, 5.0, 11.0, 5.0, 15.0)
    ..cubicTo(5.0, 19.0, 8.0, 21.0, 12.0, 21.0)
    ..cubicTo(16.0, 21.0, 19.0, 19.0, 19.0, 15.0)
    ..cubicTo(19.0, 11.0, 12.0, 3.0, 12.0, 3.0)
    ..close();

  final Animation<double> animation;
  final Color waveColor;
  final bool isDeterminate;

  _WaterWaveFillPainter({
    required this.animation,
    required this.waveColor,
    required this.isDeterminate,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final borderPaint = Paint()
      ..color = waveColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..isAntiAlias = true;

    canvas.drawPath(_dropPath, borderPaint);

    // Clip Wave inside Drop
    canvas.save();
    canvas.clipPath(_dropPath);

    final fillPaint = Paint()
      ..color = waveColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final wavePath = Path();
    final waveY =
        isDeterminate ? 21.0 - (progress * 18.0) : 21.0 - (progress * 14.0);
    final amplitude = isDeterminate
        ? (progress <= 0.01 || progress >= 0.99 ? 0.0 : 0.9)
        : 1.5;
    wavePath.moveTo(0.0, waveY);

    for (double x = 0; x <= 24.0; x += 1.0) {
      final y = waveY +
          math.sin((x / 24.0 * 2 * math.pi) + (progress * 2 * math.pi)) *
              amplitude;
      wavePath.lineTo(x, y);
    }
    wavePath.lineTo(24.0, 24.0);
    wavePath.lineTo(0.0, 24.0);
    wavePath.close();

    canvas.drawPath(wavePath, fillPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WaterWaveFillPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.waveColor != waveColor ||
      oldDelegate.isDeterminate != isDeterminate;
}
