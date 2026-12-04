import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de dos engranajes sincronizados para procesamiento o mantenimiento (60–120 FPS).
class NativeMaintenanceGears extends StatefulWidget {
  final double size;
  final Color? primaryColor;
  final Color? secondaryColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeMaintenanceGears({
    super.key,
    this.size = 56.0,
    this.primaryColor,
    this.secondaryColor,
    this.duration = const Duration(milliseconds: 3000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeMaintenanceGears> createState() =>
      _NativeMaintenanceGearsState();
}

class _NativeMaintenanceGearsState extends State<NativeMaintenanceGears>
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
  void didUpdateWidget(covariant NativeMaintenanceGears oldWidget) {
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
    final palette = (widget.primaryColor == null || widget.secondaryColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final mainColor = widget.primaryColor ??
        (palette!.isDark ? palette.onSurface : palette.primary);
    final accentColor = widget.secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _MaintenanceGearsPainter(
            animation: _controller,
            primaryColor: mainColor,
            secondaryColor: accentColor,
          ),
        ),
      ),
    );
  }
}

class _MaintenanceGearsPainter extends CustomPainter {
  final Animation<double> animation;
  final Color primaryColor;
  final Color secondaryColor;

  _MaintenanceGearsPainter({
    required this.animation,
    required this.primaryColor,
    required this.secondaryColor,
  }) : super(repaint: animation);

  static final Path _bigGear = _buildGearPath(
    teeth: 8,
    outerR: 6.2,
    innerR: 4.5,
    holeR: 2.0,
  );
  static final Path _smallGear = _buildGearPath(
    teeth: 6,
    outerR: 4.3,
    innerR: 3.0,
    holeR: 1.3,
  );

  static Path _buildGearPath({
    required int teeth,
    required double outerR,
    required double innerR,
    required double holeR,
  }) {
    final path = Path()..fillType = PathFillType.evenOdd;
    final step = (2 * math.pi) / teeth;
    for (int i = 0; i < teeth; i++) {
      final a0 = i * step;
      final a1 = a0 + step * 0.22;
      final a2 = a0 + step * 0.52;
      final a3 = a0 + step * 0.74;

      final p0 = Offset(math.cos(a0) * innerR, math.sin(a0) * innerR);
      final p1 = Offset(math.cos(a1) * outerR, math.sin(a1) * outerR);
      final p2 = Offset(math.cos(a2) * outerR, math.sin(a2) * outerR);
      final p3 = Offset(math.cos(a3) * innerR, math.sin(a3) * innerR);

      if (i == 0) {
        path.moveTo(p0.dx, p0.dy);
      } else {
        path.lineTo(p0.dx, p0.dy);
      }
      path.lineTo(p1.dx, p1.dy);
      path.lineTo(p2.dx, p2.dy);
      path.lineTo(p3.dx, p3.dy);
    }
    path.close();
    path.addOval(Rect.fromCircle(center: Offset.zero, radius: holeR));
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bigAngle = t * 2 * math.pi;
    final smallAngle = -t * 2 * math.pi * (8.0 / 6.0) + (math.pi / 6);

    canvas.save();
    canvas.translate(8.6, 13.6);
    canvas.rotate(bigAngle);
    canvas.drawPath(
      _bigGear,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.restore();

    canvas.save();
    canvas.translate(16.9, 8.2);
    canvas.rotate(smallAngle);
    canvas.drawPath(
      _smallGear,
      Paint()
        ..color = secondaryColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MaintenanceGearsPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}
