import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Camión de Envíos Avanzando en Tiempo Real.
class NativeTruckMoving extends StatefulWidget {
  final double size;
  final Color truckColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeTruckMoving({
    super.key,
    this.size = 64.0,
    this.truckColor = const Color(0xFF1565C0),
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeTruckMoving> createState() => _NativeTruckMovingState();
}

class _NativeTruckMovingState extends State<NativeTruckMoving>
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
  void didUpdateWidget(covariant NativeTruckMoving oldWidget) {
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
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size * 1.5, widget.size),
          willChange: true,
          painter: _TruckMovingPainter(
            animation: _controller,
            truckColor: widget.truckColor,
          ),
        ),
      ),
    );
  }
}

class _TruckMovingPainter extends CustomPainter {
  static final RRect _cargoRRect = RRect.fromRectAndRadius(
    const Rect.fromLTRB(2.0, 7.0, 18.0, 17.0),
    const Radius.circular(2.0),
  );
  static final Path _cabinPath = Path()
    ..moveTo(18.0, 10.0)
    ..lineTo(23.0, 11.0)
    ..lineTo(24.0, 17.0)
    ..lineTo(18.0, 17.0)
    ..close();

  final Animation<double> animation;
  final Color truckColor;

  _TruckMovingPainter({
    required this.animation,
    required this.truckColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.height / 24.0;
    canvas.scale(scale, scale);

    final truckPaint = Paint()
      ..color = truckColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final wheelOuterPaint = Paint()
      ..color = const Color(0xDD000000)
      ..isAntiAlias = true;
    final wheelInnerPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..isAntiAlias = true;
    final spokePaint = Paint()
      ..color = const Color(0xDD000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..isAntiAlias = true;

    // Moving bounce offset
    final bounceY = math.sin(progress * 4 * math.pi) * 0.4;

    canvas.save();
    canvas.translate(0, bounceY);

    // Cargo Body
    canvas.drawRRect(_cargoRRect, truckPaint);

    // Cabin
    truckPaint.color = truckColor.withValues(alpha: 0.9);
    canvas.drawPath(_cabinPath, truckPaint);

    // Rotating Wheels
    final wheelAngle = progress * 4 * math.pi;

    void drawWheel(double cx, double cy) {
      canvas.save();
      canvas.translate(cx, cy);
      canvas.drawCircle(Offset.zero, 2.5, wheelOuterPaint);
      canvas.drawCircle(Offset.zero, 1.2, wheelInnerPaint);
      canvas.rotate(wheelAngle);
      canvas.drawLine(const Offset(-2.0, 0), const Offset(2.0, 0), spokePaint);
      canvas.restore();
    }

    drawWheel(7.0, 17.5);
    drawWheel(14.0, 17.5);
    drawWheel(21.0, 17.5);

    canvas.restore();

    // Road Motion Lines
    final lineX = (1.0 - progress) * 30.0;
    canvas.drawLine(
      Offset(lineX - 10, 21.0),
      Offset(lineX, 21.0),
      Paint()
        ..color = const Color(0xFF9E9E9E)
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant _TruckMovingPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.truckColor != truckColor;
}
