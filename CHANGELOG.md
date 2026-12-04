## 1.5.0

* **Expansión Masiva a 215 Iconos Vectoriales (26 Categorías) y 63 Animaciones (60–120 FPS)**:
  - Se agregan **55 nuevos iconos vectoriales nativos** y **15 nuevas animaciones de alto rendimiento**, manteniendo **0 dependencias externas**, **0 `AnimatedBuilder`** y **0 importaciones de `material.dart`** en `lib/`.
* **Control Completo del Ciclo de Vida de Animaciones y Modo Determinado**:
  - Las **63 animaciones** ahora soportan `animate` (`true` por defecto, permite pausar fuera de vista), `repeat` (con `false` por defecto en animaciones one-shot como `successCheckmark`, `errorCross`, `shieldVerify`, `lockUnlock`, `copyCheck`, `starBurst`, `bookmarkPop`), y `onCompleted` (`VoidCallback?`).
  - Soporte de progreso determinado (`progress` entre `0.0` y `1.0`) en `NativeRingProgress`, `NativeWaterWaveFill` y `NativeLoanProgressArc`.
  - Soporte de amplitud de micrófono en tiempo real (`amplitude` entre `0.0` y `1.0`) en `NativeVoiceWaveform`.
* **Paridad de Accesibilidad en Iconos (`semanticLabel`) y Dartdoc Completo**:
  - Todos los **215 widgets individuales de iconos** ahora exponen `semanticLabel` directamente (además de `NativeIcons.*`).
  - Documentación Dartdoc (`///`) añadida en los **215 métodos** de `NativeIcons` y los **63 métodos** de `NativeAnimations`.
* **Nuevos Iconos (+55 en 8 Categorías)**:
  - **Pasarelas de Pago (`payments`, +6)**: `ApplePayIcon`, `GooglePayIcon`, `StripeIcon`, `WiseIcon`, `RevolutIcon`, `ZelleIcon`.
  - **Billeteras LatAm & Fintech (`wallets`, +10)**: `PixIcon`, `MercadoPagoIcon`, `NubankIcon`, `NequiIcon`, `PseIcon`, `PlinIcon`, `YapePeruIcon`, `ModoIcon`, `UalaIcon`, `OxxoPayIcon`.
  - **IA, Agentes & LLMs (`ai`, +8)**: `OpenAiIcon`, `ClaudeAiIcon`, `GeminiSparkIcon`, `AiAgentIcon`, `PromptTerminalIcon`, `ImageGenerateAiIcon`, `CodeAssistAiIcon`, `DocumentSummaryAiIcon`.
  - **Nueva Categoría `dev` — Desarrollo, Backend & DevOps (+10)**: `SupabaseIcon`, `AwsIcon`, `GoogleCloudIcon`, `DockerIcon`, `GitBranchIcon`, `ApiWebhookIcon`, `PostgresDbIcon`, `SqliteDbIcon`, `PushNotificationIcon`, `FlutterLogoIcon`.
  - **Sistema & UI (`system`, +10)**: `ThemeSunMoonIcon`, `LanguageGlobeIcon`, `WifiOfflineIcon`, `BellNotificationIcon`, `FilterSlidersIcon`, `VerifiedBadgeIcon`, `CrownProIcon`, `CopyClipboardIcon`, `ShareNodesIcon`, `ExportExcelCsvIcon`.
  - **Telemedicina y Bienestar (`pharmacy` +3, `fitness` +3)**: `EcgHeartIcon`, `DoctorVideoCallIcon`, `AmbulanceIcon`, `SleepMoonIcon`, `StepsWalkIcon`, `NutritionAppleIcon`.
  - **Nueva Categoría `realestate` — Inmobiliaria & Servicios (+5)**: `HouseKeyIcon`, `ApartmentBuildingIcon`, `BlueprintPlanIcon`, `StarRatingIcon`, `SupportHeadsetIcon`.
* **Nuevas Animaciones (+15 en 6 Categorías)**:
  - **UI (`ui`, +5)**: `NativeBellRing`, `NativeLockUnlock`, `NativeCopyCheck`, `NativeThemeSunMoon`, `NativeMaintenanceGears`.
  - **Feedback (`feedback`, +3)**: `NativeStarBurst`, `NativeBookmarkPop`, `NativeWarningPulse`.
  - **IA & Voz (`ai`, +2)**: `NativeVoiceWaveform`, `NativeAiSparkleReveal`.
  - **Seguridad & Biometría (`security`, +3)**: `NativeFaceIdScan`, `NativeShieldVerify`, `NativeOtpPulse`.
  - **Finanzas & Nube (`finance` +1, `cloud` +1)**: `NativeTransferArrows`, `NativeNoInternetPulse`.
