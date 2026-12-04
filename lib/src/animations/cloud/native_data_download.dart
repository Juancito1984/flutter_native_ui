import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Descarga de Datos de la Nube.
class NativeDataDownload extends StatefulWidget {
  final double size;
  final Color? cloudColor;
  final Color? arrowColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeDataDownload({
    super.key,
    this.size = 56.0,
    this.cloudColor,
    this.arrowColor,
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeDataDownload> createState() => _NativeDataDownloadState();
}

class _NativeDataDownloadState extends State<NativeDataDownload>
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
  void didUpdateWidget(covariant NativeDataDownload oldWidget) {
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
    final palette = (widget.cloudColor == null || widget.arrowColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primaryCloud = widget.cloudColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF0288D1));
    final activeArrow = widget.arrowColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF2979FF));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _DataDownloadPainter(
            animation: _controller,
            cloudColor: primaryCloud,
            arrowColor: activeArrow,
          ),
        ),
      ),
    );
  }
}

class _DataDownloadPainter extends CustomPainter {
  static final Path _cloudPath = Path()
    ..moveTo(19.35, 10.04)
    ..cubicTo(18.67, 6.59, 15.64, 4.0, 12.0, 4.0)
    ..cubicTo(9.11, 4.0, 6.6, 5.64, 5.35, 8.04)
    ..cubicTo(2.34, 8.36, 0.0, 10.91, 0.0, 14.0)
    ..cubicTo(0.0, 17.31, 2.69, 20.0, 6.0, 20.0)
    ..lineTo(19.0, 20.0)
    ..cubicTo(21.76, 20.0, 24.0, 17.76, 24.0, 15.0)
    ..cubicTo(24.0, 12.36, 21.95, 10.22, 19.35, 10.04)
    ..close();

  final Animation<double> animation;
  final Color cloudColor;
  final Color arrowColor;

  _DataDownloadPainter({
    required this.animation,
    required this.cloudColor,
    required this.arrowColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final cloudPaint = Paint()
      ..color = cloudColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_cloudPath, cloudPaint);

    // Animated Download Arrow
    final arrowPaint = Paint()
      ..color = arrowColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final arrowY = 9.0 + (animation.value * 8.0);
    final arrowPath = Path()
      ..moveTo(12.0, arrowY - 6.0)
      ..lineTo(12.0, arrowY)
      ..moveTo(9.0, arrowY - 3.0)
      ..lineTo(12.0, arrowY)
      ..lineTo(15.0, arrowY - 3.0);

    canvas.drawPath(arrowPath, arrowPaint);
  }

  @override
  bool shouldRepaint(covariant _DataDownloadPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.cloudColor != cloudColor ||
      oldDelegate.arrowColor != arrowColor;
}
