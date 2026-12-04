import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Botón nativo interactivo con efecto de destello de luz (Shimmer).
///
/// Implementado exclusivamente sobre `package:flutter/widgets.dart` para
/// máxima compatibilidad con `material_ui`, `cupertino_ui`, `flutter/material.dart`
/// y aplicaciones basadas en [WidgetsApp].
class NativeShimmerButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double height;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeShimmerButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.height = 48.0,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeShimmerButton> createState() => _NativeShimmerButtonState();
}

class _NativeShimmerButtonState extends State<NativeShimmerButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  late final Map<Type, Action<Intent>> _actionMap = <Type, Action<Intent>>{
    ActivateIntent: CallbackAction<ActivateIntent>(
      onInvoke: (_) {
        widget.onPressed();
        return null;
      },
    ),
    ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
      onInvoke: (_) {
        widget.onPressed();
        return null;
      },
    ),
  };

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
      reducedMotionValue: 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeShimmerButton oldWidget) {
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
        reducedMotionValue: 0.0,
      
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
    final palette = (widget.backgroundColor == null || widget.textColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final bg = widget.backgroundColor ?? palette!.primary;
    final txt = widget.textColor ?? palette!.onPrimary;
    final borderRadius = BorderRadius.circular(12);

    return Semantics(
      button: true,
      enabled: true,
      label: widget.semanticLabel,
      excludeSemantics: widget.semanticLabel != null,
      onTap: widget.onPressed,
      child: FocusableActionDetector(
        actions: _actionMap,
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (hovered) {
          if (_isHovered != hovered) {
            setState(() => _isHovered = hovered);
          }
        },
        onShowFocusHighlight: (focused) {
          if (_isFocused != focused) {
            setState(() => _isFocused = focused);
          }
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          child: RepaintBoundary(
            child: CustomPaint(
              willChange: true,
              painter: _ShimmerButtonPainter(
                animation: _controller,
                backgroundColor: bg,
                focusBorderColor:
                    _isFocused ? txt.withValues(alpha: 0.75) : null,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  color: _isPressed
                      ? const Color(0xFF000000).withValues(alpha: 0.14)
                      : (_isHovered
                          ? const Color(0xFFFFFFFF).withValues(alpha: 0.08)
                          : const Color(0x00000000)),
                ),
                child: SizedBox(
                  height: widget.height,
                  child: Center(
                    widthFactor: 1.0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        widget.text,
                        style: TextStyle(
                          color: txt,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShimmerButtonPainter extends CustomPainter {
  final Animation<double> animation;
  final Color backgroundColor;
  final Color? focusBorderColor;

  _ShimmerButtonPainter({
    required this.animation,
    required this.backgroundColor,
    this.focusBorderColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(12.0));

    final t = animation.value;
    final p1 = (t - 0.3).clamp(0.0, 1.0);
    final p2 = (t - 0.15).clamp(0.0, 1.0);
    final p3 = t.clamp(0.0, 1.0);
    final p4 = (t + 0.15).clamp(0.0, 1.0);
    final p5 = (t + 0.3).clamp(0.0, 1.0);

    final bgMid = backgroundColor.withValues(alpha: 0.85);
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        backgroundColor,
        bgMid,
        const Color(0x99FFFFFF),
        bgMid,
        backgroundColor,
      ],
      stops: [p1, p2, p3, p4, p5],
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..isAntiAlias = true;

    canvas.drawRRect(rrect, paint);

    if (focusBorderColor != null) {
      final borderPaint = Paint()
        ..color = focusBorderColor!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..isAntiAlias = true;
      canvas.drawRRect(rrect.deflate(1.0), borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ShimmerButtonPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.backgroundColor != backgroundColor ||
      oldDelegate.focusBorderColor != focusBorderColor;
}
