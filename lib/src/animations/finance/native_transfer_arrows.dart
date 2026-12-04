import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de transferencia P2P bidireccional entre cuentas (60–120 FPS).
class NativeTransferArrows extends StatefulWidget {
  final double size;
  final Color sendColor;
  final Color receiveColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeTransferArrows({
    super.key,
    this.size = 56.0,
    this.sendColor = const Color(0xFF1E88E5),
    this.receiveColor = const Color(0xFF00C853),
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeTransferArrows> createState() => _NativeTransferArrowsState();
}

class _NativeTransferArrowsState extends State<NativeTransferArrows>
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
  void didUpdateWidget(covariant NativeTransferArrows oldWidget) {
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
          painter: _TransferArrowsPainter(
            animation: _controller,
            sendColor: widget.sendColor,
            receiveColor: widget.receiveColor,
          ),
        ),
      ),
    );
  }
}

class _TransferArrowsPainter extends CustomPainter {
  final Animation<double> animation;
  final Color sendColor;
  final Color receiveColor;

  _TransferArrowsPainter({
    required this.animation,
    required this.sendColor,
    required this.receiveColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final topSlide = (t < 0.5 ? t * 2.0 : (1.0 - t) * 2.0) * 3.0;

    // Flecha superior derecha (enviar)
    final sendPaint = Paint()
      ..color = sendColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(topSlide - 1.5, 0.0);
    final topArrow = Path()
      ..moveTo(5.0, 8.2)
      ..lineTo(18.0, 8.2)
      ..moveTo(14.6, 5.0)
      ..lineTo(18.0, 8.2)
      ..lineTo(14.6, 11.4);
    canvas.drawPath(topArrow, sendPaint);
    canvas.restore();

    // Flecha inferior izquierda (recibir)
    final receivePaint = Paint()
      ..color = receiveColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(-(topSlide - 1.5), 0.0);
    final bottomArrow = Path()
      ..moveTo(19.0, 15.8)
      ..lineTo(6.0, 15.8)
      ..moveTo(9.4, 12.6)
      ..lineTo(6.0, 15.8)
      ..lineTo(9.4, 19.0);
    canvas.drawPath(bottomArrow, receivePaint);
    canvas.restore();

    // Partículas de paquete moviéndose
    canvas.drawCircle(
      Offset(5.0 + t * 14.0, 8.2),
      1.3,
      Paint()
        ..color = sendColor.withValues(alpha: 0.85)
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      Offset(19.0 - t * 14.0, 15.8),
      1.3,
      Paint()
        ..color = receiveColor.withValues(alpha: 0.85)
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _TransferArrowsPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.sendColor != sendColor ||
      oldDelegate.receiveColor != receiveColor;
}
