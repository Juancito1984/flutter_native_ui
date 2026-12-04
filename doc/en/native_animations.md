# ⚡ Native Animations Guide (60–120 FPS)

The **63 native animations** in **`flutter_native_ui_nyk`** are powered by `AnimationController` and `CustomPainter` with **0 widget rebuilds per frame**. Every animation is wrapped in a `RepaintBoundary` widget to guarantee smooth 60–120 FPS rendering.

---

## ⚙️ Standard Animation Parameters

Most animation widgets accept the following configurable parameters:

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| **`size`** | `double` | Variable (`48.0` to `64.0`) | Square dimension (width and height) of the animation. |
| **`duration`** | `Duration` | `Duration(milliseconds: 1500)` | Full cycle loop duration of the animation (dynamically updatable via `didUpdateWidget`). |
| **`animate`** | `bool` | `true` | Dynamically pause or resume playback (ideal for saving battery/GPU when off-screen). |
| **`repeat`** | `bool` | `true` (`false` on one-shot) | Loops continuously when `true`, or plays once and stops when `false`. |
| **`onCompleted`** | `VoidCallback?` | `null` | Callback invoked when a one-shot playback (`repeat: false`) finishes. |
| **`progress`** | `double?` | `null` | Determinate progress (`0.0`–`1.0`) supported on `NativeRingProgress`, `NativeWaterWaveFill`, and `NativeLoanProgressArc`. |
| **`color`** | `Color?` | `null` | Primary animation color (if applicable). |
| **`semanticLabel`** | `String?` | `null` | Optional descriptive label for screen readers (`Semantics`). |

> **Reduced-motion accessibility:** All animations automatically respect `MediaQuery.disableAnimationsOf(context)`, pausing continuous motion and rendering a clean static frame whenever reduced motion is enabled on the device.

---

## 🎭 Catalog of All 63 Native Animations

### 1. 💼 Business, Collections, QR Payments & Loans (`business` / `loans`)

- **`NativeCashPaymentFlow`** (`NativeAnimations.cashPaymentFlow`): Smooth bill payment cash flow entering a wallet/register upon completing an installment or transaction.
- **`NativeQrPaymentScan`** (`NativeAnimations.qrPaymentScan`): QR viewfinder with animated horizontal laser scanner for checkout and validation.
- **`NativeReceiptPrint`** (`NativeAnimations.receiptPrint`): POS thermal printer feeding a zig-zag receipt with blinking status LED.
- **`NativeLoanProgressArc`** (`NativeAnimations.loanProgressArc`): Circular animated progress arc showing loan amortization and settled balances.
- **`NativePaidStampAnimation`** (`NativeAnimations.paidStamp`): High-impact visual rubber stamp dropping and stamping "PAID" for completed loans or paid invoices.
- **`NativeOverdueAlertPulse`** (`NativeAnimations.overdueAlertPulse`): Overdue clock with subtle alert shake and pulsing red delinquency wave.
- **`NativeCapitalGrowth`** (`NativeAnimations.capitalGrowth`): Staggered rising capital columns topped by an ascending yield trend arrow.

### 2. 🔧 Microsoldering & Electronics Repair (`repair`)

- **`NativeSolderingHeat`** (`NativeAnimations.solderingHeat`): Soldering iron tip touching a PCB pad with incandescent heat glow and rising flux wisps.
- **`NativeDiagnosticScan`** (`NativeAnimations.diagnosticScan`): Horizontal diagnostic beam scanning a PCB and lighting up test nodes dynamically.

### 3. 🤖 AI & Chatbots (`ai`)

- **`NativeAiThinkingOrbit`**: Central sphere with electron particles orbiting while AI generates a response.
- **`NativeTypingIndicator`**: Three dots bouncing vertically ("Typing...").
- **`NativeVoiceWaveform`** (`NativeAnimations.voiceWaveform`): Smooth 7-bar voice waveform accepting optional `amplitude` (`0.0`–`1.0`) for live mic input.
- **`NativeAiSparkleReveal`** (`NativeAnimations.aiSparkleReveal`): Breathing generative AI star with orbiting twinkling micro-sparkles.

### 4. 🔒 Security & Biometrics (`security`)

- **`NativeFingerprintScan`**: Fingerprint with animated laser beam scanning up and down.
- **`NativeFaceIdScan`** (`NativeAnimations.faceIdScan`): Face ID biometric corner brackets with sweeping vertical laser beam.
- **`NativeShieldVerify`** (`NativeAnimations.shieldVerify`): Security/KYC shield drawing its outline and checkmark (`repeat: false` by default).
- **`NativeOtpPulse`** (`NativeAnimations.otpPulse`): 4 OTP/2FA input boxes activating sequentially with blinking cursor.

### 5. 💳 Finance & Payments (`finance`)

- **`NativeCreditCardNfc`**: Credit card transmitting contactless (NFC) signal waves.
- **`NativeCryptoChartUp`**: Real-time drawing crypto candlestick / trend chart.
- **`NativeTransferArrows`** (`NativeAnimations.transferArrows`): Dual opposite horizontal P2P arrows with moving transfer particles.

### 6. 🏋️ Health & Fitness (`fitness`)

- **`NativeWaterWaveFill`**: Water drop filling with animated liquid waves.

### 7. 📦 Logistics & Shipping (`logistics`)

- **`NativeTruckMoving`**: Shipping truck moving with spinning wheels and motion wind.
- **`NativeRadarPin`**: Map pin emitting GPS radar search pulses.

### 8. 🔥 Firebase & Cloud (`cloud`)

