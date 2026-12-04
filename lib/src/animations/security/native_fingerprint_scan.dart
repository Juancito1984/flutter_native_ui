import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Escaneo de Huella Dactilar por Láser.
class NativeFingerprintScan extends StatefulWidget {
  final double size;
  final Color fingerprintColor;
  final Color laserColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeFingerprintScan({
    super.key,
    this.size = 56.0,
    this.fingerprintColor = const Color(0xFF0288D1),
    this.laserColor = const Color(0xFF00E676),
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeFingerprintScan> createState() => _NativeFingerprintScanState();
}

class _NativeFingerprintScanState extends State<NativeFingerprintScan>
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
  void didUpdateWidget(covariant NativeFingerprintScan oldWidget) {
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
          painter: _FingerprintScanPainter(
            animation: _controller,
            fingerprintColor: widget.fingerprintColor,
            laserColor: widget.laserColor,
          ),
        ),
      ),
    );
  }
}

class _FingerprintScanPainter extends CustomPainter {
  final Animation<double> animation;
  final Color fingerprintColor;
  final Color laserColor;

  _FingerprintScanPainter({
    required this.animation,
    required this.fingerprintColor,
    required this.laserColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final fpPaint = Paint()
      ..color = fingerprintColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Fingerprint Arcs
    canvas.drawArc(
      const Rect.fromLTRB(4.0, 4.0, 20.0, 20.0),
      -2.8,
      4.2,
      false,
      fpPaint,
    );
    canvas.drawArc(
      const Rect.fromLTRB(7.0, 7.0, 17.0, 17.0),
      -2.8,
      3.8,
      false,
      fpPaint,
    );
    canvas.drawArc(
      const Rect.fromLTRB(10.0, 10.0, 14.0, 14.0),
      -2.8,
      3.2,
      false,
      fpPaint,
    );

    // Animated Laser Line
    final laserPaint = Paint()
      ..color = laserColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..isAntiAlias = true;

    final ly = animation.value * 24.0;
    canvas.drawLine(Offset(2.0, ly), Offset(22.0, ly), laserPaint);
  }

  @override
  bool shouldRepaint(covariant _FingerprintScanPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.fingerprintColor != fingerprintColor ||
      oldDelegate.laserColor != laserColor;
}
