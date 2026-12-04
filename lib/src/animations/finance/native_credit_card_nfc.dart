import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Tarjeta de Crédito con Ondas NFC / Contactless.
class NativeCreditCardNfc extends StatefulWidget {
  final double width;
  final double height;
  final Color cardColor;
  final Color signalColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCreditCardNfc({
    super.key,
    this.width = 64.0,
    this.height = 42.0,
    this.cardColor = const Color(0xFF1E88E5),
    this.signalColor = const Color(0xFFFFCA28),
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCreditCardNfc> createState() => _NativeCreditCardNfcState();
}

class _NativeCreditCardNfcState extends State<NativeCreditCardNfc>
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
  void didUpdateWidget(covariant NativeCreditCardNfc oldWidget) {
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
          size: Size(widget.width, widget.height),
          willChange: true,
          painter: _CreditCardNfcPainter(
            animation: _controller,
            cardColor: widget.cardColor,
            signalColor: widget.signalColor,
          ),
        ),
      ),
    );
  }
}

class _CreditCardNfcPainter extends CustomPainter {
  final Animation<double> animation;
  final Color cardColor;
  final Color signalColor;

  _CreditCardNfcPainter({
    required this.animation,
    required this.cardColor,
    required this.signalColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final cardPaint = Paint()
      ..color = cardColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final cardRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(
          0, size.height * 0.15, size.width * 0.75, size.height * 0.95),
      const Radius.circular(6.0),
    );
    canvas.drawRRect(cardRect, cardPaint);

    // Magnetic Strip / Chip
    final chipPaint = Paint()..color = const Color(0xFFFFD54F);
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.1, size.height * 0.35, 10, 8),
      chipPaint,
    );

    // NFC Wireless Signal Arcs
    final signalPaint = Paint()
      ..color = signalColor.withValues(alpha: (1.0 - progress).clamp(0.2, 1.0))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final cx = size.width * 0.8;
    final cy = size.height * 0.35;
    final r = 6.0 + progress * 14.0;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      -0.8,
      1.6,
      false,
      signalPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CreditCardNfcPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.cardColor != cardColor ||
      oldDelegate.signalColor != signalColor;
}
