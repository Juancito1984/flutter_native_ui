import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de candado abriéndose y desbloqueo seguro (60–120 FPS).
class NativeLockUnlock extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeLockUnlock({
    super.key,
    this.size = 48.0,
    this.color,
    this.accentColor,
    this.duration = const Duration(milliseconds: 1100),
    this.semanticLabel,
    this.animate = true,
    this.repeat = false,
    this.onCompleted,
  });

  @override
  State<NativeLockUnlock> createState() => _NativeLockUnlockState();
}

class _NativeLockUnlockState extends State<NativeLockUnlock>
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
  void didUpdateWidget(covariant NativeLockUnlock oldWidget) {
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
    final palette = (widget.color == null || widget.accentColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final lockColor = widget.color ??
        (palette!.isDark ? palette.onSurface : palette.primary);
    final activeAccent = widget.accentColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00C853));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _LockUnlockPainter(
            animation: _controller,
            lockColor: lockColor,
            accentColor: activeAccent,
          ),
        ),
      ),
    );
  }
}

class _LockUnlockPainter extends CustomPainter {
  final Animation<double> animation;
  final Color lockColor;
  final Color accentColor;

  _LockUnlockPainter({
    required this.animation,
    required this.lockColor,
    required this.accentColor,
  }) : super(repaint: animation);

  static final RRect _bodyRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.0, 11.0, 14.0, 10.0),
    const Radius.circular(2.8),
  );

  static final Path _shackle = Path()
    ..moveTo(8.0, 11.0)
    ..lineTo(8.0, 7.2)
    ..cubicTo(8.0, 4.6, 16.0, 4.6, 16.0, 7.2)
    ..lineTo(16.0, 11.0);

  @override
  void paint(Canvas canvas, Size size) {
    final t = Curves.easeOutBack.transform(animation.value.clamp(0.0, 1.0));
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Arco del candado levantándose y girando hacia afuera
    final lift = (t * 2.2).clamp(0.0, 2.2);
    final openAngle = t * 0.42;

    canvas.save();
    canvas.translate(8.0, 11.0 - lift);
    canvas.rotate(-openAngle);
    canvas.translate(-8.0, -11.0);
    canvas.drawPath(
      _shackle,
      Paint()
        ..color = lockColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
    canvas.restore();

    canvas.drawRRect(
      _bodyRect,
      Paint()
        ..color = Color.lerp(
          lockColor.withValues(alpha: 0.14),
          accentColor.withValues(alpha: 0.2),
          animation.value,
        )!
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      _bodyRect,
      Paint()
        ..color = Color.lerp(lockColor, accentColor, animation.value)!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..isAntiAlias = true,
    );

    final keyholePaint = Paint()
      ..color = Color.lerp(lockColor, accentColor, animation.value)!
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(const Offset(12.0, 15.0), 1.4, keyholePaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(11.3, 15.5, 1.4, 2.8),
        const Radius.circular(0.7),
      ),
      keyholePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _LockUnlockPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.lockColor != lockColor ||
      oldDelegate.accentColor != accentColor;
}
