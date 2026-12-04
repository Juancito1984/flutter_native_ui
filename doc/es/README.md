# 📚 Documentación en Español - flutter_native_ui_nyk

Una suite completa de **215 iconos vectoriales nativos** y **63 animaciones en Flutter de alto rendimiento (60–120 FPS)**, desarrollada 100% en Dart nativo con `CustomPainter` y `AnimationController`, **sin dependencias externas pesadas**, acceso centralizado por autocompletado con **`NativeIcons`** y **`NativeAnimations`**, adaptable a temas claros y oscuros, y con control completo de ciclo de vida (`animate`, `repeat`, `onCompleted`, `progress`).

[![pub package](https://img.shields.io/pub/v/flutter_native_ui_nyk.svg)](https://pub.dev/packages/flutter_native_ui_nyk)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.27.0-02569B?logo=flutter)](https://flutter.dev)
[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-GitHub%20Sponsors-ea4aaa?logo=githubsponsors)](https://github.com/sponsors/Juancito1984)

*🌍 [Switch to English Documentation](../en/README.md) | [🏠 Portada Principal](../../README.md)*

> 🌐 **Playground Web Interactivo:** Prueba los 215 iconos y 63 animaciones en vivo en **[juancito1984.github.io/flutter_native_ui](https://juancito1984.github.io/flutter_native_ui/)**

---

## 🖼️ Galería Visual y Demos en Vivo

| Iconos Vectoriales (Claro y Oscuro) | Animaciones en Vivo (60–120 FPS) | Inspector Interactivo |
| :---: | :---: | :---: |
| ![Galería de 215 Iconos Vectoriales](../screenshots/icons_showcase.png) | ![GIF de Animaciones Nativas en Vivo](../screenshots/animations_showcase.gif) | ![GIF del Inspector Interactivo](../screenshots/inspector_demo.gif) |

---

## 🌟 Características Principales

- 🚀 **0 Dependencias Externas y `flutter/widgets.dart` Puro**: Construido 100 % sobre `package:flutter/widgets.dart` (`CustomPainter` y `AnimationController`) — compatible de forma nativa con Flutter 3.50+ (`material_ui` y `cupertino_ui`), `flutter/material.dart` y `WidgetsApp` **sin requerir `MaterialUiCompatibilityBridge`**.
- 💡 **Autocompletado IDE (`NativeIcons` & `NativeAnimations`)**: Accede a todos los componentes mediante `NativeIcons.nombre(...)` y `NativeAnimations.nombre(...)` con autocompletado en tu IDE.
- 🎯 **215 Iconos Vectoriales Nativos**: Diseñados geométricamente y escalables sin pérdida de nitidez a cualquier resolución con soporte para `color`, `secondaryColor` y `semanticLabel` tanto en `NativeIcons.*` como en cada clase individual.
- ⚡ **63 Animaciones Nativas Ultra Fluidas (60–120 FPS)**: Renderizado optimizado con `RepaintBoundary` y **0 rebuilds por frame**, control de `animate`, `repeat`, `onCompleted`, modo determinado `progress` (`ringProgress`, `waterWaveFill`, `loanProgressArc`), `amplitude` (`voiceWaveform`), soporte dinámico de `duration`, accesibilidad `semanticLabel` y respeto automático a movimiento reducido (`MediaQuery.disableAnimationsOf`).
- 🌓 **Adaptación Universal de Tema (`NativeUiTheme`)**: Detección automática de modo claro/oscuro en cualquier sistema de diseño y soporte opcional mediante `NativeUiTheme` / `NativeUiThemeData` para sobrescribir la paleta global.
- 📦 **26 Categorías de Industria**: Criptomonedas (`crypto`), Billeteras Virtuales Bolivia & LatAm (`wallets`), Pasarelas de Pago (`payments`), Desarrollo, Backend & DevOps (`dev`), Inmobiliaria & Servicios (`realestate`), Taller de Microsoldadura & Electrónica (`repair`), Negocios, Sucursales & Pagos QR/Efectivo, Control de Préstamos & Cobranzas, IA & GenAI, Biometría & Passkeys, Smart Home, Fitness & Deportes, Logística & GPS, Cloud & Offline, Social/Auth, Ingeniería, Música & Alabanzas, Campeonatos de Fútbol, Farmacia & Telemedicina, E-Commerce, Gastronomía, Finanzas, Viajes, Educación, Automotriz y Sistema UI.

---

## 🧩 Catálogo de Módulos y Documentación Individual

A continuación tienes acceso a la guía técnica detallada de cada sección con sus tablas de propiedades, explicaciones y ejemplos:

| Módulo | Archivo Fuente | Documentación Completa | Resumen de Funcionalidad |
| :--- | :--- | :--- | :--- |
| **`NativeIcons`** | [`src/icons/`](../../lib/src/icons/) | [📖 Guía de Iconos Vectoriales](vector_icons.md) | Catálogo de 215 iconos vectoriales nativos organizados en 26 categorías industriales con autocompletado en IDE, `size`, `color`, `secondaryColor` y `semanticLabel`. |
| **`NativeAnimations`** | [`src/animations/`](../../lib/src/animations/) | [📖 Guía de Animaciones Nativas](native_animations.md) | Catálogo de 63 animaciones nativas a 60–120 FPS aisladas con `RepaintBoundary`, `animate`, `repeat`, `onCompleted`, `progress` y `duration`. |
| **`Performance & Architecture`** | [`lib/src/`](../../lib/src/) | [📖 Guía de Arquitectura](performance_and_architecture.md) | Explicación técnica de renderizado en GPU, cero dependencias y matriz de escalado. |

---

## 🚀 Instalación

Agrega la dependencia en tu archivo `pubspec.yaml`:

```yaml
dependencies:
  flutter_native_ui_nyk: ^1.5.0
```

Ejecuta en la terminal:

```bash
flutter pub get
```

---

## 💻 Ejemplos de Integración Rápida

### 1. Uso mediante Catálogo `NativeIcons` (Autocompletado IDE)

```dart
import 'package:material_ui/material_ui.dart'; // o package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget listaDeIconos() {
  return Row(
    children: [
      // 1. Adaptación bi-tonal automática al tema activo:
      NativeIcons.brainAi(size: 36),
      
      // 2. Personalización de color primario y secundario opcionales:
      NativeIcons.fingerprintScan(
        size: 36, 
        color: Colors.blue, 
        secondaryColor: Colors.amber,
      ),
      NativeIcons.smartLock(size: 36),
      NativeIcons.dumbbell(size: 36),
    ],
  );
}
```

---

### 2. Uso mediante Catálogo `NativeAnimations` (Autocompletado IDE)

```dart
import 'package:material_ui/material_ui.dart'; // o package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget estadoSincronizacion() {
  return Column(
    children: [
      NativeAnimations.aiThinkingOrbit(size: 64),
      const SizedBox(height: 16),
      NativeAnimations.creditCardNfc(width: 64, height: 42),
    ],
  );
}
```

---

## ☕ Apoya el Proyecto

Si este paquete te ha sido útil y deseas apoyar su desarrollo continuo, mantenimiento y la incorporación de nuevos iconos y animaciones, puedes realizar una contribución voluntaria:

- 💖 **GitHub Sponsors**: [github.com/sponsors/Juancito1984](https://github.com/sponsors/Juancito1984)
- 💳 **PayPal**: [paypal.me/NyKservice](https://paypal.me/NyKservice)
- 🅿️ **Patreon**: [patreon.com/JuanPabloGosalvez](https://www.patreon.com/c/JuanPabloGosalvez)

---

## 👨‍💻 Autoría y Créditos

- **Autor**: Ing. Juan Pablo Gosalvez
- **Marca**: NyK
- **Contacto**: [ingejpablo@gmail.com](mailto:ingejpablo@gmail.com)
- **Licencia**: MIT
