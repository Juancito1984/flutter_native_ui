import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de estado sin conexión a internet con pulso sutil (60–120 FPS).
class NativeNoInternetPulse extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? alertColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeNoInternetPulse({
    super.key,
    this.size = 56.0,
    this.color,
    this.alertColor,
    this.duration = const Duration(milliseconds: 1600),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeNoInternetPulse> createState() => _NativeNoInternetPulseState();
}

class _NativeNoInternetPulseState extends State<NativeNoInternetPulse>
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
  void didUpdateWidget(covariant NativeNoInternetPulse oldWidget) {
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
    final palette = (widget.color == null || widget.alertColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final wifiColor = widget.color ??
        (palette!.isDark ? palette.onSurface : palette.primary);
    final offlineColor = widget.alertColor ?? const Color(0xFFE53935);

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _NoInternetPulsePainter(
            animation: _controller,
            wifiColor: wifiColor,
            alertColor: offlineColor,
          ),
        ),
      ),
    );
  }
}

class _NoInternetPulsePainter extends CustomPainter {
  final Animation<double> animation;
  final Color wifiColor;
  final Color alertColor;

  _NoInternetPulsePainter({
    required this.animation,
    required this.wifiColor,
    required this.alertColor,
  }) : super(repaint: animation);

  static final Path _outerArc = Path()
    ..moveTo(3.0, 9.5)
    ..cubicTo(8.0, 5.0, 16.0, 5.0, 21.0, 9.5);
  static final Path _midArc = Path()
    ..moveTo(6.0, 12.8)
    ..cubicTo(9.4, 9.8, 14.6, 9.8, 18.0, 12.8);
  static final Path _innerArc = Path()
    ..moveTo(9.1, 16.0)
    ..cubicTo(10.8, 14.5, 13.2, 14.5, 14.9, 16.0);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    double waveAlpha(int idx) {
      final p = math.sin((t * 2 * math.pi) - idx * 0.8) * 0.5 + 0.5;
      return 0.25 + 0.55 * p;
    }

    for (final entry in [
      (_outerArc, 0),
      (_midArc, 1),
      (_innerArc, 2),
    ]) {
      canvas.drawPath(
        entry.$1,
        Paint()
          ..color = wifiColor.withValues(alpha: waveAlpha(entry.$2))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.75
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true,
      );
    }

    // Punto pulsante de desconexión
    final pulse = 0.5 + 0.5 * math.sin(t * 2 * math.pi);
    canvas.drawCircle(
      const Offset(12.0, 19.0),
      1.6 + pulse * 1.1,
      Paint()
        ..color = alertColor.withValues(alpha: 0.3 * (1.0 - pulse * 0.5))
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      const Offset(12.0, 19.0),
      1.45,
      Paint()
        ..color = alertColor
        ..isAntiAlias = true,
    );

    // Barra diagonal de offline
    canvas.drawLine(
      const Offset(4.2, 4.2),
      const Offset(19.8, 19.8),
      Paint()
        ..color = alertColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _NoInternetPulsePainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.wifiColor != wifiColor ||
      oldDelegate.alertColor != alertColor;
}
