import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de copia al portapapeles con transición a check de confirmación (60–120 FPS).
class NativeCopyCheck extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? checkColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCopyCheck({
    super.key,
    this.size = 48.0,
    this.color,
    this.checkColor,
    this.duration = const Duration(milliseconds: 1100),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeCopyCheck> createState() => _NativeCopyCheckState();
}

class _NativeCopyCheckState extends State<NativeCopyCheck>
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
  void didUpdateWidget(covariant NativeCopyCheck oldWidget) {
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
    final palette = (widget.color == null || widget.checkColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final copyColor = widget.color ??
        (palette!.isDark ? palette.onSurface : palette.primary);
    final successColor = widget.checkColor ?? const Color(0xFF00C853);

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _CopyCheckPainter(
            animation: _controller,
            copyColor: copyColor,
            checkColor: successColor,
          ),
        ),
      ),
    );
  }
}

class _CopyCheckPainter extends CustomPainter {
  final Animation<double> animation;
  final Color copyColor;
  final Color checkColor;

  _CopyCheckPainter({
    required this.animation,
    required this.copyColor,
    required this.checkColor,
  }) : super(repaint: animation);

  static final RRect _clipboardRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.2, 4.6, 13.6, 16.0),
    const Radius.circular(2.6),
  );
  static final RRect _clipTab = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.6, 2.8, 6.8, 3.0),
    const Radius.circular(1.2),
  );

  static final Path _linesPath = Path()
    ..moveTo(8.5, 10.5)
    ..lineTo(15.5, 10.5)
    ..moveTo(8.5, 14.0)
    ..lineTo(13.5, 14.0);

  static final Path _checkPath = Path()
    ..moveTo(8.2, 13.0)
    ..lineTo(10.8, 15.6)
    ..lineTo(15.8, 10.2);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final activeStrokeColor = Color.lerp(copyColor, checkColor, t)!;

    canvas.drawRRect(
      _clipboardRect,
      Paint()
        ..color = activeStrokeColor.withValues(alpha: 0.14 * t)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      _clipboardRect,
      Paint()
        ..color = activeStrokeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      _clipTab,
      Paint()
        ..color = activeStrokeColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    if (t < 0.45) {
      final lineAlpha = (1.0 - t / 0.45).clamp(0.0, 1.0);
      canvas.drawPath(
        _linesPath,
        Paint()
          ..color = copyColor.withValues(alpha: lineAlpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true,
      );
    }

    if (t >= 0.35) {
      final checkProgress = Curves.easeOutCubic.transform(
        ((t - 0.35) / 0.65).clamp(0.0, 1.0),
      );
      final metrics = _checkPath.computeMetrics().first;
      final subPath = metrics.extractPath(0.0, metrics.length * checkProgress);
      canvas.drawPath(
        subPath,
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
  bool shouldRepaint(covariant _CopyCheckPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.copyColor != copyColor ||
      oldDelegate.checkColor != checkColor;
}