* **Calidad en pub.dev, CI/CD, Screenshots y Suite de Pruebas Modular**:
  - Descripción en inglés en `pubspec.yaml`, galería visual con captura y GIFs animados en vivo (`icons_showcase.png`, `animations_showcase.gif`, `inspector_demo.gif`) declarados en `screenshots:` y enlazados en los READMEs, aviso de marcas registradas en `README.md`, workflows de GitHub Actions (`ci.yml` y `deploy_web_demo.yml`), limpieza de `analysis_options.yaml`, tests modulares y actualización completa de `example/` y la documentación bilingüe.

## 1.4.0

* **Gran Expansión de Catálogo (+59 Iconos Vectoriales y +13 Animaciones 60–120 FPS)**:
  - El catálogo total alcanza **160 iconos vectoriales nativos** en **24 categorías de industria** y **48 animaciones nativas** con arquitectura **0 rebuilds por frame**, 100 % basadas en `package:flutter/widgets.dart`, soporte automático Claro/Oscuro vía `NativeUiTheme`, `semanticLabel` y respeto por `MediaQuery.disableAnimationsOf`.
* **Nueva Categoría `crypto` — Criptomonedas Populares de Pago (8 Iconos Oficiales)**:
  - `BitcoinIcon` (`bitcoin`), `TetherUsdtIcon` (`tetherUsdt`), `UsdcIcon` (`usdc`), `EthereumIcon` (`ethereum`), `SolanaIcon` (`solana`), `BinanceIcon` (`binance` — moneda oficial BNB Chain), `TronTrxIcon` (`tronTrx`) y `LitecoinIcon` (`litecoin`).
* **Nueva Categoría `wallets` — Billeteras Virtuales de Bolivia & Fintech (11 Iconos Oficiales)**:
  - `YapeBoliviaIcon` (`yapeBolivia`), `TigoMoneyIcon` (`tigoMoney`), `YoloPagoIcon` (`yoloPago`), `AltokeIcon` (`altoke`), `YastaIcon` (`yasta`), `BilleBnbIcon` (`billeBnb`), `KoinBmscIcon` (`koinBmsc`), `MovilinkIcon` (`movilink`), `TakenosIcon` (`takenos`), `MeruIcon` (`meru`) y `RedotPayIcon` (`redotPay`).
* **Auditoría Visual Completa y Fidelidad de Marcas / Simetría**:
  - Reconstrucción vectorial fiel al diseño oficial en redes sociales (`AppleIcon`, `FacebookIcon`, `InstagramIcon`, `LinkedinIcon`, `TiktokIcon`, `TwitterXIcon`, `WhatsappIcon`, `YoutubeIcon`), pasarelas de pago (`VisaIcon`, `MastercardIcon`, `PaypalIcon`) y nube (`FirebaseIcon`, `FirestoreIcon`, `FirebaseAuthIcon`).
  - Corrección de simetría exacta en `LightBulbSmartIcon` y mejoras geométricas en `BitcoinCryptoIcon` (emblema Binance), `PiggyBankIcon`, `BrainAiIcon`, `FlameKcalIcon`, `TractorIcon`, `SoccerPlayerIcon`, `DeliveryMotorcycleIcon` y `NativeFlightTakeoff`.
* **Bloque Transversal de Sucursales, Caja y Pagos en Efectivo / QR (`business`)**:
  - **7 nuevos iconos**: `StoreBranchIcon` (`storeBranch`), `CashRegisterIcon` (`cashRegister`), `QrPaymentIcon` (`qrPayment`), `CashPaymentIcon` (`cashPayment`), `ThermalPrinterIcon` (`thermalPrinter`), `RoleUserShieldIcon` (`roleUserShield`) y `ExportReportPdfIcon` (`exportReportPdf`).
  - **2 nuevas animaciones**: `NativeQrPaymentScan` (`qrPaymentScan`) y `NativeReceiptPrint` (`receiptPrint`).
