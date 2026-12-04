import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de escudo de verificación KYC / seguridad con trazado y brillo (60–120 FPS).
class NativeShieldVerify extends StatefulWidget {
  final double size;
  final Color shieldColor;
  final Color checkColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeShieldVerify({
    super.key,
    this.size = 56.0,
    this.shieldColor = const Color(0xFF1E88E5),
    this.checkColor = const Color(0xFF00C853),
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeShieldVerify> createState() => _NativeShieldVerifyState();
}

class _NativeShieldVerifyState extends State<NativeShieldVerify>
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
  void didUpdateWidget(covariant NativeShieldVerify oldWidget) {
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
          painter: _ShieldVerifyPainter(
            animation: _controller,
            shieldColor: widget.shieldColor,
            checkColor: widget.checkColor,
          ),
        ),
      ),
    );
  }
}

class _ShieldVerifyPainter extends CustomPainter {
  final Animation<double> animation;
  final Color shieldColor;
  final Color checkColor;

  _ShieldVerifyPainter({
    required this.animation,
    required this.shieldColor,
    required this.checkColor,
  }) : super(repaint: animation);

  static final Path _shieldPath = Path()
    ..moveTo(12.0, 2.8)
    ..lineTo(19.5, 5.8)
    ..lineTo(19.5, 11.4)
    ..cubicTo(19.5, 16.2, 16.3, 19.6, 12.0, 21.3)
    ..cubicTo(7.7, 19.6, 4.5, 16.2, 4.5, 11.4)
    ..lineTo(4.5, 5.8)
    ..close();

  static final Path _checkPath = Path()
    ..moveTo(8.4, 12.0)
    ..lineTo(10.9, 14.5)
    ..lineTo(15.8, 9.5);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final outlineT = Curves.easeOut.transform((t / 0.55).clamp(0.0, 1.0));
    final shieldMetrics = _shieldPath.computeMetrics().first;
    final partialShield = shieldMetrics.extractPath(
      0.0,
      shieldMetrics.length * outlineT,
    );

    if (t > 0.35) {
      final fillAlpha = ((t - 0.35) / 0.4).clamp(0.0, 1.0) * 0.16;
      canvas.drawPath(
        _shieldPath,
        Paint()
          ..color = shieldColor.withValues(alpha: fillAlpha)
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
    }

    canvas.drawPath(
      partialShield,
      Paint()
        ..color = shieldColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    if (t > 0.45) {
      final checkT = Curves.easeOutCubic.transform(
        ((t - 0.45) / 0.45).clamp(0.0, 1.0),
      );
      final checkMetrics = _checkPath.computeMetrics().first;
      canvas.drawPath(
        checkMetrics.extractPath(0.0, checkMetrics.length * checkT),
        Paint()
          ..color = checkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.1
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..isAntiAlias = true,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ShieldVerifyPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.shieldColor != shieldColor ||
      oldDelegate.checkColor != checkColor;
}
