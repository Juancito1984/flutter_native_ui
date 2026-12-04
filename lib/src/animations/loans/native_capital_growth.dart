import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de crecimiento de capital e intereses acumulados (60-120 FPS).
class NativeCapitalGrowth extends StatefulWidget {
  final double size;
  final Color? barColor;
  final Color? growthColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCapitalGrowth({
    super.key,
    this.size = 56.0,
    this.barColor,
    this.growthColor,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCapitalGrowth> createState() => _NativeCapitalGrowthState();
}

class _NativeCapitalGrowthState extends State<NativeCapitalGrowth>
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
      reducedMotionValue: 0.72,
    );
  }

  @override
  void didUpdateWidget(covariant NativeCapitalGrowth oldWidget) {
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
        reducedMotionValue: 0.72,
      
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
    final palette = (widget.barColor == null || widget.growthColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final barColor = widget.barColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF1E88E5));
    final growthColor = widget.growthColor ??
        (palette!.isDark ? const Color(0xFF00E676) : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _CapitalGrowthPainter(
            animation: _controller,
            barColor: barColor,
            growthColor: growthColor,
          ),
        ),
      ),
    );
  }
}

class _CapitalGrowthPainter extends CustomPainter {
  final Animation<double> animation;
  final Color barColor;
  final Color growthColor;

  _CapitalGrowthPainter({
    required this.animation,
    required this.barColor,
    required this.growthColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    final fade =
        progress > 0.88 ? ((1.0 - progress) / 0.12).clamp(0.0, 1.0) : 1.0;

    // Línea base de referencia
    canvas.drawLine(
      const Offset(8.0, 47.0),
      const Offset(48.0, 47.0),
      Paint()
        ..color = barColor.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    // 3 barras de capital creciendo de forma escalonada
    const barSpecs = [
      (x: 11.0, maxH: 13.0, delay: 0.0),
      (x: 24.0, maxH: 21.0, delay: 0.14),
      (x: 37.0, maxH: 29.0, delay: 0.28),
    ];

    for (int i = 0; i < barSpecs.length; i++) {
      final spec = barSpecs[i];
      final barT = Curves.easeOutBack.transform(
        ((progress - spec.delay) / 0.42).clamp(0.0, 1.0),
      );
      final h = (spec.maxH * barT).clamp(2.0, 32.0);
      final isTopBar = i == barSpecs.length - 1;
      final fillColor =
          (isTopBar ? growthColor : barColor).withValues(alpha: fade * 0.88);

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(spec.x, 47.0 - h, 8.5, h),
          topLeft: const Radius.circular(2.5),
          topRight: const Radius.circular(2.5),
        ),
        Paint()
          ..color = fillColor
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
    }

    // Flecha ascendente de tendencia sobre las columnas
    final arrowT = Curves.easeOutCubic.transform(
      ((progress - 0.32) / 0.42).clamp(0.0, 1.0),
    );
    if (arrowT > 0.02) {
      final start = const Offset(11.0, 27.0);
      final end = Offset(
        11.0 + (44.0 - 11.0) * arrowT,
        27.0 + (10.0 - 27.0) * arrowT,
      );

      final arrowPaint = Paint()
        ..color = growthColor.withValues(alpha: fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true;

      canvas.drawLine(start, end, arrowPaint);

      if (arrowT > 0.72) {
        final headAlpha = (((arrowT - 0.72) / 0.28).clamp(0.0, 1.0)) * fade;
        final headPaint = Paint()
          ..color = growthColor.withValues(alpha: headAlpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..isAntiAlias = true;

        final headPath = Path()
          ..moveTo(end.dx - 7.0, end.dy - 0.8)
          ..lineTo(end.dx, end.dy)
          ..lineTo(end.dx - 2.4, end.dy + 6.8);
        canvas.drawPath(headPath, headPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CapitalGrowthPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.barColor != barColor ||
      oldDelegate.growthColor != growthColor;
}
