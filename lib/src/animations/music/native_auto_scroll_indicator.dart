import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de indicador de auto-scroll para letras y acordes en vivo (60-120 FPS).
class NativeAutoScrollIndicator extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeAutoScrollIndicator({
    super.key,
    this.size = 48.0,
    this.color,
    this.accentColor,
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeAutoScrollIndicator> createState() =>
      _NativeAutoScrollIndicatorState();
}

class _NativeAutoScrollIndicatorState extends State<NativeAutoScrollIndicator>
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
  void didUpdateWidget(covariant NativeAutoScrollIndicator oldWidget) {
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

    final primary = widget.color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accent = widget.accentColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _AutoScrollIndicatorPainter(
            animation: _controller,
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _AutoScrollIndicatorPainter extends CustomPainter {
  static final RRect _capsuleRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(11.0, 4.0, 26.0, 40.0),
    const Radius.circular(13.0),
  );

  final Animation<double> animation;
  final Color primaryColor;
  final Color accentColor;

  _AutoScrollIndicatorPainter({
    required this.animation,
    required this.primaryColor,
    required this.accentColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 48.0;
    canvas.scale(scale, scale);

    // Cápsula estilizada de desplazamiento continuo
    canvas.drawRRect(
      _capsuleRRect,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.08)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      _capsuleRRect,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..isAntiAlias = true,
    );

    // 3 chevrones descendentes en cascada rítmica
    for (int i = 0; i < 3; i++) {
      final phase = (progress - i * 0.22) % 1.0;
      final normalized = phase < 0 ? phase + 1.0 : phase;
      final alpha = math.sin(normalized * math.pi).clamp(0.15, 1.0);
      final baseY = 14.0 + i * 8.5 + (normalized - 0.5) * 3.0;

      final chevronPath = Path()
        ..moveTo(18.0, baseY - 2.4)
        ..lineTo(24.0, baseY + 3.0)
        ..lineTo(30.0, baseY - 2.4);

      canvas.drawPath(
        chevronPath,
        Paint()
          ..color = accentColor.withValues(alpha: alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..isAntiAlias = true,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AutoScrollIndicatorPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
