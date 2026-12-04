import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de transición entre Sol y Luna para cambio de tema claro/oscuro (60–120 FPS).
class NativeThemeSunMoon extends StatefulWidget {
  final double size;
  final Color? sunColor;
  final Color? moonColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeThemeSunMoon({
    super.key,
    this.size = 48.0,
    this.sunColor,
    this.moonColor,
    this.duration = const Duration(milliseconds: 2200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeThemeSunMoon> createState() => _NativeThemeSunMoonState();
}

class _NativeThemeSunMoonState extends State<NativeThemeSunMoon>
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

  NativeAnimationMode get _effectiveMode => widget.repeat
      ? NativeAnimationMode.repeatReverse
      : NativeAnimationMode.forward;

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
  void didUpdateWidget(covariant NativeThemeSunMoon oldWidget) {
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
    final palette = (widget.sunColor == null || widget.moonColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final activeSun = widget.sunColor ?? const Color(0xFFFFB300);
    final activeMoon = widget.moonColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF5E35B1));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _ThemeSunMoonPainter(
            animation: _controller,
            sunColor: activeSun,
            moonColor: activeMoon,
          ),
        ),
      ),
    );
  }
}

class _ThemeSunMoonPainter extends CustomPainter {
  final Animation<double> animation;
  final Color sunColor;
  final Color moonColor;

  _ThemeSunMoonPainter({
    required this.animation,
    required this.sunColor,
    required this.moonColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = Curves.easeInOutCubic.transform(animation.value);
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final activeColor = Color.lerp(sunColor, moonColor, t)!;
    const center = Offset(12.0, 12.0);
    final mainRadius = 5.0 + t * 2.2;

    // Rayos solares que se retraen conforme entra la luna
    final rayProgress = (1.0 - t * 1.4).clamp(0.0, 1.0);
    if (rayProgress > 0.01) {
      final rayPaint = Paint()
        ..color = sunColor.withValues(alpha: rayProgress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      for (int i = 0; i < 8; i++) {
        final angle = (i * math.pi / 4) + t * 0.9;
        final inner = 7.4;
        final outer = 7.4 + 2.7 * rayProgress;
        canvas.drawLine(
          Offset(12.0 + math.cos(angle) * inner, 12.0 + math.sin(angle) * inner),
          Offset(12.0 + math.cos(angle) * outer, 12.0 + math.sin(angle) * outer),
          rayPaint,
        );
      }
    }

    // Disco solar -> Luna creciente mediante saveLayer + BlendMode.dstOut
    canvas.saveLayer(const Rect.fromLTWH(0, 0, 24, 24), Paint());
    canvas.drawCircle(
      center,
      mainRadius,
      Paint()
        ..color = activeColor
        ..isAntiAlias = true,
    );

    if (t > 0.05) {
      final cutOffset = Offset(
        18.8 - t * 3.8,
        5.8 + t * 3.2,
      );
      canvas.drawCircle(
        cutOffset,
        5.8 * t,
        Paint()
          ..blendMode = BlendMode.dstOut
          ..isAntiAlias = true,
      );
    }
    canvas.restore();

    // Estrellas sutiles al mostrarse la luna
    if (t > 0.55) {
      final starAlpha = ((t - 0.55) / 0.45).clamp(0.0, 1.0);
      final starPaint = Paint()
        ..color = moonColor.withValues(alpha: starAlpha)
        ..isAntiAlias = true;
      canvas.drawCircle(const Offset(18.5, 6.2), 1.1 * starAlpha, starPaint);
      canvas.drawCircle(const Offset(19.6, 10.2), 0.75 * starAlpha, starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ThemeSunMoonPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.sunColor != sunColor ||
      oldDelegate.moonColor != moonColor;
}
