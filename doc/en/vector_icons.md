# 🎯 Native Vector Icons Guide

The **`flutter_native_ui_nyk`** package features **215 native vector icons** drawn programmatically via `CustomPainter`. By eliminating external SVG files and custom icon fonts, they deliver **zero runtime parsing overhead**, minimal app footprint, and perfect clarity at any display scale.

---

## ⚙️ Standard Icon Parameters

All vector icons accept the following standard parameters:

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| **`size`** | `double` | `24.0` | Square width and height of the icon container in logical pixels. |
| **`color`** | `Color?` | `null` | Primary stroke or fill color (for monochromatic/adaptive icons). Defaults to active theme context if null. |
| **`secondaryColor`** | `Color?` | `null` | Accent secondary color for bi-tonal finishes. |
| **`semanticLabel`** | `String?` | `null` | Optional descriptive label available on both `NativeIcons.name(...)` and every individual `*Icon` widget for screen readers (`Semantics`). |

---

## 📂 Complete Category Catalog (215 Icons / 26 Categories)

### 1. 👥 Business, Branches, Clients & POS/QR Payments (`business`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| 📇 | `ClientDirectoryIcon` | `NativeIcons.clientDirectory(...)` | Client card directory with avatar and info lines. |
| 📞 | `PhoneCallContactIcon` | `NativeIcons.phoneCallContact(...)` | Phone handset with active outgoing call sound waves. |
| 🛠️ | `WorkOrderToolIcon` | `NativeIcons.workOrderTool(...)` | Work order clipboard with technician wrench. |
| 🧾 | `ReceiptBillIcon` | `NativeIcons.receiptBill(...)` | Receipt or billing slip with jagged bottom edge. |
| ⚠️ | `DebtAlertBadgeIcon` | `NativeIcons.debtAlertBadge(...)` | Banknote with overdue debt warning badge. |
| 🏪 | `StoreBranchIcon` | `NativeIcons.storeBranch(...)` | Physical store or branch with striped awning. |
| 🧮 | `CashRegisterIcon` | `NativeIcons.cashRegister(...)` | Point-of-sale (POS) cash register terminal. |
| 📱 | `QrPaymentIcon` | `NativeIcons.qrPayment(...)` | QR code with currency payment badge (`$`). |
| 💵 | `CashPaymentIcon` | `NativeIcons.cashPayment(...)` | Banknote and stacked coin cash payment icon. |
| 🖨️ | `ThermalPrinterIcon` | `NativeIcons.thermalPrinter(...)` | POS thermal receipt printer with emerging ticket. |
| 🛡️ | `RoleUserShieldIcon` | `NativeIcons.roleUserShield(...)` | User profile with admin role & permissions shield. |
| 📄 | `ExportReportPdfIcon` | `NativeIcons.exportReportPdf(...)` | Report document with bar chart and export arrow. |

### 2. 🔧 Microsoldering & Electronics Repair (`repair`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| 🔥 | `SolderingIronIcon` | `NativeIcons.solderingIron(...)` | Precision soldering iron with glowing thermal tip. |
| 🔬 | `MicroscopeLabIcon` | `NativeIcons.microscopeLab(...)` | Lab optical microscope with PCB inspection stage. |
| 🟩 | `CircuitBoardPcbIcon` | `NativeIcons.circuitBoardPcb(...)` | Printed circuit board (PCB) with traces, pads & SMD chip. |
| 📱 | `SmartphoneRepairIcon` | `NativeIcons.smartphoneRepair(...)` | Smartphone device with technician repair wrench. |
| 📋 | `DiagnosticChecklistIcon` | `NativeIcons.diagnosticChecklist(...)` | Technical diagnostic checklist clipboard. |
| 🏅 | `WarrantySealIcon` | `NativeIcons.warrantySeal(...)` | Technical warranty rosette seal with ribbons & check. |
| 📦 | `SparePartsBoxIcon` | `NativeIcons.sparePartsBox(...)` | Spare parts organizer box with replacement gear. |