* **Nueva Categoría `repair` — Taller de Microsoldadura y Electrónica**:
  - **7 nuevos iconos**: `SolderingIronIcon` (`solderingIron`), `MicroscopeLabIcon` (`microscopeLab`), `CircuitBoardPcbIcon` (`circuitBoardPcb`), `SmartphoneRepairIcon` (`smartphoneRepair`), `DiagnosticChecklistIcon` (`diagnosticChecklist`), `WarrantySealIcon` (`warrantySeal`) y `SparePartsBoxIcon` (`sparePartsBox`).
  - **2 nuevas animaciones**: `NativeSolderingHeat` (`solderingHeat`) y `NativeDiagnosticScan` (`diagnosticScan`).
* **Expansión de Campeonatos de Fútbol (`football`) y Celebración / En Vivo (`ui`, `feedback`)**:
  - **8 nuevos iconos**: `TournamentBracketIcon` (`tournamentBracket`), `StandingsPodiumIcon` (`standingsPodium`), `ScoreboardLiveIcon` (`scoreboardLive`), `SoccerFieldIcon` (`soccerField`), `GoalNetIcon` (`goalNet`), `PlayerSubstitutionIcon` (`playerSubstitution`), `MatchStopwatchIcon` (`matchStopwatch`) y `ClubCrestIcon` (`clubCrest`).
  - **3 nuevas animaciones**: `NativeMatchTimerPulse` (`matchTimerPulse`), `NativeLiveBroadcastDot` (`liveBroadcastDot`) y `NativeConfettiBurst` (`confettiBurst`).
* **Expansión de Alabanzas con Acordes y Sincronización Firebase (`music`, `cloud`)**:
  - **9 nuevos iconos**: `GuitarAcousticIcon` (`guitarAcoustic`), `PianoKeysIcon` (`pianoKeys`), `MicrophoneStageIcon` (`microphoneStage`), `MetronomeBeatIcon` (`metronomeBeat`), `TransposePitchIcon` (`transposePitch`), `SetlistQueueIcon` (`setlistQueue`), `CapoClipIcon` (`capoClip`), `MusicStandPresentationIcon` (`musicStandPresentation`) y `CloudOfflineSavedIcon` (`cloudOfflineSaved`).
  - **3 nuevas animaciones**: `NativeMetronomeSwing` (`metronomeSwing`), `NativeAutoScrollIndicator` (`autoScrollIndicator`) y `NativeCloudSyncSuccess` (`cloudSyncSuccess`).
* **Expansión de Préstamos, Microfinanzas y Cobranzas (`loans`)**:
  - **6 nuevos iconos**: `OverdueClockAlertIcon` (`overdueClockAlert`), `InterestRateBadgeIcon` (`interestRateBadge`), `CreditScoreGaugeIcon` (`creditScoreGauge`), `IdCardKycIcon` (`idCardKyc`), `CollectorRouteIcon` (`collectorRoute`) y `VaultCapitalIcon` (`vaultCapital`).
  - **2 nuevas animaciones**: `NativeOverdueAlertPulse` (`overdueAlertPulse`) y `NativeCapitalGrowth` (`capitalGrowth`).
* **Componentes Modernos de Alta Demanda (`security`, `ai`, `ui`)**:
  - **3 nuevos iconos**: `PasskeyIcon` (`passkey`), `AiVoiceMicIcon` (`aiVoiceMic`) y `AiSearchSparkleIcon` (`aiSearchSparkle`).
  - **1 nueva animación**: `NativeEmptyStateFloat` (`emptyStateFloat`).
* **Tests, App de Ejemplo (`material_ui`) y Documentación**:
  - Cobertura de pruebas ampliada a los **160 iconos** (Claro/Oscuro y modo puro `widgets.dart`) y las **48 animaciones** (verificando 0 `AnimatedBuilder`).
  - App de ejemplo `example/` y documentación bilingüe (`README.md`, `doc/es/`, `doc/en/`) actualizadas con todos los nuevos componentes.

## 1.3.0

* **Desacoplamiento Total de `material.dart` (`package:flutter/widgets.dart` puro) — Preparado para Flutter 3.50+ (`material_ui` & `cupertino_ui`)**:
  - Migración del 100 % de `lib/` (101 iconos, 35 animaciones y catálogos) a **`package:flutter/widgets.dart` puro**, eliminando cualquier importación del legado `package:flutter/material.dart`.
  - Compatibilidad nativa inmediata con proyectos nuevos de Flutter 3.50+ basados en `package:material_ui`, `package:cupertino_ui`, aplicaciones existentes con `package:flutter/material.dart` y `WidgetsApp`, **sin requerir `MaterialUiCompatibilityBridge`**.
  - Reimplementación de `NativeShimmerButton` sobre primitivas accesibles de `flutter/widgets.dart` (`Semantics`, `FocusableActionDetector`, `GestureDetector`), eliminando su dependencia de `ElevatedButton`.
  - Nuevo `InheritedWidget` ligero opcional **`NativeUiTheme`** / **`NativeUiThemeData`** con detección automática de modo claro/oscuro desde `IconTheme`, `DefaultTextStyle` y `MediaQuery`, y evaluación perezosa (*lazy*) cuando se especifican colores explícitos.
