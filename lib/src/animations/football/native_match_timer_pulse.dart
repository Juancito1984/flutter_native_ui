import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de cronómetro de partido en vivo con aguja y arco de tiempo (60-120 FPS).
class NativeMatchTimerPulse extends StatefulWidget {
  final double size;
  final Color? clockColor;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeMatchTimerPulse({
    super.key,
    this.size = 56.0,
    this.clockColor,
    this.accentColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeMatchTimerPulse> createState() => _NativeMatchTimerPulseState();
}

class _NativeMatchTimerPulseState extends State<NativeMatchTimerPulse>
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
  void didUpdateWidget(covariant NativeMatchTimerPulse oldWidget) {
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
    final palette = (widget.clockColor == null || widget.accentColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final clockColor = widget.clockColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accentColor = widget.accentColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _MatchTimerPulsePainter(
            animation: _controller,
            clockColor: clockColor,
            accentColor: accentColor,
          ),
        ),
      ),
    );
  }
}

class _MatchTimerPulsePainter extends CustomPainter {
  static const Offset _center = Offset(28.0, 31.0);
  static const double _radius = 18.0;
  static const Rect _arcRect = Rect.fromLTWH(14.5, 17.5, 27.0, 27.0);

  final Animation<double> animation;
  final Color clockColor;
  final Color accentColor;

  _MatchTimerPulsePainter({
    required this.animation,
    required this.clockColor,
    required this.accentColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    final pulse = 0.5 + 0.5 * math.sin(progress * math.pi * 4);

    // Halo exterior sutil del cronómetro activo
    canvas.drawCircle(
      _center,
      _radius + 2.0 + pulse * 2.5,
      Paint()
        ..color = accentColor.withValues(alpha: (1.0 - pulse) * 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..isAntiAlias = true,
    );

    final bodyStroke = Paint()
      ..color = clockColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Botón superior con leve movimiento de pulsación y pulsador diagonal
    final buttonOffset = pulse * 1.0;
    canvas.drawLine(
      Offset(23.0, 7.5 + buttonOffset),
      Offset(33.0, 7.5 + buttonOffset),
      bodyStroke,
    );
    canvas.drawLine(
      Offset(28.0, 7.5 + buttonOffset),
      const Offset(28.0, 13.0),
      bodyStroke,
    );
    canvas.drawLine(
      const Offset(41.0, 17.5),
      const Offset(44.5, 14.0),
      bodyStroke,
    );

    // Caja del cronómetro
    canvas.drawCircle(
      _center,
      _radius,
      Paint()
        ..color = clockColor.withValues(alpha: 0.08)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawCircle(_center, _radius, bodyStroke);

    // Arco de progreso en vivo
    final sweep = progress * math.pi * 2;
    canvas.drawArc(
      _arcRect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    // Aguja giratoria
    final handAngle = -math.pi / 2 + sweep;
    final handEnd = Offset(
      _center.dx + math.cos(handAngle) * 11.5,
      _center.dy + math.sin(handAngle) * 11.5,
    );
    canvas.drawLine(
      _center,
      handEnd,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      _center,
      2.4,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _MatchTimerPulsePainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.clockColor != clockColor ||
      oldDelegate.accentColor != accentColor;
}
