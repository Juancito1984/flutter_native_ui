import 'package:flutter/widgets.dart';

/// Modo de reproducción del controlador de una animación nativa.
enum NativeAnimationMode {
  /// Repetición continua en bucle desde 0.0 hasta 1.0.
  repeat,

  /// Repetición continua en vaivén (0.0 -> 1.0 -> 0.0).
  repeatReverse,

  /// Reproducción única desde 0.0 hasta 1.0.
  forward,
}

/// Envuelve un widget con [Semantics] únicamente cuando se proporciona [semanticLabel].
Widget wrapWithSemantics({
  required Widget child,
  String? semanticLabel,
  bool isImage = true,
}) {
  if (semanticLabel == null) return child;
  return Semantics(
    label: semanticLabel,
    image: isImage,
    child: child,
  );
}

/// Sincroniza un [AnimationController] ante cambios de [duration] y preferencias
/// de accesibilidad de movimiento reducido ([MediaQuery.disableAnimationsOf]).
void syncNativeAnimationController({
  required AnimationController controller,
  required Duration duration,
  required bool disableAnimations,
  required NativeAnimationMode mode,
  double reducedMotionValue = 0.5,
}) {
  final durationChanged = controller.duration != duration;
  if (durationChanged) {
    controller.duration = duration;
  }

  if (disableAnimations) {
    if (controller.isAnimating) {
      controller.stop();
    }
    controller.value =
        mode == NativeAnimationMode.forward ? 1.0 : reducedMotionValue;
    return;
  }

  switch (mode) {
    case NativeAnimationMode.repeat:
      if (!controller.isAnimating || durationChanged) {
        controller.repeat();
      }
    case NativeAnimationMode.repeatReverse:
      if (!controller.isAnimating || durationChanged) {
        controller.repeat(reverse: true);
      }
    case NativeAnimationMode.forward:
      if (controller.status == AnimationStatus.dismissed) {
        controller.forward();
      }
  }
}