### 3. 💰 Loans Control & Microfinance (`loans`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| 💵 | `LoanHandMoneyIcon` | `NativeIcons.loanHandMoney(...)` | Hand giving/receiving loan cash capital. |
| 📅 | `CalendarSchedulePayIcon` | `NativeIcons.calendarSchedulePay(...)` | Payment installment calendar schedule with checkmark. |
| 📝 | `PromissoryNoteIcon` | `NativeIcons.promissoryNote(...)` | Promissory note contract paper with borrower signature. |
| 🧮 | `LoanCalculatorIcon` | `NativeIcons.loanCalculator(...)` | Interest, installment, and amortization calculator. |
| 🏠 | `CollateralAssetIcon` | `NativeIcons.collateralAsset(...)` | Property asset / pledge collateral with lock badge. |
| ⏰ | `OverdueClockAlertIcon` | `NativeIcons.overdueClockAlert(...)` | Overdue installment clock with alert badge (`!`). |
| ％ | `InterestRateBadgeIcon` | `NativeIcons.interestRateBadge(...)` | Octagonal interest percentage rate (`%`) badge. |
| 🧭 | `CreditScoreGaugeIcon` | `NativeIcons.creditScoreGauge(...)` | Semicircular credit score rating gauge. |
| 🪪 | `IdCardKycIcon` | `NativeIcons.idCardKyc(...)` | Client identity card with verified KYC badge. |
| 🗺️ | `CollectorRouteIcon` | `NativeIcons.collectorRoute(...)` | Daily debt collector route connecting stops & destination. |
| 🔐 | `VaultCapitalIcon` | `NativeIcons.vaultCapital(...)` | Capital safe / financial vault with combination dial. |

### 4. 🤖 AI & GenAI (`ai`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🧠 | `BrainAiIcon` | Brain with neural network node connections. |
| 🤖 | `BotMessageIcon` | AI chatbot robot head icon. |
| 🪄 | `WandMagicIcon` | AI prompt & generative magic wand. |
| 🔲 | `CpuChipIcon` | CPU processor / AI NPU chip icon. |
| 🎙️ | `AiVoiceMicIcon` | AI voice input microphone with sparkle accent. |
| 🔎 | `AiSearchSparkleIcon` | AI semantic search magnifying glass with sparkle. |
| ✳️ | `OpenAiIcon` | Official OpenAI interlocking hexagonal blossom icon. |
| ✴️ | `ClaudeAiIcon` | Official Claude AI terracotta starburst (`#D97757`). |
| ✦ | `GeminiSparkIcon` | Official Gemini Spark 4-point concave gradient star. |
| 🤖 | `AiAgentIcon` | Autonomous AI agent core with orbital nodes. |
| >_ | `PromptTerminalIcon` | AI prompt terminal window with generative sparkle. |
| 🖼️ | `ImageGenerateAiIcon` | AI image generation frame with mountain & sparkle. |
| </> | `CodeAssistAiIcon` | AI code assistant brackets (`</>`) with sparkle. |
| 📄 | `DocumentSummaryAiIcon` | AI document summarization sheet with sparkle. |

### 5. 🔒 Biometrics & Security (`security`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 👆 | `FingerprintScanIcon` | Fingerprint scan icon. |
| 👤 | `FaceIdIcon` | Facial recognition / Face ID icon. |
| 🔑 | `KeyholeLockIcon` | Lock with keyhole icon. |
| 🗝️ | `PasskeyIcon` | Passwordless FIDO2 / WebAuthn Passkey authentication. |

### 6. 🏠 Smart Home & IoT (`smarthome`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🔓 | `SmartLockIcon` | Smart lock with wireless signal. |
| 💡 | `LightBulbSmartIcon` | Smart home light bulb icon. |
| 🌡️ | `ThermometerSmartIcon` | Smart digital thermostat icon. |
| ☀️ | `SolarPanelIcon` | Solar panel clean energy icon. |

### 7. 🏋️ Health, Fitness & Sports (`fitness`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🏋️ | `DumbbellIcon` | Gym dumbbell weights icon. |
| 🔥 | `FlameKcalIcon` | Burned calories flame icon. |
| 💧 | `WaterDropIcon` | Water hydration drop icon. |
| 🏆 | `TrophyAwardIcon` | Victory trophy cup icon. |
| 🌙 | `SleepMoonIcon` | Crescent moon and stars sleep tracking icon. |
| 👟 | `StepsWalkIcon` | Walking steps and daily activity footprints. |
| 🍎 | `NutritionAppleIcon` | Healthy nutrition apple with leaf. |