* **Alineación Real de SDK y Migración Completa a Color `.withValues()`**:
  - Ajuste preciso del rango de SDK en `pubspec.yaml` a `sdk: ">=3.6.0 <4.0.0"` y `flutter: ">=3.27.0"` para garantizar compatibilidad real con `Color.withValues(alpha: ...)`.
  - Migración de los últimos usos heredados de `.withOpacity()` a `.withValues(alpha: ...)` en `NativeCryptoChartUp`, `NativePulseRipple`, `NativePulseBadge` y `NativeShimmerButton`, eliminando los `ignore_for_file: deprecated_member_use`.
* **Motor de Animaciones de Alto Rendimiento (0 Rebuilds por Frame a 60–120 FPS)**:
  - Eliminación completa de `AnimatedBuilder` en las **35 animaciones nativas**, logrando **0 reconstrucciones de widgets por frame**.
  - Migración a `CustomPainter(repaint: _controller)` con `willChange: true` en 32 animaciones (incluyendo `NativeBouncingDots`, `NativePulseRipple`, el halo de `NativePulseBadge`, el brillo de `NativeShimmerButton` y `NativeSkeletonShimmer`) y a `RotationTransition` / `ScaleTransition` nativos del compositor en `NativeLoadingSpinner`, `NativePulsingHeart` y `NativeCartBadgePulse`.
  - Caché estática de trazados vectoriales (`Path` / `RRect`) y caché de `Shader` (`SweepGradient` en `NativeRingProgress`) y `Path` por tamaño (`NativeHeartbeatPulse`) para evitar asignaciones de memoria por frame.
  - Correcciones en `shouldRepaint` (`NativeRingProgress`, `NativeAiThinkingOrbit`, `NativeRadarPin`, `NativeCreditCardNfc`, `NativeFingerprintScan`), liberación explícita de `CurvedAnimation` en `NativePulsingHeart` y optimización `canvas.clipRRect` en `PillIcon`.
* **Ciclo de Vida Dinámico y Accesibilidad en las 35 Animaciones y los 101 Iconos**:
  - Soporte dinámico de `duration` mediante `didUpdateWidget` en las 35 animaciones (incluyendo nuevo parámetro opcional `duration` en `NativeShimmerButton` y `NativeSkeletonShimmer`).
  - Soporte automático para accesibilidad de movimiento reducido respetando `MediaQuery.disableAnimationsOf(context)`.
  - Nuevo parámetro opcional `semanticLabel` en los 101 métodos de `NativeIcons` y en las 35 animaciones de `NativeAnimations` (y sus clases individuales) para compatibilidad con lectores de pantalla (`Semantics`).
* **App de Ejemplo Migrada a `material_ui` (Flutter 3.50.0), Documentación y Cobertura Total de Tests**:
  - Migración completa de `example/` a **`package:material_ui`** (`material_ui: ^1.11.1`) sin advertencias de deprecación (`deprecated_member_use` removido de `example/analysis_options.yaml`), integrando `NativeUiTheme` sincronizado con el `ColorScheme` de Material 3.
  - Corrección del conteo oficial a **101 iconos vectoriales nativos** (antes reportados como 93) en `README.md`, `doc/es/`, `doc/en/`, KDoc y `example/`.
  - Ampliación de `test/flutter_native_ui_test.dart` y `example/test/widget_test.dart` con cobertura de renderizado para los 101 iconos (modo claro y oscuro), las 35 animaciones (verificando 0 `AnimatedBuilder`), renderizado puro sin `MaterialApp`, `NativeUiTheme`, `semanticLabel`, `disableAnimations`, actualización dinámica de `duration` y navegación completa en `example/` con `material_ui`.

## 1.2.0

