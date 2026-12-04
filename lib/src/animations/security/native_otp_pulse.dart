import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de espera para código OTP / autenticación 2FA en 4 casillas (60–120 FPS).
class NativeOtpPulse extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeOtpPulse({
    super.key,
    this.size = 56.0,
    this.color,
    this.accentColor,
    this.duration = const Duration(milliseconds: 1600),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeOtpPulse> createState() => _NativeOtpPulseState();
}

class _NativeOtpPulseState extends State<NativeOtpPulse>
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
  void didUpdateWidget(covariant NativeOtpPulse oldWidget) {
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
    final palette = (widget.color == null || widget.accentColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final boxColor = widget.color ??
        (palette!.isDark ? palette.onSurfaceVariant : palette.primary);
    final activeColor = widget.accentColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00C853));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _OtpPulsePainter(
            animation: _controller,
            boxColor: boxColor,
            activeColor: activeColor,
          ),
        ),
      ),
    );
  }
}

class _OtpPulsePainter extends CustomPainter {
  final Animation<double> animation;
  final Color boxColor;
  final Color activeColor;

  _OtpPulsePainter({
    required this.animation,
    required this.boxColor,
    required this.activeColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final activeStep = t * 4.0;

    for (int i = 0; i < 4; i++) {
      final x = 2.0 + i * 5.2;
      final boxRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, 8.2, 4.4, 7.6),
        const Radius.circular(1.2),
      );

      final isFilled = activeStep > i + 0.65;
      final isFocused = activeStep >= i && activeStep <= i + 1.0;

      canvas.drawRRect(
        boxRect,
        Paint()
          ..color = (isFocused ? activeColor : boxColor).withValues(alpha: isFocused ? 0.16 : 0.08)
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );

      canvas.drawRRect(
        boxRect,
        Paint()
          ..color = isFocused || isFilled ? activeColor : boxColor.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isFocused ? 1.55 : 1.15
          ..isAntiAlias = true,
      );

      if (isFilled) {
        canvas.drawCircle(
          Offset(x + 2.2, 12.0),
          1.05,
          Paint()
            ..color = activeColor
            ..isAntiAlias = true,
        );
      } else if (isFocused) {
        final blink = 0.4 + 0.6 * math.sin(t * 8 * math.pi).abs();
        canvas.drawLine(
          Offset(x + 2.2, 10.2),
          Offset(x + 2.2, 13.8),
          Paint()
            ..color = activeColor.withValues(alpha: blink)
            ..strokeWidth = 1.2
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _OtpPulsePainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.boxColor != boxColor ||
      oldDelegate.activeColor != activeColor;
}