### 8. 📦 Logistics, Shipping & GPS (`logistics`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 📦 | `PackageBoxIcon` | Package shipping box icon. |
| 📷 | `QrScannerIcon` | QR code scanner frame icon. |
| 📍 | `LocationRadarIcon` | Map pin location radar icon. |

### 9. 🔥 Firebase & Cloud (`cloud`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🔥 | `FirebaseIcon` | Official 3-color Firebase flame. |
| 🗄️ | `FirestoreIcon` | Official Cloud Firestore logo. |
| 🔑 | `FirebaseAuthIcon` | Firebase User Authentication icon. |
| ☁️ | `CloudStorageIcon` | Cloud Storage icon. |
| 🚫 | `DatabaseDisabledIcon` | Disabled / Offline database icon. |
| ✅ | `CloudOfflineSavedIcon` | Cloud synced with local offline-ready copy badge. |

### 10. 📱 Social Media & Auth (`social`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🌐 | `GoogleIcon` | Official multicolor Google 'G' logo. |
| 👍 | `FacebookIcon` | Official Facebook logo. |
| 🍎 | `AppleIcon` | Official vector Apple logo. |
| 🐙 | `GitHubIcon` | GitHub Octocat / logo. |
| 📸 | `InstagramIcon` | Instagram camera icon with gradient accent. |
| 𝕏 | `TwitterXIcon` | Official X / Twitter logo. |
| 💼 | `LinkedInIcon` | Official LinkedIn logo. |
| 🎵 | `TikTokIcon` | Official TikTok musical note logo. |
| 💬 | `WhatsAppIcon` | Official WhatsApp chat bubble icon. |
| ▶️ | `YouTubeIcon` | Official YouTube play button logo. |

### 11. 💳 Payment Gateways (`payments`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 💳 | `VisaIcon` | Official Visa logo. |
| 💳 | `MastercardIcon` | Official Mastercard intersecting spheres logo. |
| 🅿️ | `PayPalIcon` | Official PayPal logo. |
|  | `ApplePayIcon` | Theme-adaptive Apple Pay pill badge. |
| 🇬 | `GooglePayIcon` | Official 4-color Google Pay pill badge. |
| 🟣 | `StripeIcon` | Official Stripe rounded emblem. |
| 🟢 | `WiseIcon` | Official Wise bright green fast-flag badge. |
| Ⓡ | `RevolutIcon` | Theme-adaptive official Revolut geometric R emblem. |
| 🟪 | `ZelleIcon` | Official Zelle purple payment badge. |

### 12. ✦ System & UI (`system`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| ✨ | `SparklesIcon` | AI / Magic Sparkles icon. |
| 🛡️ | `ShieldCheckIcon` | Verified security shield icon. |
| 🌓 | `ThemeSunMoonIcon` | Light / Dark theme toggle sun & moon icon. |
| 🌐 | `LanguageGlobeIcon` | Internationalization / language globe icon. |
| 📵 | `WifiOfflineIcon` | Slashed Wi-Fi offline indicator icon. |
| 🔔 | `BellNotificationIcon` | Notification bell with active dot badge. |
| 🎛️ | `FilterSlidersIcon` | Horizontal filter slider bars icon. |
| ✅ | `VerifiedBadgeIcon` | Scalloped rosette verified account badge. |
| 👑 | `CrownProIcon` | Pro / Premium subscription crown icon. |
| 📋 | `CopyClipboardIcon` | Overlapping sheets copy-to-clipboard icon. |
| 🔗 | `ShareNodesIcon` | Connected share network nodes icon. |
| 📊 | `ExportExcelCsvIcon` | Spreadsheet grid with export arrow for CSV/Excel. |

### 13. 🏗️ Engineering & Construction (`engineering`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 👷 | `HardhatWorkerIcon` | Construction hardhat icon. |
| 👥 | `WorkCrewIcon` | Engineering work crew icon. |
| 🚜 | `ExcavatorIcon` | Heavy machinery excavator icon. |
| 🚛 | `DumpTruckIcon` | Construction dump truck icon. |
| 🚜 | `TractorIcon` | Agricultural / industrial tractor icon. |
| 🛠️ | `EngineeringToolsIcon` | Crossed engineering tools icon. |

