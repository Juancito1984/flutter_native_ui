import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Insignia/Badge con animación de halo pulsante.
class NativePulseBadge extends StatefulWidget {
  final Widget child;
  final String? count;
  final Color badgeColor;
  final Duration duration;
  final String? semanticLabel;

  const NativePulseBadge({
    super.key,
    required this.child,
    this.count,
    this.badgeColor = const Color(0xFFD32F2F),
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
  });

  @override
  State<NativePulseBadge> createState() => _NativePulseBadgeState();
}

class _NativePulseBadgeState extends State<NativePulseBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    syncNativeAnimationController(
      controller: _controller,
      duration: widget.duration,
      disableAnimations: MediaQuery.disableAnimationsOf(context),
      mode: NativeAnimationMode.repeat,
      reducedMotionValue: 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativePulseBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: NativeAnimationMode.repeat,
        reducedMotionValue: 0.0,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      isImage: false,
      child: RepaintBoundary(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            widget.child,
            Positioned(
              top: -4,
              right: -4,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Pulsing Halo Ring (0 widget rebuilds per frame)
                  CustomPaint(
                    size: const Size(18, 18),
                    willChange: true,
                    painter: _PulseHaloPainter(
                      animation: _controller,
                      color: widget.badgeColor,
                    ),
                  ),
                  // Solid Badge Center
                  Container(
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    decoration: BoxDecoration(
                      color: widget.badgeColor,
                      shape: BoxShape.circle,
                    ),
                    child: widget.count != null
                        ? Text(
                            widget.count!,
                            style: const TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.none,
                            ),
                            textAlign: TextAlign.center,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseHaloPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _PulseHaloPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = 1.0 + (progress * 0.8);
    final opacity = (1.0 - progress).clamp(0.0, 1.0);
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) * scale;

    final paint = Paint()
      ..color = color.withValues(alpha: opacity * 0.6)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _PulseHaloPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
