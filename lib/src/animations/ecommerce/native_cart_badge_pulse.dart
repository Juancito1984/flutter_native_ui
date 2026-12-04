import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de carrito de compras con indicador de badge pulsante.
class NativeCartBadgePulse extends StatefulWidget {
  final double size;
  final String count;
  final Color cartColor;
  final Color badgeColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCartBadgePulse({
    super.key,
    this.size = 48.0,
    this.count = '3',
    this.cartColor = const Color(0xFF1E88E5),
    this.badgeColor = const Color(0xFFE53935),
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCartBadgePulse> createState() => _NativeCartBadgePulseState();
}

class _NativeCartBadgePulseState extends State<NativeCartBadgePulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener(_handleStatusChange);
    _scaleAnimation =
        Tween<double>(begin: 0.95, end: 1.10).animate(_controller);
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
      reducedMotionValue: 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeCartBadgePulse oldWidget) {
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
        reducedMotionValue: 0.0,
      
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
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(widget.size, widget.size),
              painter: _CartPainter(cartColor: widget.cartColor),
            ),
            Positioned(
              top: -2,
              right: -2,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: widget.badgeColor,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    widget.count,
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartPainter extends CustomPainter {
  static final Path _cartPath = Path()
    ..moveTo(2, 3)
    ..lineTo(5, 3)
    ..lineTo(8, 14)
    ..lineTo(19, 14)
    ..lineTo(21, 6)
    ..lineTo(6, 6);

  final Color cartColor;

  const _CartPainter({required this.cartColor});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final cartPaint = Paint()
      ..color = cartColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final wheelPaint = Paint()
      ..color = cartColor
      ..style = PaintingStyle.fill;

    canvas.drawPath(_cartPath, cartPaint);

    canvas.drawCircle(const Offset(9, 19), 2.0, wheelPaint);
    canvas.drawCircle(const Offset(18, 19), 2.0, wheelPaint);
  }

  @override
  bool shouldRepaint(covariant _CartPainter oldDelegate) =>
      oldDelegate.cartColor != cartColor;
}
