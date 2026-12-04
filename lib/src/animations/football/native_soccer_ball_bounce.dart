import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Balón de Fútbol Rebotando con Física de Sombra.
class NativeSoccerBallBounce extends StatefulWidget {
  final double size;
  final Color? ballColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeSoccerBallBounce({
    super.key,
    this.size = 48.0,
    this.ballColor,
    this.duration = const Duration(milliseconds: 1000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeSoccerBallBounce> createState() => _NativeSoccerBallBounceState();
}

class _NativeSoccerBallBounceState extends State<NativeSoccerBallBounce>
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
      reducedMotionValue: 1.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeSoccerBallBounce oldWidget) {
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
        reducedMotionValue: 1.0,
      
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
    final palette =
        widget.ballColor == null ? NativeUiTheme.resolve(context) : null;
    final color = widget.ballColor ??
        (palette!.isDark ? palette.onSurface : palette.primary);

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _SoccerBallBouncePainter(
            animation: _controller,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _SoccerBallBouncePainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _SoccerBallBouncePainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final bounceY = (1.0 - math.sin(t * math.pi / 2)) * (size.width * 0.4);
    final radius = size.width * 0.3;
    final centerX = size.width / 2;
    final groundY = size.height - radius - 2;

    // Shadow on Ground
    final shadowScale = 0.5 + (1.0 - t) * 0.5;
    final shadowPaint = Paint()
      ..color = const Color(0xFF000000).withValues(alpha: 0.2 * shadowScale)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(centerX, size.height - 4),
        width: radius * 2 * shadowScale,
        height: 4,
      ),
      shadowPaint,
    );

    // Ball
    final ballCenterY = groundY - bounceY;
    final ballStroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..isAntiAlias = true;

    canvas.drawCircle(Offset(centerX, ballCenterY), radius, ballStroke);

    // Inner Pentagon
    final penta = Path()
      ..moveTo(centerX, ballCenterY - radius * 0.4)
      ..lineTo(centerX + radius * 0.3, ballCenterY - radius * 0.1)
      ..lineTo(centerX + radius * 0.2, ballCenterY + radius * 0.3)
      ..lineTo(centerX - radius * 0.2, ballCenterY + radius * 0.3)
      ..lineTo(centerX - radius * 0.3, ballCenterY - radius * 0.1)
      ..close();
    canvas.drawPath(
      penta,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _SoccerBallBouncePainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
