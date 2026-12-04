import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de sincronización en la nube (Cloud Sync).
class NativeCloudSync extends StatefulWidget {
  final double size;
  final Color? cloudColor;
  final Color? syncColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCloudSync({
    super.key,
    this.size = 56.0,
    this.cloudColor,
    this.syncColor,
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCloudSync> createState() => _NativeCloudSyncState();
}

class _NativeCloudSyncState extends State<NativeCloudSync>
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
  void didUpdateWidget(covariant NativeCloudSync oldWidget) {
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
    final palette = (widget.cloudColor == null || widget.syncColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primaryCloud = widget.cloudColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF0288D1));
    final activeSync = widget.syncColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFCA28));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _CloudSyncPainter(
            animation: _controller,
            cloudColor: primaryCloud,
            syncColor: activeSync,
          ),
        ),
      ),
    );
  }
}

class _CloudSyncPainter extends CustomPainter {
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
  final Color syncColor;

  _CloudSyncPainter({
    required this.animation,
    required this.cloudColor,
    required this.syncColor,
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

    // Rotating Sync Arrows in Center
    canvas.save();
    canvas.translate(12, 13);
    canvas.rotate(animation.value * 2 * math.pi);

    final syncPaint = Paint()
      ..color = syncColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    const rect = Rect.fromLTRB(-4, -4, 4, 4);
    canvas.drawArc(rect, 0, 2.3, false, syncPaint);
    canvas.drawArc(rect, 3.14, 2.3, false, syncPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CloudSyncPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.cloudColor != cloudColor ||
      oldDelegate.syncColor != syncColor;
}
