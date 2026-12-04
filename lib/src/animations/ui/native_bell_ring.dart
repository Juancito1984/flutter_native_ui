import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de campana de notificaciones con balanceo físico e insignia pulsante (60–120 FPS).
class NativeBellRing extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? badgeColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeBellRing({
    super.key,
    this.size = 48.0,
    this.color,
    this.badgeColor,
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeBellRing> createState() => _NativeBellRingState();
}

class _NativeBellRingState extends State<NativeBellRing>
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
  void didUpdateWidget(covariant NativeBellRing oldWidget) {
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
    final palette = (widget.color == null || widget.badgeColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final bellColor = widget.color ??
        (palette!.isDark ? palette.onSurface : palette.primary);
    final dotColor = widget.badgeColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _BellRingPainter(
            animation: _controller,
            bellColor: bellColor,
            badgeColor: dotColor,
          ),
        ),
      ),
    );
  }
}

class _BellRingPainter extends CustomPainter {
  final Animation<double> animation;
  final Color bellColor;
  final Color badgeColor;

  _BellRingPainter({
    required this.animation,
    required this.bellColor,
    required this.badgeColor,
  }) : super(repaint: animation);

  static final Path _bellBody = Path()
    ..moveTo(17.8, 10.6)
    ..cubicTo(17.8, 7.2, 15.3, 4.9, 12.0, 4.9)
    ..cubicTo(8.7, 4.9, 6.2, 7.2, 6.2, 10.6)
    ..lineTo(6.2, 14.8)
    ..lineTo(4.2, 17.2)
    ..lineTo(19.8, 17.2)
    ..lineTo(17.8, 14.8)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Oscilación amortiguada física en la primera mitad del ciclo
    final damp = t < 0.7 ? math.sin(t / 0.7 * 4 * math.pi) * (1.0 - t / 0.7) : 0.0;
    final angle = damp * 0.24;

    canvas.save();
    canvas.translate(12.0, 4.0);
    canvas.rotate(angle);
    canvas.translate(-12.0, -4.0);

    final strokePaint = Paint()
      ..color = bellColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(
      _bellBody,
      Paint()
        ..color = bellColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(_bellBody, strokePaint);
    canvas.drawLine(
      const Offset(12.0, 3.0),
      const Offset(12.0, 4.9),
      strokePaint,
    );

    // Badajo con ligero desfase
    final clapperOffset = -angle * 4.5;
    canvas.drawArc(
      Rect.fromLTWH(9.8 + clapperOffset, 17.3, 4.4, 2.8),
      0.0,
      math.pi,
      false,
      strokePaint,
    );

    // Punto de notificación pulsante
    final pulse = 0.5 + 0.5 * math.sin(t * 2 * math.pi);
    canvas.drawCircle(
      const Offset(17.6, 6.0),
      2.3 + pulse * 1.1,
      Paint()
        ..color = badgeColor.withValues(alpha: 0.28 * (1.0 - pulse * 0.4))
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      const Offset(17.6, 6.0),
      2.1,
      Paint()
        ..color = badgeColor
        ..isAntiAlias = true,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BellRingPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.bellColor != bellColor ||
      oldDelegate.badgeColor != badgeColor;
}
