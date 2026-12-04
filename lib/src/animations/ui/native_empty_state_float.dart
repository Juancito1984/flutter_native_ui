import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de estado vacío flotante para listas, búsquedas y carritos (60-120 FPS).
class NativeEmptyStateFloat extends StatefulWidget {
  final double size;
  final Color? boxColor;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeEmptyStateFloat({
    super.key,
    this.size = 64.0,
    this.boxColor,
    this.accentColor,
    this.duration = const Duration(milliseconds: 2200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeEmptyStateFloat> createState() => _NativeEmptyStateFloatState();
}

class _NativeEmptyStateFloatState extends State<NativeEmptyStateFloat>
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
      widget.repeat ? NativeAnimationMode.repeatReverse : NativeAnimationMode.forward;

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
  void didUpdateWidget(covariant NativeEmptyStateFloat oldWidget) {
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
    final palette = (widget.boxColor == null || widget.accentColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final boxColor = widget.boxColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF455A64));
    final accentColor = widget.accentColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _EmptyStateFloatPainter(
            animation: _controller,
            boxColor: boxColor,
            accentColor: accentColor,
          ),
        ),
      ),
    );
  }
}

class _EmptyStateFloatPainter extends CustomPainter {
  static final RRect _boxBodyRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(14.0, 24.0, 36.0, 22.0),
    const Radius.circular(4.5),
  );

  static final Path _leftFlapPath = Path()
    ..moveTo(14.0, 25.0)
    ..lineTo(8.5, 17.5)
    ..lineTo(25.0, 17.5)
    ..lineTo(29.0, 24.0);

  static final Path _rightFlapPath = Path()
    ..moveTo(50.0, 25.0)
    ..lineTo(55.5, 17.5)
    ..lineTo(39.0, 17.5)
    ..lineTo(35.0, 24.0);

  final Animation<double> animation;
  final Color boxColor;
  final Color accentColor;

  _EmptyStateFloatPainter({
    required this.animation,
    required this.boxColor,
    required this.accentColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = Curves.easeInOut.transform(animation.value);
    final scale = size.width / 64.0;
    canvas.scale(scale, scale);

    // Sombra suave en la base que se contrae al elevarse la caja
    final shadowWidth = 28.0 - progress * 6.0;
    final shadowAlpha = 0.16 - progress * 0.06;
    canvas.drawOval(
      Rect.fromLTWH(32.0 - shadowWidth / 2, 54.0, shadowWidth, 4.4),
      Paint()
        ..color = boxColor.withValues(alpha: shadowAlpha)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Caja abierta flotando suavemente
    final floatY = -progress * 6.0;
    canvas.save();
    canvas.translate(0.0, floatY);

    final boxFill = Paint()
      ..color = boxColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final boxStroke = Paint()
      ..color = boxColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_boxBodyRRect, boxFill);
    canvas.drawRRect(_boxBodyRRect, boxStroke);
    canvas.drawPath(_leftFlapPath, boxStroke);
    canvas.drawPath(_rightFlapPath, boxStroke);

    // Ranura frontal de la caja
    canvas.drawLine(
      const Offset(26.5, 34.5),
      const Offset(37.5, 34.5),
      boxStroke..strokeWidth = 2.0,
    );
    canvas.restore();

    // Chispas sutiles flotando sobre la caja vacía
    final sparkleAlpha = 0.35 + 0.55 * math.sin(progress * math.pi);
    final sparklePaint = Paint()
      ..color = accentColor.withValues(alpha: sparkleAlpha)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(
      Offset(25.0, 12.0 - progress * 3.0),
      2.0,
      sparklePaint,
    );
    canvas.drawCircle(
      Offset(38.0, 9.0 - (1.0 - progress) * 2.5),
      1.6,
      sparklePaint,
    );
    canvas.drawCircle(
      Offset(32.0, 14.5 - progress * 2.0),
      1.3,
      sparklePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _EmptyStateFloatPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.boxColor != boxColor ||
      oldDelegate.accentColor != accentColor;
}
