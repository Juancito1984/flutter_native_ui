# 🏗️ Technical Architecture & Performance

The **`flutter_native_ui_nyk`** package was designed under strict principles of **high graphic performance, zero external dependencies, and optimized memory consumption**.

---

## ⚡ Graphic Design Principles

### 1. Zero Runtime Parsing Overhead (0 SVG / 0 TTF)
Most icon and animation libraries rely on runtime XML/SVG parsers (such as `flutter_svg`) or Lottie JSON files. This introduces:
- Continuous CPU decoding and parsing.
- Substantial increase in APK/IPA binary size.
- Initial frame drops during asset initialization.

**`flutter_native_ui_nyk`** solves this via **pure Dart code**, issuing vector geometric drawing commands (`Path`, `drawArc`, `drawRRect`, `drawCircle`) directly onto Flutter's `Canvas`.

---

## 🛡️ Isolated Rendering (`RepaintBoundary`) & Zero Widget Rebuilds per Frame

In Flutter, rebuilding widget subtrees with `AnimatedBuilder` or `setState` at 60–120 FPS adds unnecessary overhead to the element tree and garbage collector.

To eliminate this overhead, **all 35 native animations** are wrapped in a `RepaintBoundary` and drive frames directly at the paint or compositor layer (**0 widget rebuilds per frame**):

```dart
@override
Widget build(BuildContext context) {
  return RepaintBoundary(
    child: CustomPaint(
      size: Size(widget.size, widget.size),
      willChange: true,
      painter: _MyAnimatedPainter(animation: _controller),
    ),
  );
}

class _MyAnimatedPainter extends CustomPainter {
  final Animation<double> animation;
  _MyAnimatedPainter({required this.animation}) : super(repaint: animation);
  // ...
}
```

Pure transform animations (`NativeLoadingSpinner`, `NativePulsingHeart`, `NativeCartBadgePulse`) use `RotationTransition` and `ScaleTransition`, animating directly in the compositor with neither widget rebuilds nor `Canvas` repaints.

### Technical Benefits:
- **0 widget rebuilds per frame**: `build()` does not re-execute across animation ticks.
- **Dedicated GPU Layer (`RepaintBoundary` + `willChange: true`)**: Animations execute on their own composited layer without invalidating the main UI tree or thrashing the raster cache.
- **`Path` & `Shader` Caching**: Static vector paths and shaders (`SweepGradient`) are reused across frames to minimize per-frame allocations.
- **Constant 60 to 120 FPS**: Native smoothness even on 120 Hz displays.

---

## 📐 Responsive Vector Matrix Scaling

All vector components use a reference canvas coordinate system of `24.0 x 24.0` (or `48.0 x 48.0`).

Inside the `paint(Canvas canvas, Size size)` method of each `CustomPainter`, a matrix scale transformation is applied:

```dart
final scale = size.width / 24.0;
canvas.scale(scale, scale);
```

This ensures that the icon or animation maintains exact proportions regardless of whether it is rendered at `16px` or `512px`.

---

## 🧼 Memory Management & Lifecycle

- **Animation Disposal**: `AnimationController` instances are bound to the widget lifecycle via `SingleTickerProviderStateMixin` and explicitly disposed in `dispose()`:

```dart
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

- **Delegate Reuse (`shouldRepaint`)**: `CustomPainter` implementations use efficient checks in `shouldRepaint` to avoid re-running draw algorithms if properties remain unchanged.

---

## 🌗 Design-System Agnostic (`flutter/widgets.dart`) & `NativeUiTheme`

100% of the library is built on **pure `package:flutter/widgets.dart`** (zero imports of legacy `package:flutter/material.dart`). This guarantees immediate native compatibility with:
- New **Flutter 3.50+** projects using standalone **`package:material_ui`** or **`package:cupertino_ui`** (no `MaterialUiCompatibilityBridge` needed).
- Existing apps using `package:flutter/material.dart` (Flutter 3.27+).
- Custom design systems built directly on `WidgetsApp`.

### Automatic & Lazy Color Resolution:
- When explicit `color` and `secondaryColor` values are supplied, icons skip `InheritedWidget` lookups completely.
- When colors are omitted, `NativeUiTheme.resolve(context)` automatically detects brightness and foreground color from `IconTheme`, `DefaultTextStyle`, or `MediaQuery.maybePlatformBrightnessOf`.
- Optionally, wrap your app or subtree with `NativeUiTheme(data: NativeUiThemeData(...), child: ...)` to provide a custom global palette.