* **Nueva Suite de Iconos para Negocios, Clientes y Servicios (`business`)**:
  - **`ClientDirectoryIcon`** (`NativeIcons.clientDirectory`): Ficha y directorio de clientes con datos de contacto.
  - **`PhoneCallContactIcon`** (`NativeIcons.phoneCallContact`): Llamada de contacto directo o cobranza con ondas sonoras.
  - **`WorkOrderToolIcon`** (`NativeIcons.workOrderTool`): Portapapeles de orden de trabajo y servicios técnicos realizados con llave inglesa.
  - **`ReceiptBillIcon`** (`NativeIcons.receiptBill`): Recibo, factura o comprobante de cobro/pago con borde dentado.
  - **`DebtAlertBadgeIcon`** (`NativeIcons.debtAlertBadge`): Billete con insignia triangular de advertencia de mora o saldo vencido.
* **Nueva Suite de Iconos para Control de Préstamos y Microfinanzas (`loans`)**:
  - **`LoanHandMoneyIcon`** (`NativeIcons.loanHandMoney`): Mano entregando o recibiendo capital de préstamo en efectivo.
  - **`CalendarSchedulePayIcon`** (`NativeIcons.calendarSchedulePay`): Calendario de cuotas y cronograma de cobros con verificación.
  - **`PromissoryNoteIcon`** (`NativeIcons.promissoryNote`): Pagaré o contrato de préstamo con firma caligráfica del deudor.
  - **`LoanCalculatorIcon`** (`NativeIcons.loanCalculator`): Calculadora de intereses, cuotas y simulador de amortización.
  - **`CollateralAssetIcon`** (`NativeIcons.collateralAsset`): Bien patrimonial o garantía prendaria respaldada con candado.
* **Nuevas Animaciones Nativas de Alto Rendimiento (60–120 FPS)**:
  - **`NativeCashPaymentFlow`** (`NativeAnimations.cashPaymentFlow`): Flujo de billetes entrando a caja registradora o billetera con destellos de confirmación de cobro.
  - **`NativeLoanProgressArc`** (`NativeAnimations.loanProgressArc`): Arco circular animado de progreso de amortización y saldo cancelado.
  - **`NativePaidStampAnimation`** (`NativeAnimations.paidStamp`): Efecto de impacto visual de sello inclinado estampando "PAID" para créditos liquidados al 100%.
* **Alineación Oficial y Certificación con Flutter 3.50.0 & Dart 3.14.0**:
  - Certificación de compatibilidad con Flutter 3.50.0 manteniendo un rango amplio de SDK en pub.dev (`sdk: ">=3.0.0 <4.0.0"` y `flutter: ">=3.10.0"`).
  - Modernización del entorno nativo Android en la app de demostración (`example/`): Gradle Wrapper actualizado a **9.5.0**, Android Gradle Plugin (AGP) a **9.3.1** y Kotlin Android a **2.4.20**.
  - Cumplimiento de directivas de análisis estático con `flutter_lints: ^6.0.0` y configuración de reglas modernas de linter.
  - Normalización de la directiva de exportación en la librería principal (`library;`).
* **Actualización del Catálogo Centralizado y App de Ejemplo**:
  - Total elevado a **93 iconos vectoriales nativos** (21 categorías de industria) y **35 animaciones fluidas**.
  - Pantallas de demostración en `example/lib/main.dart` actualizadas con las nuevas categorías interactivas de Negocios y Préstamos.

## 1.1.2

* **Cumplimiento y Calidad en pub.dev (Puntaje Máximo)**:
  - Corrección de formato y eliminación de enlaces locales en el historial de cambios para cumplir estrictamente con las políticas de enlaces seguros de `pub.dev`.
  - Actualización de las referencias de instalación y dependencias en la documentación.

## 1.1.1

* **Mejora Mayor de DX: Clases Padre Centralizadas con Autocompletado IDE (`NativeIcons` y `NativeAnimations`)**:
  - Introducción de la clase padre **`NativeIcons`** (`lib/src/icons/native_icons.dart`): permite autocompletado nativo en el IDE (IntelliSense) mediante `NativeIcons.nombre(...)` para acceder a los **83 iconos vectoriales**.
  - Introducción de la clase padre **`NativeAnimations`** (`lib/src/animations/native_animations.dart`): permite autocompletado en el IDE mediante `NativeAnimations.nombre(...)` para acceder a las **32 animaciones nativas (60–120 FPS)**.
