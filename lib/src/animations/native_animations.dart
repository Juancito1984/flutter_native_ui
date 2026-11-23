import 'package:flutter/widgets.dart';

import 'ai/ai.dart';
import 'business/business.dart';
import 'cloud/cloud.dart';
import 'ecommerce/ecommerce.dart';
import 'education/education.dart';
import 'engineering/engineering.dart';
import 'feedback/feedback.dart';
import 'finance/finance.dart';
import 'fitness/fitness.dart';
import 'food/food.dart';
import 'football/football.dart';
import 'loaders/loaders.dart';
import 'loans/loans.dart';
import 'logistics/logistics.dart';
import 'music/music.dart';
import 'pharmacy/pharmacy.dart';
import 'repair/repair.dart';
import 'security/security.dart';
import 'travel/travel.dart';
import 'ui/ui.dart';

/// Catálogo centralizado de acceso a las 48 animaciones nativas a 60–120 FPS.
///
/// Permite autocompletado nativo en el IDE mediante `NativeAnimations.nombre(...)`,
/// con soporte para cambios dinámicos de `duration`, movimiento reducido
/// (`MediaQuery.disableAnimationsOf`) y accesibilidad opcional (`semanticLabel`).
abstract class NativeAnimations {
  // 🤖 Inteligencia Artificial & Chatbots
  static Widget aiThinkingOrbit({
    double size = 56.0,
    Color primaryColor = const Color(0xFF7B2CBF),
    Color accentColor = const Color(0xFF00F5D4),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeAiThinkingOrbit(
        key: key,
        size: size,
        primaryColor: primaryColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget typingIndicator({
    double size = 36.0,
    Color? dotColor,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeTypingIndicator(
        key: key,
        size: size,
        dotColor: dotColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🔒 Seguridad & Biometría
  static Widget fingerprintScan({
    double size = 56.0,
    Color fingerprintColor = const Color(0xFF0288D1),
    Color laserColor = const Color(0xFF00E676),
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeFingerprintScan(
        key: key,
        size: size,
        fingerprintColor: fingerprintColor,
        laserColor: laserColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 💳 Finanzas & Pagos
  static Widget creditCardNfc({
    double width = 64.0,
    double height = 42.0,
    Color cardColor = const Color(0xFF1E88E5),
    Color signalColor = const Color(0xFFFFCA28),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCreditCardNfc(
        key: key,
        width: width,
        height: height,
        cardColor: cardColor,
        signalColor: signalColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget cryptoChartUp({
    double width = 54.0,
    double height = 36.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCryptoChartUp(
        key: key,
        width: width,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🏋️ Salud & Fitness
  static Widget waterWaveFill({
    double size = 56.0,
    Color waveColor = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeWaterWaveFill(
        key: key,
        size: size,
        waveColor: waveColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 📦 Logística & Envíos
  static Widget truckMoving({
    double size = 64.0,
    Color truckColor = const Color(0xFF1565C0),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeTruckMoving(
        key: key,
        size: size,
        truckColor: truckColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget radarPin({
    double size = 56.0,
    Color pinColor = const Color(0xFFD32F2F),
    Color pulseColor = const Color(0xFFEF5350),
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeRadarPin(
        key: key,
        size: size,
        pinColor: pinColor,
        pulseColor: pulseColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🔥 Firebase & Nube
  static Widget cloudSync({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color syncColor = const Color(0xFFFFCA28),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCloudSync(
        key: key,
        size: size,
        cloudColor: cloudColor,
        syncColor: syncColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget dataUpload({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color arrowColor = const Color(0xFF00E676),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeDataUpload(
        key: key,
        size: size,
        cloudColor: cloudColor,
        arrowColor: arrowColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget dataDownload({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color arrowColor = const Color(0xFF2979FF),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeDataDownload(
        key: key,
        size: size,
        cloudColor: cloudColor,
        arrowColor: arrowColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget databaseOffline({
    double size = 56.0,
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeDatabaseOffline(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget cloudSyncSuccess({
    double size = 56.0,
    Color? cloudColor,
    Color? checkColor,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCloudSyncSuccess(
        key: key,
        size: size,
        cloudColor: cloudColor,
        checkColor: checkColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🌀 Cargadores & Spinners
  static Widget loadingSpinner({
    double size = 40.0,
    Color color = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeLoadingSpinner(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget pulsingHeart({
    double size = 44.0,
    Color color = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativePulsingHeart(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget pulseRipple({
    double size = 48.0,
    Color color = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativePulseRipple(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget bouncingDots({
    double size = 10.0,
    Color? color,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeBouncingDots(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // ✅ Retroalimentación (Feedback)
  static Widget successCheckmark({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeSuccessCheckmark(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget errorCross({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeErrorCross(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget waveBars({
    double height = 32.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeWaveBars(
        key: key,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget confettiBurst({
    double size = 64.0,
    List<Color>? colors,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeConfettiBurst(
        key: key,
        size: size,
        colors: colors,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // ✨ Interfaz de Usuario Avanzada (UI)
  static Widget shimmerButton({
    required String text,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? textColor,
    double height = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeShimmerButton(
        key: key,
        text: text,
        onPressed: onPressed,
        backgroundColor: backgroundColor,
        textColor: textColor,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget pulseBadge({
    required Widget child,
    String? count,
    Color badgeColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativePulseBadge(
        key: key,
        count: count,
        badgeColor: badgeColor,
        duration: duration,
        semanticLabel: semanticLabel,
        child: child,
      );

  static Widget skeletonShimmer({
    double width = double.infinity,
    double height = 16.0,
    double borderRadius = 8.0,
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeSkeletonShimmer(
        key: key,
        width: width,
        height: height,
        borderRadius: borderRadius,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget ringProgress({
    double size = 56.0,
    Color primaryColor = const Color(0xFF00E676),
    Color secondaryColor = const Color(0xFF2979FF),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeRingProgress(
        key: key,
        size: size,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget liveBroadcastDot({
    double size = 24.0,
    Color color = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeLiveBroadcastDot(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget emptyStateFloat({
    double size = 64.0,
    Color? boxColor,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 2200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeEmptyStateFloat(
        key: key,
        size: size,
        boxColor: boxColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🎭 Animaciones Temáticas por Industria
  static Widget cartBadgePulse({
    double size = 48.0,
    Color cartColor = const Color(0xFF1E88E5),
    Color badgeColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCartBadgePulse(
        key: key,
        size: size,
        cartColor: cartColor,
        badgeColor: badgeColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget ideaBulbGlow({
    double size = 48.0,
    Color bulbColor = const Color(0xFFFFB300),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeIdeaBulbGlow(
        key: key,
        size: size,
        bulbColor: bulbColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget excavatorDigging({
    double size = 56.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeExcavatorDigging(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget coffeeSteam({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCoffeeSteam(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget soccerBallBounce({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeSoccerBallBounce(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget matchTimerPulse({
    double size = 56.0,
    Color? clockColor,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeMatchTimerPulse(
        key: key,
        size: size,
        clockColor: clockColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget audioEqualizer({
    double width = 48.0,
    double height = 36.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeAudioEqualizer(
        key: key,
        width: width,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget metronomeSwing({
    double size = 56.0,
    Color? bodyColor,
    Color? pendulumColor,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeMetronomeSwing(
        key: key,
        size: size,
        bodyColor: bodyColor,
        pendulumColor: pendulumColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget autoScrollIndicator({
    double size = 48.0,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeAutoScrollIndicator(
        key: key,
        size: size,
        color: color,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget heartbeatPulse({
    double width = 54.0,
    double height = 36.0,
    Color lineColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeHeartbeatPulse(
        key: key,
        width: width,
        height: height,
        lineColor: lineColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget pillDrip({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativePillDrip(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget flightTakeoff({
    double size = 48.0,
    Color planeColor = const Color(0xFF1E88E5),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeFlightTakeoff(
        key: key,
        size: size,
        planeColor: planeColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 💼 Negocios, Cobranzas & Microfinanzas
  static Widget cashPaymentFlow({
    double size = 56.0,
    Color billColor = const Color(0xFF2E7D32),
    Color walletColor = const Color(0xFF5D4037),
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCashPaymentFlow(
        key: key,
        size: size,
        billColor: billColor,
        walletColor: walletColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget qrPaymentScan({
    double size = 56.0,
    Color? qrColor,
    Color? laserColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeQrPaymentScan(
        key: key,
        size: size,
        qrColor: qrColor,
        laserColor: laserColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget receiptPrint({
    double size = 56.0,
    Color? printerColor,
    Color? paperColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeReceiptPrint(
        key: key,
        size: size,
        printerColor: printerColor,
        paperColor: paperColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget loanProgressArc({
    double size = 64.0,
    double percent = 0.75,
    Color trackColor = const Color(0xFFE0E0E0),
    Color progressColor = const Color(0xFF1E88E5),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeLoanProgressArc(
        key: key,
        size: size,
        percent: percent,
        trackColor: trackColor,
        progressColor: progressColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget paidStamp({
    double size = 64.0,
    Color stampColor = const Color(0xFF2E7D32),
    Duration duration = const Duration(milliseconds: 2200),
    String? semanticLabel,
    Key? key,
  }) =>
      NativePaidStampAnimation(
        key: key,
        size: size,
        stampColor: stampColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget overdueAlertPulse({
    double size = 56.0,
    Color? clockColor,
    Color? alertColor,
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeOverdueAlertPulse(
        key: key,
        size: size,
        clockColor: clockColor,
        alertColor: alertColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget capitalGrowth({
    double size = 56.0,
    Color? barColor,
    Color? growthColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeCapitalGrowth(
        key: key,
        size: size,
        barColor: barColor,
        growthColor: growthColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  // 🔧 Taller de Microsoldadura & Electrónica
  static Widget solderingHeat({
    double size = 56.0,
    Color? ironColor,
    Color? heatColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeSolderingHeat(
        key: key,
        size: size,
        ironColor: ironColor,
        heatColor: heatColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );

  static Widget diagnosticScan({
    double size = 56.0,
    Color? boardColor,
    Color? scanColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    Key? key,
  }) =>
      NativeDiagnosticScan(
        key: key,
        size: size,
        boardColor: boardColor,
        scanColor: scanColor,
        duration: duration,
        semanticLabel: semanticLabel,
      );
}
