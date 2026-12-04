# flutter_native_ui_nyk

A complete package of **215 native vector icons** and **63 high-performance Flutter animations (60–120 FPS)**. Built 100% in pure Dart using `CustomPainter` and `AnimationController` with **zero external dependencies**, central IDE autocompletion via **`NativeIcons`** & **`NativeAnimations`**, full Material 3 / `material_ui` light & dark theme adaptability, and complete animation lifecycle controls (`animate`, `repeat`, `onCompleted`, `progress`).

[![pub package](https://img.shields.io/pub/v/flutter_native_ui_nyk.svg)](https://pub.dev/packages/flutter_native_ui_nyk)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.27.0-02569B?logo=flutter)](https://flutter.dev)
[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-GitHub%20Sponsors-ea4aaa?logo=githubsponsors)](https://github.com/sponsors/Juancito1984)

> 🌐 **Live Interactive Playground:** Try all 215 icons & 63 animations in your browser at **[juancito1984.github.io/flutter_native_ui](https://juancito1984.github.io/flutter_native_ui/)**

---

## 🖼️ Visual Showcase

| Native Vector Icons (Light & Dark) | Live 60–120 FPS Animations | Interactive Inspector |
| :---: | :---: | :---: |
| ![215 Native Vector Icons Showcase](doc/screenshots/icons_showcase.png) | ![63 Live Native Animations GIF](doc/screenshots/animations_showcase.gif) | ![Interactive Component Inspector GIF](doc/screenshots/inspector_demo.gif) |

---

## 📚 Documentation by Language / Documentación por Idioma

Select your preferred language to access full component documentation, property tables, architecture technical details, and copy-paste code examples:

* 🇪🇸 **[Documentación Completa en Español (`doc/es/`)](doc/es/README.md)**
  * Guías detalladas de cada icono y animación, catálogo `NativeIcons` / `NativeAnimations`, tablas de parámetros y ejemplos.
* 🇺🇸 **[Full English Documentation Hub (`doc/en/`)](doc/en/README.md)**
  * Exhaustive guides for vector icons and animations, `NativeIcons` / `NativeAnimations` catalog, property tables, and code samples.

---

## ☕ Support the Project / Apoya el Proyecto

If this package has been helpful and you'd like to support its ongoing development and maintenance, feel free to contribute:

- 💖 **GitHub Sponsors**: [github.com/sponsors/Juancito1984](https://github.com/sponsors/Juancito1984)
- 💳 **PayPal**: [paypal.me/NyKservice](https://paypal.me/NyKservice)
- 🅿️ **Patreon**: [patreon.com/JuanPabloGosalvez](https://www.patreon.com/c/JuanPabloGosalvez)

Your support is greatly appreciated to keep this project 100% free, open-source, and constantly evolving!

---

## 🌟 Key Features

- 🚀 **Zero External Dependencies & Pure `flutter/widgets.dart`**: Built 100% on `package:flutter/widgets.dart` (`CustomPainter` & `AnimationController`) — natively compatible with Flutter 3.50+ `material_ui`, `cupertino_ui`, legacy `flutter/material.dart`, and custom `WidgetsApp` with **no `MaterialUiCompatibilityBridge` required**.
- 💡 **Central IDE Autocompletion (`NativeIcons` & `NativeAnimations`)**: Full Dartdoc on all **215 icons** and **63 animations** for instant IntelliSense in Android Studio & VS Code.
- 🎯 **215 Native Vector Icons**: Geometrically drawn and crisp at any resolution across **26 industry categories**, with `color`, `secondaryColor` bi-tone support, and `semanticLabel` directly on both `NativeIcons.*` and every individual icon class.
- ⚡ **63 Ultra-Smooth Native Animations (60–120 FPS)**: Isolated with `RepaintBoundary` and **0 widget rebuilds per frame**, featuring `animate`, `repeat`, `onCompleted`, dynamic `duration` updates, determinate `progress` (`ringProgress`, `waterWaveFill`, `loanProgressArc`), real-time `amplitude` (`voiceWaveform`), `semanticLabel`, and automatic reduced-motion handling (`MediaQuery.disableAnimationsOf`).
- 🌓 **Universal Theme Adaptability (`NativeUiTheme`)**: Automatic light/dark mode detection across any design system plus optional `NativeUiTheme` / `NativeUiThemeData` for global palette overrides.
- 📦 **26 Industry Categories**: AI & GenAI (OpenAI, Claude, Gemini, Agents), Dev & DevOps (Supabase, AWS, Google Cloud, Docker, Flutter, Git, Webhooks, Postgres, SQLite), Payments (Apple Pay, Google Pay, Stripe, Wise, Revolut, Zelle, Visa, Mastercard, PayPal), Digital Wallets (Pix, Mercado Pago, Nubank, Nequi, PSE, Plin, Yape Perú & Bolivia, MODO, Ualá, OXXO Pay, Tigo Money, etc.), Cryptocurrencies, Real Estate & Services, Repair & Microsoldering, Business & POS/QR Payments, Loans & Microfinance, Biometrics & Passkeys, Smart Home, Fitness & Sports, Logistics & GPS, Cloud & Offline Sync, Social/Auth, Engineering, Music & Worship Chords, Football Championships, Pharmacy & Telemedicine, E-Commerce, Food/Gastronomy, Finance, Travel, Education, Automotive, and System UI.

---

## 🧩 Component Catalog & Quick Links

| Component / Module | Summary | 🇺🇸 English Docs | 🇪🇸 Documentación ES |
| :--- | :--- | :--- | :--- |
| **`NativeIcons` Catalog** | Access all 215 native vector icons via `NativeIcons.name(...)` with IDE autocompletion | [📖 View Docs](doc/en/vector_icons.md) | [📖 Ver Guía](doc/es/vector_icons.md) |
| **`NativeAnimations` Catalog** | Access all 63 60–120 FPS native animations via `NativeAnimations.name(...)` with lifecycle controls | [📖 View Docs](doc/en/native_animations.md) | [📖 Ver Guía](doc/es/native_animations.md) |
| **`Performance & Architecture`** | 0-rebuild GPU animations, zero external dependencies, matrix scaling & `NativeUiTheme` adaptability | [📖 View Docs](doc/en/performance_and_architecture.md) | [📖 Ver Guía](doc/es/performance_and_architecture.md) |

---

## 🚀 Getting Started

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_native_ui_nyk: ^1.5.0
```

Run:

```bash
flutter pub get
```

---

## 💻 Quick Example

```dart
import 'package:material_ui/material_ui.dart'; // or package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

class QuickDemoPage extends StatelessWidget {
  const QuickDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Native UI Demo'),
        actions: [
          NativeIcons.sparkles(size: 28, semanticLabel: 'AI Features'),
          const SizedBox(width: 16),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // IDE Autocomplete Icons (NativeIcons.name)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                NativeIcons.geminiSpark(size: 40),
                const SizedBox(width: 16),
                NativeIcons.supabase(size: 40),
                const SizedBox(width: 16),
                NativeIcons.pix(size: 40),
              ],
            ),
            const SizedBox(height: 32),

            // Determinate progress & one-shot callback support
            NativeAnimations.ringProgress(
              size: 56,
              progress: 0.72,
            ),
            const SizedBox(height: 16),
            NativeAnimations.shieldVerify(
              size: 56,
              repeat: false,
              onCompleted: () {
                // Trigger post-verification action
              },
            ),
            const SizedBox(height: 24),

            // Shimmer Action Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: NativeAnimations.shimmerButton(
                text: 'Confirm Payment',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## ⚖️ Trademarks Disclaimer

Brand logos and payment/wallet marks (including social networks, cloud providers, cryptocurrencies, and regional fintech wallets) are trademarks of their respective owners. They are provided solely for visual identification and integration purposes and do not imply endorsement or affiliation.

---

## 📄 License

MIT License - Copyright (c) 2025 **Ing. Juan Pablo Gosalvez (NyK)**.
