# 📚 English Documentation - flutter_native_ui_nyk

A comprehensive, high-performance Material 3 **Native Vector Icons & 60–120 FPS Animations Suite** for Flutter. Built 100% in pure Dart using `CustomPainter` and `AnimationController` with **zero external dependencies**, central IDE autocompletion via **`NativeIcons`** and **`NativeAnimations`**, and full light & dark theme adaptability.

[![pub package](https://img.shields.io/pub/v/flutter_native_ui_nyk.svg)](https://pub.dev/packages/flutter_native_ui_nyk)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.27.0-02569B?logo=flutter)](https://flutter.dev)
[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-GitHub%20Sponsors-ea4aaa?logo=githubsponsors)](https://github.com/sponsors/Juancito1984)

*🌍 [Ver Documentación en Español](../es/README.md) | [🏠 Main Cover](../../README.md)*

---

## 🌟 Key Features

- 🚀 **Zero External Dependencies & Pure `flutter/widgets.dart`**: Built 100% on `package:flutter/widgets.dart` (`CustomPainter` & `AnimationController`) — natively compatible with Flutter 3.50+ (`material_ui` & `cupertino_ui`), legacy `flutter/material.dart`, and `WidgetsApp` **with no `MaterialUiCompatibilityBridge` required**.
- 💡 **IDE Autocompletion (`NativeIcons` & `NativeAnimations`)**: Access all components via `NativeIcons.name(...)` and `NativeAnimations.name(...)` with instant IntelliSense code completion.
- 🎯 **160 Native Vector Icons**: Geometrically drawn and scalable without quality loss across 24 industry categories with optional `color`, `secondaryColor` bi-tone parameters, and `semanticLabel` accessibility.
- ⚡ **48 Ultra-Smooth Native Animations (60–120 FPS)**: Isolated rendering layers using `RepaintBoundary` and **0 widget rebuilds per frame**, dynamic `duration` updates, `semanticLabel` support, and automatic reduced-motion handling (`MediaQuery.disableAnimationsOf`).
- 🌓 **Universal Theme Adaptability (`NativeUiTheme`)**: Automatic light/dark mode detection across any design system plus optional `NativeUiTheme` / `NativeUiThemeData` for global palette overrides.
- 📦 **24 Industry Categories**: Cryptocurrencies, Digital Wallets (Bolivia & Fintech), Payments, Repair & Microsoldering, Business & POS/QR Payments, Loans & Microfinance, AI & GenAI, Biometrics & Passkeys, Smart Home, Fitness & Sports, Logistics & GPS, Cloud & Offline Sync, Social/Auth, Engineering, Music & Worship Chords, Football Championships, Pharmacy, E-Commerce, Food/Gastronomy, Finance, Travel, Education, Automotive, and System.

---

## 🧩 Complete Module Catalog & Individual Guides

Explore the dedicated technical documentation, property tables, and copy-paste code examples for each section:

| Module | Source File | Full Documentation | Summary of Functionality |
| :--- | :--- | :--- | :--- |
| **`NativeIcons`** | [`src/icons/`](../../lib/src/icons/) | [📖 Vector Icons Guide](vector_icons.md) | Catalog of 160 native vector icons categorized into 24 industry groups with IDE autocompletion, `size`, `color`, `secondaryColor`, and `semanticLabel` parameters. |
| **`NativeAnimations`** | [`src/animations/`](../../lib/src/animations/) | [📖 Native Animations Guide](native_animations.md) | Catalog of 48 ultra-smooth 60–120 FPS native canvas animations isolated with `RepaintBoundary`, `AnimationController`, `color`, and `duration`. |
| **`Performance & Architecture`** | [`lib/src/`](../../lib/src/) | [📖 Architecture Guide](performance_and_architecture.md) | GPU layer composition, zero dependencies, matrix vector scaling, and memory lifecycle management. |

---

## 🚀 Getting Started

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_native_ui_nyk: ^1.4.0
```

Run:

```bash
flutter pub get
```

---

## 💻 Quick Code Examples

### 1. Vector Icons Usage via `NativeIcons` Catalog (IDE Autocompletion)

```dart
import 'package:material_ui/material_ui.dart'; // or package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget iconRow() {
  return Row(
    children: [
      // 1. Automatic bi-tone theme adaptation:
      NativeIcons.brainAi(size: 36),

      // 2. Custom primary and secondary colors:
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

### 2. Native Animations Usage via `NativeAnimations` Catalog (IDE Autocompletion)

```dart
import 'package:material_ui/material_ui.dart'; // or package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget syncWidget() {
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

## ☕ Support the Project

If this package has been helpful and you'd like to support its ongoing development and maintenance, feel free to contribute:

- 💖 **GitHub Sponsors**: [github.com/sponsors/Juancito1984](https://github.com/sponsors/Juancito1984)
- 💳 **PayPal**: [paypal.me/NyKservice](https://paypal.me/NyKservice)
- 🅿️ **Patreon**: [patreon.com/JuanPabloGosalvez](https://www.patreon.com/c/JuanPabloGosalvez)

---

## 👨‍💻 Authorship & Credits

- **Author**: Ing. Juan Pablo Gosalvez
- **Brand**: NyK
- **Contact**: [ingejpablo@gmail.com](mailto:ingejpablo@gmail.com)
- **License**: MIT