- **`NativeCloudSync`**: Cloud with continuous rotating arrows.
- **`NativeDataUpload`**: Cloud with animated upward upload arrow.
- **`NativeDataDownload`**: Cloud with animated downward download arrow.
- **`NativeDatabaseOffline`**: Database with pulsing offline alert state.
- **`NativeCloudSyncSuccess`** (`NativeAnimations.cloudSyncSuccess`): Cloud with live checkmark stroke drawing and completion ripple.
- **`NativeNoInternetPulse`** (`NativeAnimations.noInternetPulse`): Slashed Wi-Fi offline signal with subtle pulsing alert dot.

### 9. 🌀 Loaders & Spinners (`loaders`)

- **`NativeLoadingSpinner`**: Lightweight native circular loading spinner.
- **`NativePulsingHeart`**: Heart with continuous rhythmic heartbeat pulse.
- **`NativePulseRipple`**: Radial concentric wave pulse ripples.
- **`NativeBouncingDots`**: Three dots bouncing in harmonious sequence.

### 10. ✅ Feedback (`feedback`)

- **`NativeSuccessCheckmark`**: Success checkmark with live path drawing animation.
- **`NativeErrorCross`**: Error cross with corner-to-corner stroke drawing.
- **`NativeWaveBars`**: Oscillating audio / voice wave bars.
- **`NativeConfettiBurst`** (`NativeAnimations.confettiBurst`): Multicolor confetti explosion for goals, championships, completed payments, and achievements.
- **`NativeStarBurst`** (`NativeAnimations.starBurst`): Elastic star pop with expanding ring and 8 radial sparkles (`repeat: false` by default).
- **`NativeBookmarkPop`** (`NativeAnimations.bookmarkPop`): Bookmark ribbon filling with elastic bounce and sparkle burst (`repeat: false` by default).
- **`NativeWarningPulse`** (`NativeAnimations.warningPulse`): Rounded warning triangle with pulsing outer alert halo.

### 11. ✨ Advanced UI (`ui`)

- **`NativeShimmerButton`**: Interactive button with continuous metallic light shimmer.
- **`NativePulseBadge`**: Notification badge with radiant halo glow.
- **`NativeSkeletonShimmer`**: Skeleton loading block with moving gradient.
- **`NativeRingProgress`**: Circular progress ring with gradient (supports determinate `progress` mode).
- **`NativeLiveBroadcastDot`** (`NativeAnimations.liveBroadcastDot`): Live status indicator with expanding concentric broadcast waves.
- **`NativeEmptyStateFloat`** (`NativeAnimations.emptyStateFloat`): Gently floating open box with reactive shadow and sparkles for empty lists and searches.
- **`NativeBellRing`** (`NativeAnimations.bellRing`): Swinging notification bell with lagged clapper and pulsing badge dot.
- **`NativeLockUnlock`** (`NativeAnimations.lockUnlock`): Lock shackle lifting and swinging open (`repeat: false` by default).
- **`NativeCopyCheck`** (`NativeAnimations.copyCheck`): Clipboard morphing into a drawn checkmark confirmation (`repeat: false` by default).
- **`NativeThemeSunMoon`** (`NativeAnimations.themeSunMoon`): Smooth morph between rotating sun with rays and crescent moon with stars.
- **`NativeMaintenanceGears`** (`NativeAnimations.maintenanceGears`): Two interlocking toothed gears rotating in opposite directions.

### 12. 🎭 Industry Thematic Animations

- **`NativeCartBadgePulse`** *(E-Commerce)*: Shopping cart badge with pulsing item count.
- **`NativeIdeaBulbGlow`** *(Education)*: Light bulb with filament and radiant glowing rays.
- **`NativeExcavatorDigging`** *(Engineering)*: Mechanical excavator arm with realistic digging motion.
- **`NativeCoffeeSteam`** *(Gastronomy)*: Coffee cup with floating, rising steam waves.
- **`NativeSoccerBallBounce`** *(Football)*: Bouncing soccer ball with dynamic shadow physics.
- **`NativeMatchTimerPulse`** *(Football)*: Live match stopwatch with rotating hand, progress arc, and top button pulse.
- **`NativeAudioEqualizer`** *(Music)*: Graphic music equalizer with 4 independent bars.
- **`NativeMetronomeSwing`** *(Music)*: Swinging metronome pendulum with visual beat flash at each extreme.
- **`NativeAutoScrollIndicator`** *(Music)*: Capsule with 3 cascading chevrons for chord & lyrics auto-scrolling.
- **`NativeHeartbeatPulse`** *(Pharmacy)*: Electrocardiogram (ECG) line with moving trace.
- **`NativePillDrip`** *(Pharmacy)*: Capsule dripping active medical liquid.
- **`NativeFlightTakeoff`** *(Travel)*: Airplane taking off over animated horizon line.

---

## 💻 Integration Examples

### 1. AI Thinking Animation
```dart
import 'package:material_ui/material_ui.dart'; // or package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget aiThinking() {
  return const Column(
    children: [
      NativeAiThinkingOrbit(size: 64),
      SizedBox(height: 12),
      Text('AI generating response...'),
    ],
  );
}
```

---

### 2. Credit Card NFC Animation
```dart
Widget nfcPayment() {
  return const NativeCreditCardNfc(
    width: 64,
    height: 42,
  );
}
```

---

### 3. Shimmer Action Button
```dart
NativeShimmerButton(
  text: 'PROCESS PAYMENT',
  height: 52,
  onPressed: () {
    print('Processing payment...');
  },
);
```
