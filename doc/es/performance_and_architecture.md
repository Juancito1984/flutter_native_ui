# 🏗️ Arquitectura y Rendimiento Técnico

El paquete **`flutter_native_ui_nyk`** fue diseñado bajo principios estrictos de **alto rendimiento gráfico, consumo nulo de dependencias externas y optimización de memoria**.

---

## ⚡ Principios de Diseño Gráfico

### 1. Cero Dependencias de Parsing (0 SVG / 0 TTF)
La mayoría de librerías de iconos y animaciones dependen de parseadores XML/SVG en tiempo de ejecución (como `flutter_svg`) o archivos de animaciones Lottie (JSON). Esto introduce:
- Decodificación y parseo continuo en CPU.
- Aumento sustancial del tamaño del APK/IPA.
- Latencia en el renderizado inicial (*frame drop*).

**`flutter_native_ui_nyk`** resuelve esto mediante **código Dart puro**, dibujando comandos geométricos de vectores (`Path`, `drawArc`, `drawRRect`, `drawCircle`) directamente sobre la instancia `Canvas` de Flutter.

---

## 🛡️ Aislamiento de Renderizado (`RepaintBoundary`) y 0 Rebuilds por Frame

En Flutter, reconstruir widgets con `AnimatedBuilder` o `setState` a 60–120 FPS genera presión innecesaria en el árbol de elementos y el recolector de basura.

Para evitarlo, **todas las 35 animaciones nativas** están envueltas en un `RepaintBoundary` y delegan la animación directamente a la capa de pintura o composición (**0 reconstrucciones de widgets por frame**):

```dart
@override
Widget build(BuildContext context) {
  return RepaintBoundary(
    child: CustomPaint(
      size: Size(widget.size, widget.size),
      willChange: true,
      painter: _MiPintorAnimado(animation: _controller),
    ),
  );
}

class _MiPintorAnimado extends CustomPainter {
  final Animation<double> animation;
  _MiPintorAnimado({required this.animation}) : super(repaint: animation);
  // ...
}
```

Las animaciones basadas en transformaciones geométricas puras (`NativeLoadingSpinner`, `NativePulsingHeart`, `NativeCartBadgePulse`) utilizan `RotationTransition` y `ScaleTransition`, animando directamente en el compositor sin repintar el `Canvas`.

### Beneficios Técnicos:
- **0 rebuilds de widgets por frame**: El método `build()` no se vuelve a ejecutar durante los ciclos de animación.
- **Capa separada en la GPU (`RepaintBoundary` + `willChange: true`)**: Las animaciones corren en su propia capa de composición sin invalidar el árbol principal ni saturar el raster cache.
- **Caché de `Path` y `Shader`**: Trazados vectoriales estáticos y gradientes (`SweepGradient`) se reutilizan entre frames evitando asignaciones repetitivas.
- **60 a 120 FPS constantes**: Fluidez nativa incluso en pantallas ProMotion / 120 Hz.

---

## 📐 Escalado Geométrico y Responsive

Todos los componentes vectoriales parten de un lienzo de coordenadas de referencia `24.0 x 24.0` (o `48.0 x 48.0`). 

En el método `paint(Canvas canvas, Size size)` de cada `CustomPainter`, se aplica una transformación de matriz de escala:

```dart
final scale = size.width / 24.0;
canvas.scale(scale, scale);
```

Esto garantiza que el icono o animación mantenga proporciones exactas sin importar si se renderiza a `16px` o `512px`.

---

## 🧼 Gestión de Memoria y Ciclo de Vida

- **Liberación de Animaciones**: Los `AnimationController` están vinculados al ciclo de vida del widget con `SingleTickerProviderStateMixin` y se liberan explícitamente en el método `dispose()`:

```dart
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

- **Reutilización de Delegados (`shouldRepaint`)**: Los `CustomPainter` implementan comparaciones eficientes en `shouldRepaint` para evitar volver a ejecutar algoritmos de dibujo si los parámetros no han cambiado.

---

## 🌗 Independencia de Material (`flutter/widgets.dart`) y `NativeUiTheme`

El 100 % de la librería está construida sobre **`package:flutter/widgets.dart` puro** (sin importar `package:flutter/material.dart`). Esto garantiza compatibilidad nativa e inmediata con:
- Proyectos nuevos en **Flutter 3.50+** que utilizan **`package:material_ui`** o **`package:cupertino_ui`** (sin necesidad de `MaterialUiCompatibilityBridge`).
- Proyectos existentes con `package:flutter/material.dart` (desde Flutter 3.27+).
- Aplicaciones con sistemas de diseño propios basados en `WidgetsApp`.

### Resolución automática y perezosa (*lazy*) de colores:
- Cuando el desarrollador proporciona `color` y `secondaryColor` explícitos, los iconos no suscriben ningún `InheritedWidget` de tema.
- Cuando se omiten colores, `NativeUiTheme.resolve(context)` detecta automáticamente el brillo y color de superficie heredado desde `IconTheme`, `DefaultTextStyle` o `MediaQuery.maybePlatformBrightnessOf`.
- Opcionalmente, puedes envolver tu aplicación o un subárbol con `NativeUiTheme(data: NativeUiThemeData(...), child: ...)` para inyectar una paleta global personalizada.
