import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de escaneo biométrico Face ID con láser vertical (60–120 FPS).
class NativeFaceIdScan extends StatefulWidget {
  final double size;
  final Color frameColor;
  final Color laserColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeFaceIdScan({
    super.key,
    this.size = 56.0,
    this.frameColor = const Color(0xFF0288D1),
    this.laserColor = const Color(0xFF00E676),
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeFaceIdScan> createState() => _NativeFaceIdScanState();
}

class _NativeFaceIdScanState extends State<NativeFaceIdScan>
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
  void didUpdateWidget(covariant NativeFaceIdScan oldWidget) {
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
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _FaceIdScanPainter(
            animation: _controller,
            frameColor: widget.frameColor,
            laserColor: widget.laserColor,
          ),
        ),
      ),
    );
  }
}

class _FaceIdScanPainter extends CustomPainter {
  final Animation<double> animation;
  final Color frameColor;
  final Color laserColor;

  _FaceIdScanPainter({
    required this.animation,
    required this.frameColor,
    required this.laserColor,
  }) : super(repaint: animation);

  static final Path _corners = Path()
    ..moveTo(4.0, 8.2)
    ..lineTo(4.0, 5.2)
    ..cubicTo(4.0, 4.5, 4.5, 4.0, 5.2, 4.0)
    ..lineTo(8.2, 4.0)
    ..moveTo(15.8, 4.0)
    ..lineTo(18.8, 4.0)
    ..cubicTo(19.5, 4.0, 20.0, 4.5, 20.0, 5.2)
    ..lineTo(20.0, 8.2)
    ..moveTo(4.0, 15.8)
    ..lineTo(4.0, 18.8)
    ..cubicTo(4.0, 19.5, 4.5, 20.0, 5.2, 20.0)
    ..lineTo(8.2, 20.0)
    ..moveTo(15.8, 20.0)
    ..lineTo(18.8, 20.0)
    ..cubicTo(19.5, 20.0, 20.0, 19.5, 20.0, 18.8)
    ..lineTo(20.0, 15.8);

  static final Path _faceFeatures = Path()
    ..moveTo(9.0, 9.0)
    ..lineTo(9.0, 10.6)
    ..moveTo(15.0, 9.0)
    ..lineTo(15.0, 10.6)
    ..moveTo(12.0, 9.5)
    ..lineTo(12.0, 13.0)
    ..lineTo(10.8, 13.0)
    ..moveTo(9.0, 15.4)
    ..cubicTo(10.4, 16.9, 13.6, 16.9, 15.0, 15.4);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = frameColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(_corners, mainStroke);
    canvas.drawPath(_faceFeatures, mainStroke..strokeWidth = 1.5);

    final scanY = 5.5 + t * 13.0;
    final beamAlpha = 0.45 + 0.55 * math.sin(t * math.pi);

    canvas.drawLine(
      Offset(5.2, scanY),
      Offset(18.8, scanY),
      Paint()
        ..color = laserColor.withValues(alpha: beamAlpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.drawLine(
      Offset(5.2, scanY),
      Offset(18.8, scanY),
      Paint()
        ..color = laserColor.withValues(alpha: beamAlpha * 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.2
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _FaceIdScanPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.frameColor != frameColor ||
      oldDelegate.laserColor != laserColor;
}
