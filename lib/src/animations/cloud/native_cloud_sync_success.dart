import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de sincronización en la nube completada con checkmark dinámico (60-120 FPS).
class NativeCloudSyncSuccess extends StatefulWidget {
  final double size;
  final Color? cloudColor;
  final Color? checkColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCloudSyncSuccess({
    super.key,
    this.size = 56.0,
    this.cloudColor,
    this.checkColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCloudSyncSuccess> createState() => _NativeCloudSyncSuccessState();
}

class _NativeCloudSyncSuccessState extends State<NativeCloudSyncSuccess>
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
      reducedMotionValue: 0.65,
    );
  }

  @override
  void didUpdateWidget(covariant NativeCloudSyncSuccess oldWidget) {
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
        reducedMotionValue: 0.65,
      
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
    final palette = (widget.cloudColor == null || widget.checkColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final cloudColor = widget.cloudColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF0288D1));
    final checkColor = widget.checkColor ??
        (palette!.isDark ? const Color(0xFF00E676) : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _CloudSyncSuccessPainter(
            animation: _controller,
            cloudColor: cloudColor,
            checkColor: checkColor,
          ),
        ),
      ),
    );
  }
}

class _CloudSyncSuccessPainter extends CustomPainter {
  static final Path _cloudPath = Path()
    ..moveTo(15.0, 41.0)
    ..lineTo(42.0, 41.0)
    ..cubicTo(47.2, 41.0, 50.5, 37.3, 50.5, 32.8)
    ..cubicTo(50.5, 28.5, 47.4, 25.0, 43.2, 24.4)
    ..cubicTo(42.2, 16.5, 35.6, 11.0, 27.8, 11.0)
    ..cubicTo(20.6, 11.0, 14.8, 15.8, 13.4, 22.4)
    ..cubicTo(8.8, 23.2, 5.5, 27.1, 5.5, 31.8)
    ..cubicTo(5.5, 36.9, 9.7, 41.0, 15.0, 41.0)
    ..close();

  final Animation<double> animation;
  final Color cloudColor;
  final Color checkColor;

  _CloudSyncSuccessPainter({
    required this.animation,
    required this.cloudColor,
    required this.checkColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Silueta de nube
    canvas.drawPath(
      _cloudPath,
      Paint()
        ..color = cloudColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _cloudPath,
      Paint()
        ..color = cloudColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    // Onda expansiva de confirmación al finalizar el check
    if (progress > 0.45 && progress < 0.9) {
      final ringT = ((progress - 0.45) / 0.45).clamp(0.0, 1.0);
      canvas.drawCircle(
        const Offset(28.0, 28.5),
        7.0 + ringT * 9.0,
        Paint()
          ..color = checkColor.withValues(alpha: (1.0 - ringT) * 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..isAntiAlias = true,
      );
    }

    // Trazado progresivo del checkmark (0.0 -> 0.50) y permanencia hasta desvanecer
    final drawT =
        Curves.easeOutCubic.transform((progress / 0.5).clamp(0.0, 1.0));
    final fade =
        progress > 0.85 ? ((1.0 - progress) / 0.15).clamp(0.0, 1.0) : 1.0;

    final checkPaint = Paint()
      ..color = checkColor.withValues(alpha: fade)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    const p1 = Offset(20.5, 29.0);
    const p2 = Offset(25.8, 34.2);
    const p3 = Offset(36.2, 23.0);

    final checkPath = Path()..moveTo(p1.dx, p1.dy);
    if (drawT <= 0.4) {
      final seg = drawT / 0.4;
      checkPath.lineTo(
        p1.dx + (p2.dx - p1.dx) * seg,
        p1.dy + (p2.dy - p1.dy) * seg,
      );
    } else {
      final seg = (drawT - 0.4) / 0.6;
      checkPath.lineTo(p2.dx, p2.dy);
      checkPath.lineTo(
        p2.dx + (p3.dx - p2.dx) * seg,
        p2.dy + (p3.dy - p2.dy) * seg,
      );
    }

    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(covariant _CloudSyncSuccessPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.cloudColor != cloudColor ||
      oldDelegate.checkColor != checkColor;
}
