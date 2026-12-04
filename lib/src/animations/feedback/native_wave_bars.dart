import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de barras de onda de voz/audio oscilantes.
class NativeWaveBars extends StatefulWidget {
  final double height;
  final Color? barColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeWaveBars({
    super.key,
    this.height = 32.0,
    this.barColor,
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeWaveBars> createState() => _NativeWaveBarsState();
}

class _NativeWaveBarsState extends State<NativeWaveBars>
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
  void didUpdateWidget(covariant NativeWaveBars oldWidget) {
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
        widget.barColor == null ? NativeUiTheme.resolve(context) : null;
    final activeColor = widget.barColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF0288D1));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.height * 2.0, widget.height),
          willChange: true,
          painter: _WaveBarsPainter(
            animation: _controller,
            color: activeColor,
          ),
        ),
      ),
    );
  }
}

class _WaveBarsPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _WaveBarsPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final barPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    const numBars = 5;
    final barWidth = size.width / (numBars * 2 - 1);

    for (int i = 0; i < numBars; i++) {
      final phase = i * 0.4;
      final hFactor =
          0.3 + 0.7 * math.sin((progress * 2 * math.pi) + phase).abs();
      final barHeight = size.height * hFactor;
      final x = i * barWidth * 2;
      final y = (size.height - barHeight) / 2;

      final barRRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, barWidth, barHeight),
        Radius.circular(barWidth / 2),
      );
      canvas.drawRRect(barRRect, barPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveBarsPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