### 14. 🎵 Music, Worship Chords & Controls (`music`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🎼 | `MusicSheetIcon` | Music sheet notation icon. |
| 🎸 | `MusicChordsIcon` | Musical chords & notes icon. |
| ▶️ | `PlayControlIcon` | Media play button icon. |
| ⏸️ | `PauseControlIcon` | Media pause button icon. |
| ⏹️ | `StopControlIcon` | Media stop button icon. |
| 🎸 | `GuitarAcousticIcon` | Acoustic guitar for worship and chord sheets. |
| 🎹 | `PianoKeysIcon` | Piano / synthesizer keyboard icon. |
| 🎤 | `MicrophoneStageIcon` | Vocal stage microphone icon. |
| ⏱️ | `MetronomeBeatIcon` | Musical tempo (BPM) metronome icon. |
| ↕️ | `TransposePitchIcon` | Musical key / semitone pitch transpose icon. |
| 📃 | `SetlistQueueIcon` | Song setlist / worship queue icon. |
| 🗜️ | `CapoClipIcon` | Guitar capo clip on fretboard icon. |
| 🎼 | `MusicStandPresentationIcon` | Sheet music stand & live stage presentation mode. |

### 15. ⚽ Sports & Football Championships (`football`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| ⚽ | `SoccerBallIcon` | Classic soccer ball icon. |
| 🏃 | `SoccerPlayerIcon` | Soccer player silhouette icon. |
| 👥 | `SoccerTeamIcon` | Soccer team lineup icon. |
| 🟨 | `YellowCardIcon` | Official yellow card icon. |
| 🟥 | `RedCardIcon` | Official red card ejection icon. |
| 🟨🟥 | `RefereeCardIcon` | Referee cards icon. |
| 📢 | `RefereeWhistleIcon` | Referee whistle icon. |
| 📅 | `MatchCalendarIcon` | Match schedule calendar icon. |
| 🏆 | `TournamentBracketIcon` | Knockout tournament bracket tree icon. |
| 🥇 | `StandingsPodiumIcon` | Standings podium (1st, 2nd & 3rd place) with star. |
| 📟 | `ScoreboardLiveIcon` | Live sports scoreboard with LIVE header. |
| 🏟️ | `SoccerFieldIcon` | Top-down football pitch with penalty areas. |
| 🥅 | `GoalNetIcon` | Football goal net with ball scoring. |
| 🔄 | `PlayerSubstitutionIcon` | Player substitution in/out arrows icon. |
| ⏱️ | `MatchStopwatchIcon` | Match regulation & stoppage time stopwatch. |
| 🛡️ | `ClubCrestIcon` | Heraldic football club crest with championship star. |

### 16. 💊 Pharmacy & Healthcare (`pharmacy`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 💊 | `PillIcon` | Medical capsule / pill icon. |
| 💉 | `SyringeIcon` | Medical syringe icon. |
| 🩺 | `StethoscopeIcon` | Stethoscope icon. |
| 🧰 | `FirstAidKitIcon` | First aid kit box icon. |
| 🏥 | `HospitalBuildingIcon` | Hospital building icon. |
| 🍾 | `MedicineBottleIcon` | Medicine bottle icon. |
| 💓 | `EcgHeartIcon` | Heart with ECG electrocardiogram pulse waveform. |
| 📹 | `DoctorVideoCallIcon` | Telemedicine doctor video consultation icon. |
| 🚑 | `AmbulanceIcon` | Emergency medical ambulance icon. |

### 17. 🛒 E-Commerce (`ecommerce`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🛍️ | `ShoppingBagIcon` | Shopping bag icon. |
| 🛒 | `ShoppingCartIcon` | Shopping cart icon. |
| 🏷️ | `TagDiscountIcon` | Discount tag icon. |
| 🚚 | `DeliveryTruckIcon` | Delivery shipping truck icon. |
| 📊 | `BarcodeQrIcon` | Barcode & QR code icon. |

### 18. 🍔 Gastronomy & Food (`food`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🍽️ | `RestaurantPlateIcon` | Restaurant plate & cutlery icon. |
| 🍔 | `BurgerPizzaIcon` | Fast food (burger/pizza) icon. |
| ☕ | `CoffeeCupIcon` | Coffee cup icon. |
| 🛵 | `DeliveryMotorcycleIcon` | Food delivery motorcycle icon. |
| 👨‍🍳 | `ChefHatIcon` | Chef hat icon. |

