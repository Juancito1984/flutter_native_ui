import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de alerta de cuota vencida o mora con pulso y vibración (60-120 FPS).
class NativeOverdueAlertPulse extends StatefulWidget {
  final double size;
  final Color? clockColor;
  final Color? alertColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeOverdueAlertPulse({
    super.key,
    this.size = 56.0,
    this.clockColor,
    this.alertColor,
    this.duration = const Duration(milliseconds: 1600),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeOverdueAlertPulse> createState() =>
      _NativeOverdueAlertPulseState();
}

class _NativeOverdueAlertPulseState extends State<NativeOverdueAlertPulse>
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
      reducedMotionValue: 0.35,
    );
  }

  @override
  void didUpdateWidget(covariant NativeOverdueAlertPulse oldWidget) {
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
        reducedMotionValue: 0.35,
      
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
    final palette = (widget.clockColor == null || widget.alertColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final clockColor = widget.clockColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final alertColor = widget.alertColor ??
        (palette!.isDark ? palette.error : const Color(0xFFD32F2F));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _OverdueAlertPulsePainter(
            animation: _controller,
            clockColor: clockColor,
            alertColor: alertColor,
          ),
        ),
      ),
    );
  }
}

class _OverdueAlertPulsePainter extends CustomPainter {
  static const Offset _clockCenter = Offset(26.0, 26.0);
  static const Offset _badgeCenter = Offset(40.5, 40.5);

  final Animation<double> animation;
  final Color clockColor;
  final Color alertColor;

  _OverdueAlertPulsePainter({
    required this.animation,
    required this.clockColor,
    required this.alertColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Vibración breve de alerta al inicio del ciclo (0.0 -> 0.35)
    final shakeAngle = progress < 0.35
        ? math.sin(progress * math.pi * 12) * 0.09 * (1.0 - progress / 0.35)
        : 0.0;

    canvas.save();
    canvas.translate(_clockCenter.dx, _clockCenter.dy);
    canvas.rotate(shakeAngle);
    canvas.translate(-_clockCenter.dx, -_clockCenter.dy);

    final clockStroke = Paint()
      ..color = clockColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawCircle(
      _clockCenter,
      18.0,
      Paint()
        ..color = clockColor.withValues(alpha: 0.08)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawArc(
      const Rect.fromLTWH(8.0, 8.0, 36.0, 36.0),
      math.pi * 0.44,
      math.pi * 1.66,
      false,
      clockStroke,
    );

    // Manecillas del reloj
    canvas.drawLine(
      const Offset(26.0, 16.5),
      _clockCenter,
      clockStroke,
    );
    canvas.drawLine(
      _clockCenter,
      const Offset(33.5, 30.0),
      clockStroke,
    );
    canvas.restore();

    // Onda expansiva roja de mora sobre la insignia
    final pulse = Curves.easeOut.transform(progress);
    canvas.drawCircle(
      _badgeCenter,
      8.5 + pulse * 7.5,
      Paint()
        ..color = alertColor.withValues(alpha: (1.0 - pulse) * 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..isAntiAlias = true,
    );

    // Insignia circular con signo de exclamación (!)
    canvas.drawCircle(
      _badgeCenter,
      9.2,
      Paint()
        ..color = alertColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    final exclamPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawLine(
      const Offset(40.5, 35.8),
      const Offset(40.5, 41.2),
      exclamPaint,
    );
    canvas.drawCircle(
      const Offset(40.5, 44.8),
      1.3,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _OverdueAlertPulsePainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.clockColor != clockColor ||
      oldDelegate.alertColor != alertColor;
}
