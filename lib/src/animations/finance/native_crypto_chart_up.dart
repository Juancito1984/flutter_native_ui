import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de gráfica financiera/cripto en crecimiento continuo.
class NativeCryptoChartUp extends StatefulWidget {
  final double width;
  final double height;
  final Color chartColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCryptoChartUp({
    super.key,
    this.width = 64.0,
    this.height = 36.0,
    this.chartColor = const Color(0xFF2E7D32),
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCryptoChartUp> createState() => _NativeCryptoChartUpState();
}

class _NativeCryptoChartUpState extends State<NativeCryptoChartUp>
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
      reducedMotionValue: 1.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeCryptoChartUp oldWidget) {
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
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.width, widget.height),
          willChange: true,
          painter: _CryptoChartPainter(
            animation: _controller,
            chartColor: widget.chartColor,
          ),
        ),
      ),
    );
  }
}

class _CryptoChartPainter extends CustomPainter {
  static final Path _fullPath = Path()
    ..moveTo(2, 20)
    ..lineTo(7, 15)
    ..lineTo(11, 17)
    ..lineTo(16, 9)
    ..lineTo(19, 11)
    ..lineTo(22, 5);

  static final Path _fillPath = Path.from(_fullPath)
    ..lineTo(22, 22)
    ..lineTo(2, 22)
    ..close();

  final Animation<double> animation;
  final Color chartColor;

  _CryptoChartPainter({
    required this.animation,
    required this.chartColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final linePaint = Paint()
      ..color = chartColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final bgFillPaint = Paint()
      ..color = chartColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_fillPath, bgFillPaint);
    canvas.drawPath(_fullPath, linePaint);

    // Active Pulse Dot on top
    final dotX = 2 + (progress * 20);
    final dotY = 18 - (progress * 13);
    final dotPaint = Paint()..color = chartColor;
    canvas.drawCircle(Offset(dotX, dotY), 2.2, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _CryptoChartPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.chartColor != chartColor;
}