### 19. 💼 Finance (`finance`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 👛 | `WalletIcon` | Digital/physical wallet icon. |
| 🐖 | `PiggyBankIcon` | Savings piggy bank icon. |
| ₿ | `BitcoinCryptoIcon` | Bitcoin / Crypto coin icon. |
| 📈 | `TrendingChartIcon` | Trending upward financial chart icon. |
| 🏦 | `BankBuildingIcon` | Bank building icon. |

### 20. ✈️ Travel & Tourism (`travel`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| ✈️ | `AirplaneIcon` | Commercial airplane icon. |
| 🧳 | `SuitcaseIcon` | Travel suitcase icon. |
| 📍 | `MapPinIcon` | Map pin location icon. |
| 🧭 | `CompassIcon` | Navigation compass icon. |
| 🏨 | `HotelBedIcon` | Hotel bed icon. |

### 21. 🎓 Education (`education`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🎓 | `GraduationCapIcon` | Graduation cap icon. |
| 📖 | `BookOpenIcon` | Open book icon. |
| 📜 | `CertificateAwardIcon` | Award certificate / diploma icon. |
| 💡 | `IdeaBulbIcon` | Idea / knowledge light bulb icon. |

### 22. 🚗 Automotive (`automotive`)
| Icon | Dart Class | Description |
| :--- | :--- | :--- |
| 🚗 | `CarIcon` | Passenger car icon. |
| ⛽ | `FuelGasIcon` | Gas station pump icon. |
| ⏱️ | `SpeedometerIcon` | Speedometer gauge icon. |
| 🔑 | `CarKeyIcon` | Car key icon. |

### 23. 🪙 Payment Cryptocurrencies (`crypto`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| ₿ | `BitcoinIcon` | `NativeIcons.bitcoin(...)` | Official Bitcoin (BTC) circular vector icon. |
| ₮ | `TetherUsdtIcon` | `NativeIcons.tetherUsdt(...)` | Official Tether (USDT) emerald circular vector icon. |
| 💲 | `UsdcIcon` | `NativeIcons.usdc(...)` | Official USD Coin (USDC) blue circular vector icon. |
| ◆ | `EthereumIcon` | `NativeIcons.ethereum(...)` | Official Ethereum (ETH) multi-faceted diamond icon. |
| ≋ | `SolanaIcon` | `NativeIcons.solana(...)` | Official Solana (SOL) dark circular gradient bars icon. |
| ⬡ | `BinanceIcon` | `NativeIcons.binance(...)` | Official BNB (BNB Chain) golden circular hexagon icon. |
| ⟁ | `TronTrxIcon` | `NativeIcons.tronTrx(...)` | Official TRON (TRX) crimson circular vector icon. |
| Ł | `LitecoinIcon` | `NativeIcons.litecoin(...)` | Official Litecoin (LTC) blue circular vector icon. |

### 24. 🌎 Digital Wallets — Bolivia & LatAm (`wallets`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| 💜 | `YapeBoliviaIcon` | `NativeIcons.yapeBolivia(...)` | Official Yape Bolivia (BCP) vector icon with tricolor tab & `Bs` bubble. |
| 💙 | `TigoMoneyIcon` | `NativeIcons.tigoMoney(...)` | Official Tigo Money Bolivia vector icon. |
| 🟣 | `YoloPagoIcon` | `NativeIcons.yoloPago(...)` | Official Yolo Pago (Banco Ganadero) vector icon. |
| 🟠 | `AltokeIcon` | `NativeIcons.altoke(...)` | Official altoke (BancoSol) vector icon. |
| 🟢 | `YastaIcon` | `NativeIcons.yasta(...)` | Official Yasta (Banco Unión) vector icon. |
| 💚 | `BilleBnbIcon` | `NativeIcons.billeBnb(...)` | Official Bille BNB (Banco Nacional de Bolivia) vector icon. |
| ⚜️ | `KoinBmscIcon` | `NativeIcons.koinBmsc(...)` | Official Koin (Banco Mercantil Santa Cruz) vector icon. |
| 📡 | `MovilinkIcon` | `NativeIcons.movilink(...)` | Official Movilink (Linkser) contactless wallet icon. |
| 🟪 | `TakenosIcon` | `NativeIcons.takenos(...)` | Official Takenos digital wallet icon. |
| 〰️ | `MeruIcon` | `NativeIcons.meru(...)` | Official Meru digital wallet icon. |
| 🔴 | `RedotPayIcon` | `NativeIcons.redotPay(...)` | Official RedotPay crypto card & wallet icon. |
| 💠 | `PixIcon` | `NativeIcons.pix(...)` | Official Pix Brazil instant payment diamond emblem. |
| 🤝 | `MercadoPagoIcon` | `NativeIcons.mercadoPago(...)` | Official Mercado Pago wallet icon. |
| 💜 | `NubankIcon` | `NativeIcons.nubank(...)` | Official Nubank violet badge icon. |
| 🟪 | `NequiIcon` | `NativeIcons.nequi(...)` | Official Nequi Colombia digital wallet icon. |
| 🔵 | `PseIcon` | `NativeIcons.pse(...)` | Official PSE Colombia payment icon. |
| 🩵 | `PlinIcon` | `NativeIcons.plin(...)` | Official Plin Peru instant transfer icon. |
| 💜 | `YapePeruIcon` | `NativeIcons.yapePeru(...)` | Official Yape Peru (BCP) icon with `S/` bubble. |
| 💚 | `ModoIcon` | `NativeIcons.modo(...)` | Official MODO Argentina wallet icon. |
| 🔷 | `UalaIcon` | `NativeIcons.uala(...)` | Official Ualá digital banking icon. |
| 🔴 | `OxxoPayIcon` | `NativeIcons.oxxoPay(...)` | Official OXXO Pay Mexico cash-to-digital payment icon. |

