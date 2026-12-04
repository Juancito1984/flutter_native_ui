import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Base de Datos Fuera de Línea / Desconectada.
class NativeDatabaseOffline extends StatefulWidget {
  final double size;
  final Color? dbColor;
  final Color? alertColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeDatabaseOffline({
    super.key,
    this.size = 56.0,
    this.dbColor,
    this.alertColor,
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeDatabaseOffline> createState() => _NativeDatabaseOfflineState();
}

class _NativeDatabaseOfflineState extends State<NativeDatabaseOffline>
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
  void didUpdateWidget(covariant NativeDatabaseOffline oldWidget) {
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
    final palette = (widget.dbColor == null || widget.alertColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primaryDb = widget.dbColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF757575));
    final activeAlert = widget.alertColor ??
        (palette!.isDark ? palette.error : const Color(0xFFD32F2F));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _DatabaseOfflinePainter(
            animation: _controller,
            dbColor: primaryDb,
            alertColor: activeAlert,
          ),
        ),
      ),
    );
  }
}

class _DatabaseOfflinePainter extends CustomPainter {
  static final Path _middleCylinderPath = Path()
    ..moveTo(4, 6)
    ..lineTo(4, 12)
    ..cubicTo(4, 15, 20, 15, 20, 12)
    ..lineTo(20, 6);

  static final Path _bottomCylinderPath = Path()
    ..moveTo(4, 12)
    ..lineTo(4, 18)
    ..cubicTo(4, 21, 20, 21, 20, 18)
    ..lineTo(20, 12);

  final Animation<double> animation;
  final Color dbColor;
  final Color alertColor;

  _DatabaseOfflinePainter({
    required this.animation,
    required this.dbColor,
    required this.alertColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final dbPaint = Paint()
      ..color = dbColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..isAntiAlias = true;

    // Cylinder 1 (Top)
    canvas.drawOval(const Rect.fromLTWH(4, 3, 16, 6), dbPaint);

    // Cylinder 2 (Middle) & Cylinder 3 (Bottom)
    canvas.drawPath(_middleCylinderPath, dbPaint);
    canvas.drawPath(_bottomCylinderPath, dbPaint);

    // Pulsing Red Slash Off Line
    final alertAlpha = 0.4 + (animation.value * 0.6);
    final alertPaint = Paint()
      ..color = alertColor.withValues(alpha: alertAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawLine(const Offset(3, 3), const Offset(21, 21), alertPaint);
  }

  @override
  bool shouldRepaint(covariant _DatabaseOfflinePainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.dbColor != dbColor ||
      oldDelegate.alertColor != alertColor;
}