* **Estandarización de Parámetros Opcionales de Color (`color` y `secondaryColor`)**:
  - Todos los 83 métodos de `NativeIcons` y las 32 animaciones de `NativeAnimations` aceptan `size`, `color` (primario) y `secondaryColor` (secundario/acento) como parámetros opcionales con valores predeterminados implícitos.
* **Diseño Bi-Tonal Inteligente & Adaptabilidad ThemeData**:
  - **Modo Claro (`Brightness.light`)**: Combinación bi-tonal de colores vivos y agradables por defecto (`primary` + `secondary`/`tertiary` o acentos de dominio).
  - **Modo Oscuro (`Brightness.dark`)**: Conmutación automática a acabado plano de alto contraste (`onSurface` y `primary`).
  - **100% Retrocompatible**: Se mantiene el soporte completo para instanciar directamente los widgets de clases individuales (`BrainAiIcon`, `FirebaseIcon`, `NativeCloudSync`, etc.).
* **Actualización de la App de Ejemplo y Documentación Bilingüe**:
  - App de ejemplo (`example/lib/main.dart`) actualizada con ejemplos de `NativeIcons` y `NativeAnimations`.
  - Documentación bilingüe en `doc/es/` y `doc/en/` actualizada.

## 1.1.0

* **Gran Expansión de Iconos Vectoriales Nativos (83 Iconos Total / 19 Categorías)**:
  - **17 Nuevos Iconos Vectoriales Nativos** repartidos en 5 nuevas categorías estratégicas de industria:
    - 🤖 **IA & GenAI (`ai`)**: `BrainAiIcon`, `BotMessageIcon`, `WandMagicIcon`, `CpuChipIcon`.
    - 🔒 **Biometría & Seguridad (`security`)**: `FingerprintScanIcon`, `FaceIdIcon`, `KeyholeLockIcon`.
    - 🏠 **Domótica & Smart Home (`smarthome`)**: `SmartLockIcon`, `LightBulbSmartIcon`, `ThermometerSmartIcon`, `SolarPanelIcon`.
    - 🏋️ **Fitness, Salud & Deportes (`fitness`)**: `DumbbellIcon`, `FlameKcalIcon`, `WaterDropIcon`, `TrophyAwardIcon`.
    - 📦 **Logística, Envíos & GPS (`logistics`)**: `PackageBoxIcon`, `QrScannerIcon`, `LocationRadarIcon`.
* **Nuevas Animaciones Nativas Ultra Fluidas (32 Animaciones Total)**:
  - **8 Nuevas Animaciones a 60–120 FPS**: `NativeAiThinkingOrbit`, `NativeTypingIndicator`, `NativeFingerprintScan`, `NativeCreditCardNfc`, `NativeWaterWaveFill`, `NativeTruckMoving`, `NativeRadarPin`, `NativeRingProgress`.

## 1.0.2

* **Reestructuración de Documentación Bilingüe y Validación de URLs**:
  - Reorganización completa de la documentación bilingüe en el directorio `doc/` (`doc/es/` y `doc/en/`) con guías individuales para `vector_icons.md`, `native_animations.md` y `performance_and_architecture.md`.
  - Estructuración de portada principal alineada con los estándares oficiales de Flutter.
  - Corrección en `.gitignore` para permitir el rastreo e inclusión del directorio `doc/` en el paquete publicado.
  - Verificación y validación de URLs públicas del repositorio en GitHub (`Juancito1984/flutter_native_ui`).

## 1.0.1

* **Actualización de Enlaces, Documentación y Nombre Oficial**:
  - Nombre oficial publicado en pub.dev: `flutter_native_ui_nyk`.
  - Actualización de las URLs oficiales del repositorio GitHub (`Juancito1984/flutter_native_ui`), Homepage e Issue Tracker.
  - Enlaces de patrocinio refinados para PayPal y Patreon.

## 1.0.0

* **Primer Lanzamiento Mayor Oficial Estable en pub.dev**:
  - **66 Iconos Vectoriales Nativos** distribuidos en 14 categorías industriales.
  - **24 Animaciones Nativas Ultra Fluidas (60-120 FPS)**.
  - Sección oficial de patrocinio y donaciones voluntarias (`funding:` en `pubspec.yaml` para PayPal y Patreon).
  - 100% libre de dependencias externas.
  - Aislamiento de renderizado en GPU con `RepaintBoundary` y matriz de gradientes acotada en todas las animaciones.

## 0.0.1

* Desarrollo inicial de `flutter_native_ui_nyk`.