### 25. 💻 Development, Backend & DevOps (`dev`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| ⚡ | `SupabaseIcon` | `NativeIcons.supabase(...)` | Official dual-tone emerald Supabase bolt logo. |
| ☁️ | `AwsIcon` | `NativeIcons.aws(...)` | Official AWS cloud & `#FF9900` smile arrow icon. |
| 🌈 | `GoogleCloudIcon` | `NativeIcons.googleCloud(...)` | Official 4-color Google Cloud Platform icon. |
| 🐳 | `DockerIcon` | `NativeIcons.docker(...)` | Official Docker whale with stacked containers. |
| 🌿 | `GitBranchIcon` | `NativeIcons.gitBranch(...)` | Git version control branch & commit nodes icon. |
| 🔌 | `ApiWebhookIcon` | `NativeIcons.apiWebhook(...)` | Interlocking 3-node API / webhook icon. |
| 🐘 | `PostgresDbIcon` | `NativeIcons.postgresDb(...)` | PostgreSQL relational database icon. |
| 🪶 | `SqliteDbIcon` | `NativeIcons.sqliteDb(...)` | Embedded local SQLite database with quill icon. |
| 📲 | `PushNotificationIcon` | `NativeIcons.pushNotification(...)` | Mobile push notification alert badge icon. |
| 💙 | `FlutterLogoIcon` | `NativeIcons.flutterLogo(...)` | Official 3-facet Flutter chevron logo. |

### 26. 🏠 Real Estate & Services (`realestate`)
| Icon | Dart Class | NativeIcons Method | Description |
| :--- | :--- | :--- | :--- |
| 🔑 | `HouseKeyIcon` | `NativeIcons.houseKey(...)` | Pitched-roof house with handover key inside. |
| 🏢 | `ApartmentBuildingIcon` | `NativeIcons.apartmentBuilding(...)` | Residential apartment tower / condominium icon. |
| 📐 | `BlueprintPlanIcon` | `NativeIcons.blueprintPlan(...)` | Architectural floor plan blueprint icon. |
| ⭐ | `StarRatingIcon` | `NativeIcons.starRating(...)` | 5-point rating & review star icon. |
| 🎧 | `SupportHeadsetIcon` | `NativeIcons.supportHeadset(...)` | Customer support headset with microphone boom. |

---

## 💻 Code Snippets

```dart
import 'package:material_ui/material_ui.dart'; // or package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

// 1. AI Brain Icon with accessibility label
final aiBrain = NativeIcons.brainAi(
  size: 48,
  semanticLabel: 'Artificial Intelligence',
);

// 2. Fingerprint Scan Icon
const fingerprint = FingerprintScanIcon(size: 32);

// 3. Smart Lock in ListTile
ListTile(
  leading: const SmartLockIcon(size: 32),
  title: const Text('Smart Lock'),
  subtitle: const Text('Connected via WiFi'),
);
```
