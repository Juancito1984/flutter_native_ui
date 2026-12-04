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

/// Catálogo centralizado de acceso a las 63 animaciones nativas a 60–120 FPS.
///
/// Permite autocompletado nativo en el IDE mediante `NativeAnimations.nombre(...)`,
/// con control completo de ciclo de vida (`animate`, `repeat`, `onCompleted`,
/// `duration`), modo determinado (`progress` en indicadores de progreso),
/// movimiento reducido (`MediaQuery.disableAnimationsOf`) y accesibilidad
/// opcional (`semanticLabel`).
abstract class NativeAnimations {
  // 🤖 Inteligencia Artificial & Chatbots

  /// Órbitas giratorias alrededor de un núcleo luminoso que indican procesamiento de IA.
  static Widget aiThinkingOrbit({
    double size = 56.0,
    Color primaryColor = const Color(0xFF7B2CBF),
    Color accentColor = const Color(0xFF00F5D4),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeAiThinkingOrbit(
        key: key,
        size: size,
        primaryColor: primaryColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Tres puntos rebotando para indicar escritura activa en chats o respuestas IA.
  static Widget typingIndicator({
    double size = 36.0,
    Color? dotColor,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeTypingIndicator(
        key: key,
        size: size,
        dotColor: dotColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Onda de voz fluida de 7 barras con parámetro opcional [amplitude] (`0.0`–`1.0`) para micrófono.
  static Widget voiceWaveform({
    double size = 56.0,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 1100),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    double? amplitude,
    Key? key,
  }) =>
      NativeVoiceWaveform(
        key: key,
        size: size,
        color: color,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
        amplitude: amplitude,
      );

  /// Estrella generativa con respiración suave y micro-destellos orbitando.
  static Widget aiSparkleReveal({
    double size = 56.0,
    Color primaryColor = const Color(0xFF4285F4),
    Color accentColor = const Color(0xFF9B72CB),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeAiSparkleReveal(
        key: key,
        size: size,
        primaryColor: primaryColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🔒 Seguridad & Biometría

  /// Huella digital biométrica con haz láser de escaneo vertical.
  static Widget fingerprintScan({
    double size = 56.0,
    Color fingerprintColor = const Color(0xFF0288D1),
    Color laserColor = const Color(0xFF00E676),
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeFingerprintScan(
        key: key,
        size: size,
        fingerprintColor: fingerprintColor,
        laserColor: laserColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Marco biométrico de reconocimiento facial Face ID con barrido láser.
  static Widget faceIdScan({
    double size = 56.0,
    Color frameColor = const Color(0xFF0288D1),
    Color laserColor = const Color(0xFF00E676),
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeFaceIdScan(
        key: key,
        size: size,
        frameColor: frameColor,
        laserColor: laserColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Escudo de verificación KYC/seguridad que se traza y dibuja un check de confirmación.
  static Widget shieldVerify({
    double size = 56.0,
    Color shieldColor = const Color(0xFF1E88E5),
    Color checkColor = const Color(0xFF00C853),
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeShieldVerify(
        key: key,
        size: size,
        shieldColor: shieldColor,
        checkColor: checkColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Indicador de 4 casillas con pulso y cursor parpadeante para códigos OTP / 2FA.
  static Widget otpPulse({
    double size = 56.0,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeOtpPulse(
        key: key,
        size: size,
        color: color,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 💳 Finanzas & Pagos

  /// Tarjeta de crédito con ondas NFC contactless animadas.
  static Widget creditCardNfc({
    double width = 64.0,
    double height = 42.0,
    Color cardColor = const Color(0xFF1E88E5),
    Color signalColor = const Color(0xFFFFCA28),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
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
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Gráfica bursátil / cripto alcista animada con línea de tendencia ascendente.
  static Widget cryptoChartUp({
    double width = 54.0,
    double height = 36.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCryptoChartUp(
        key: key,
        width: width,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Flechas opuestas bidireccionales con partículas para transferencias P2P.
  static Widget transferArrows({
    double size = 56.0,
    Color sendColor = const Color(0xFF1E88E5),
    Color receiveColor = const Color(0xFF00C853),
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeTransferArrows(
        key: key,
        size: size,
        sendColor: sendColor,
        receiveColor: receiveColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🏋️ Salud & Fitness

  /// Gota de agua con onda líquida ascendente; soporta [progress] determinado (`0.0`–`1.0`).
  static Widget waterWaveFill({
    double size = 56.0,
    Color waveColor = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    double? progress,
    Key? key,
  }) =>
      NativeWaterWaveFill(
        key: key,
        size: size,
        waveColor: waveColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
        progress: progress,
      );

  // 📦 Logística & Envíos

  /// Camión de reparto en movimiento con suspensión animada y líneas de velocidad.
  static Widget truckMoving({
    double size = 64.0,
    Color truckColor = const Color(0xFF1565C0),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeTruckMoving(
        key: key,
        size: size,
        truckColor: truckColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Pin de ubicación GPS con ondas concéntricas de radar.
  static Widget radarPin({
    double size = 56.0,
    Color pinColor = const Color(0xFFD32F2F),
    Color pulseColor = const Color(0xFFEF5350),
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeRadarPin(
        key: key,
        size: size,
        pinColor: pinColor,
        pulseColor: pulseColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🔥 Firebase & Nube

  /// Nube con flechas circulares sincronizando datos en tiempo real.
  static Widget cloudSync({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color syncColor = const Color(0xFFFFCA28),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCloudSync(
        key: key,
        size: size,
        cloudColor: cloudColor,
        syncColor: syncColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Nube con flecha animada de subida de datos o archivos.
  static Widget dataUpload({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color arrowColor = const Color(0xFF00E676),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeDataUpload(
        key: key,
        size: size,
        cloudColor: cloudColor,
        arrowColor: arrowColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Nube con flecha animada de descarga de datos o archivos.
  static Widget dataDownload({
    double size = 56.0,
    Color cloudColor = const Color(0xFF0288D1),
    Color arrowColor = const Color(0xFF2979FF),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeDataDownload(
        key: key,
        size: size,
        cloudColor: cloudColor,
        arrowColor: arrowColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Base de datos con pulso de desconexión o modo sin red.
  static Widget databaseOffline({
    double size = 56.0,
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeDatabaseOffline(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Nube que confirma respaldo/sincronización con marca de verificación verde.
  static Widget cloudSyncSuccess({
    double size = 56.0,
    Color? cloudColor,
    Color? checkColor,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCloudSyncSuccess(
        key: key,
        size: size,
        cloudColor: cloudColor,
        checkColor: checkColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Señal Wi-Fi tachada con pulso sutil para estados sin conexión a internet.
  static Widget noInternetPulse({
    double size = 56.0,
    Color? color,
    Color? alertColor,
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeNoInternetPulse(
        key: key,
        size: size,
        color: color,
        alertColor: alertColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🌀 Cargadores & Spinners

  /// Spinner circular con degradado de barrido rotando en compositor nativo.
  static Widget loadingSpinner({
    double size = 40.0,
    Color color = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeLoadingSpinner(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Corazón latiendo suavemente mediante `ScaleTransition`.
  static Widget pulsingHeart({
    double size = 44.0,
    Color color = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativePulsingHeart(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Ondas expansivas concéntricas para estados de búsqueda o escucha.
  static Widget pulseRipple({
    double size = 48.0,
    Color color = const Color(0xFF0288D1),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativePulseRipple(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Tres puntos rebotando secuencialmente como indicador de carga minimalista.
  static Widget bouncingDots({
    double size = 10.0,
    Color? color,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeBouncingDots(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // ✅ Retroalimentación (Feedback)

  /// Checkmark circular de éxito con reproducción única por defecto (`repeat: false`).
  static Widget successCheckmark({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeSuccessCheckmark(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Cruz circular de error con reproducción única por defecto (`repeat: false`).
  static Widget errorCross({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeErrorCross(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Barras de onda rítmica para estados de reproducción o análisis.
  static Widget waveBars({
    double height = 32.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeWaveBars(
        key: key,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Explosión multicolor de confeti para celebraciones, logros o pagos confirmados.
  static Widget confettiBurst({
    double size = 64.0,
    List<Color>? colors,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeConfettiBurst(
        key: key,
        size: size,
        colors: colors,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Estrella con rebote elástico y micro-destellos radiales (`repeat: false` por defecto).
  static Widget starBurst({
    double size = 56.0,
    Color starColor = const Color(0xFFFFB300),
    Color sparkleColor = const Color(0xFFFF6D00),
    Duration duration = const Duration(milliseconds: 950),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeStarBurst(
        key: key,
        size: size,
        starColor: starColor,
        sparkleColor: sparkleColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Marcador de guardado que se rellena con rebote elástico (`repeat: false` por defecto).
  static Widget bookmarkPop({
    double size = 48.0,
    Color? color,
    Color? sparkleColor,
    Duration duration = const Duration(milliseconds: 850),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeBookmarkPop(
        key: key,
        size: size,
        color: color,
        sparkleColor: sparkleColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Triángulo de advertencia con halo pulsante para alertas críticas o acciones destructivas.
  static Widget warningPulse({
    double size = 56.0,
    Color color = const Color(0xFFFF8F00),
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeWarningPulse(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // ✨ Interfaz de Usuario Avanzada (UI)

  /// Botón interactivo accesible (`flutter/widgets.dart` puro) con destello Shimmer metálico.
  static Widget shimmerButton({
    required String text,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? textColor,
    double height = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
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
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Insignia de notificación con halo pulsante sobre cualquier widget hijo.
  static Widget pulseBadge({
    required Widget child,
    String? count,
    Color badgeColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativePulseBadge(
        key: key,
        count: count,
        badgeColor: badgeColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
        child: child,
      );

  /// Contenedor de carga esqueleto con barrido luminoso adaptativo claro/oscuro.
  static Widget skeletonShimmer({
    double width = double.infinity,
    double height = 16.0,
    double borderRadius = 8.0,
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeSkeletonShimmer(
        key: key,
        width: width,
        height: height,
        borderRadius: borderRadius,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Anillo circular con degradado; soporta modo determinado con [progress] (`0.0`–`1.0`).
  static Widget ringProgress({
    double size = 56.0,
    Color primaryColor = const Color(0xFF00E676),
    Color secondaryColor = const Color(0xFF2979FF),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    double? progress,
    Key? key,
  }) =>
      NativeRingProgress(
        key: key,
        size: size,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
        progress: progress,
      );

  /// Punto indicador de transmisión en vivo (Live) con onda expansiva.
  static Widget liveBroadcastDot({
    double size = 24.0,
    Color color = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeLiveBroadcastDot(
        key: key,
        size: size,
        color: color,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Ilustración minimalista flotante para estados vacíos o sin resultados.
  static Widget emptyStateFloat({
    double size = 64.0,
    Color? boxColor,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 2200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeEmptyStateFloat(
        key: key,
        size: size,
        boxColor: boxColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Campana de notificaciones con balanceo físico e insignia pulsante.
  static Widget bellRing({
    double size = 48.0,
    Color? color,
    Color? badgeColor,
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeBellRing(
        key: key,
        size: size,
        color: color,
        badgeColor: badgeColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Candado que levanta su arco y se desbloquea (`repeat: false` por defecto).
  static Widget lockUnlock({
    double size = 48.0,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 1100),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeLockUnlock(
        key: key,
        size: size,
        color: color,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Portapapeles que transiciona a una marca de verificación al copiar (`repeat: false`).
  static Widget copyCheck({
    double size = 48.0,
    Color? color,
    Color? checkColor,
    Duration duration = const Duration(milliseconds: 1100),
    String? semanticLabel,
    bool animate = true,
    bool repeat = false,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCopyCheck(
        key: key,
        size: size,
        color: color,
        checkColor: checkColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Transición animada entre Sol y Luna para selectores de tema claro/oscuro.
  static Widget themeSunMoon({
    double size = 48.0,
    Color? sunColor,
    Color? moonColor,
    Duration duration = const Duration(milliseconds: 2200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeThemeSunMoon(
        key: key,
        size: size,
        sunColor: sunColor,
        moonColor: moonColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Dos engranajes sincronizados girando en sentidos opuestos para procesos o mantenimiento.
  static Widget maintenanceGears({
    double size = 56.0,
    Color? primaryColor,
    Color? secondaryColor,
    Duration duration = const Duration(milliseconds: 3000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeMaintenanceGears(
        key: key,
        size: size,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🎭 Animaciones Temáticas por Industria

  /// Carrito de compras con badge de cantidad pulsante.
  static Widget cartBadgePulse({
    double size = 48.0,
    Color cartColor = const Color(0xFF1E88E5),
    Color badgeColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCartBadgePulse(
        key: key,
        size: size,
        cartColor: cartColor,
        badgeColor: badgeColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Bombilla de idea brillando suavemente para secciones educativas o sugerencias.
  static Widget ideaBulbGlow({
    double size = 48.0,
    Color bulbColor = const Color(0xFFFFB300),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeIdeaBulbGlow(
        key: key,
        size: size,
        bulbColor: bulbColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Excavadora articulada en acción para aplicaciones de ingeniería y construcción.
  static Widget excavatorDigging({
    double size = 56.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeExcavatorDigging(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Taza de café con vapor ascendente continuo para gastronomía y pedidos.
  static Widget coffeeSteam({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCoffeeSteam(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Balón de fútbol rebotando con sombra elástica para apps deportivas.
  static Widget soccerBallBounce({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 1000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeSoccerBallBounce(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Cronómetro de partido con segundero y pulso en tiempo real.
  static Widget matchTimerPulse({
    double size = 56.0,
    Color? clockColor,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeMatchTimerPulse(
        key: key,
        size: size,
        clockColor: clockColor,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Ecualizador musical de barras verticales animadas.
  static Widget audioEqualizer({
    double width = 48.0,
    double height = 36.0,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeAudioEqualizer(
        key: key,
        width: width,
        height: height,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Metrónomo oscilando a compás para música y ensayos.
  static Widget metronomeSwing({
    double size = 56.0,
    Color? bodyColor,
    Color? pendulumColor,
    Duration duration = const Duration(milliseconds: 1200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeMetronomeSwing(
        key: key,
        size: size,
        bodyColor: bodyColor,
        pendulumColor: pendulumColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Indicador direccional de desplazamiento automático para letras y acordes.
  static Widget autoScrollIndicator({
    double size = 48.0,
    Color? color,
    Color? accentColor,
    Duration duration = const Duration(milliseconds: 1400),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeAutoScrollIndicator(
        key: key,
        size: size,
        color: color,
        accentColor: accentColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Pulso de electrocardiograma ECG continuo para telemedicina y farmacia.
  static Widget heartbeatPulse({
    double width = 54.0,
    double height = 36.0,
    Color lineColor = const Color(0xFFE53935),
    Duration duration = const Duration(milliseconds: 1500),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeHeartbeatPulse(
        key: key,
        width: width,
        height: height,
        lineColor: lineColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Gotero farmacéutico animado para salud y tratamientos médicos.
  static Widget pillDrip({
    double size = 48.0,
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativePillDrip(
        key: key,
        size: size,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Avión despegando en trayectoria diagonal para apps de viajes y reservas.
  static Widget flightTakeoff({
    double size = 48.0,
    Color planeColor = const Color(0xFF1E88E5),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeFlightTakeoff(
        key: key,
        size: size,
        planeColor: planeColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 💼 Negocios, Cobranzas & Microfinanzas

  /// Billetes ingresando a billetera/caja con destellos de confirmación de pago.
  static Widget cashPaymentFlow({
    double size = 56.0,
    Color billColor = const Color(0xFF2E7D32),
    Color walletColor = const Color(0xFF5D4037),
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCashPaymentFlow(
        key: key,
        size: size,
        billColor: billColor,
        walletColor: walletColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Escaneo de código QR de cobro con haz láser vertical.
  static Widget qrPaymentScan({
    double size = 56.0,
    Color? qrColor,
    Color? laserColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeQrPaymentScan(
        key: key,
        size: size,
        qrColor: qrColor,
        laserColor: laserColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Impresora térmica emitiendo ticket de venta o comprobante.
  static Widget receiptPrint({
    double size = 56.0,
    Color? printerColor,
    Color? paperColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeReceiptPrint(
        key: key,
        size: size,
        printerColor: printerColor,
        paperColor: paperColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Arco de progreso de amortización; soporta modo determinado con [progress] (`0.0`–`1.0`).
  static Widget loanProgressArc({
    double size = 64.0,
    double percent = 0.75,
    Color trackColor = const Color(0xFFE0E0E0),
    Color progressColor = const Color(0xFF1E88E5),
    Duration duration = const Duration(milliseconds: 2000),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    double? progress,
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
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
        progress: progress,
      );

  /// Sello inclinado de "PAID" impactando para créditos liquidados.
  static Widget paidStamp({
    double size = 64.0,
    Color stampColor = const Color(0xFF2E7D32),
    Duration duration = const Duration(milliseconds: 2200),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativePaidStampAnimation(
        key: key,
        size: size,
        stampColor: stampColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Reloj de mora con pulso de alerta para cuotas vencidas.
  static Widget overdueAlertPulse({
    double size = 56.0,
    Color? clockColor,
    Color? alertColor,
    Duration duration = const Duration(milliseconds: 1600),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeOverdueAlertPulse(
        key: key,
        size: size,
        clockColor: clockColor,
        alertColor: alertColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Barras financieras y curva creciente para rendimiento y capital.
  static Widget capitalGrowth({
    double size = 56.0,
    Color? barColor,
    Color? growthColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeCapitalGrowth(
        key: key,
        size: size,
        barColor: barColor,
        growthColor: growthColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  // 🔧 Taller de Microsoldadura & Electrónica

  /// Cautín con punta incandescente y ondas de calor para microsoldadura.
  static Widget solderingHeat({
    double size = 56.0,
    Color? ironColor,
    Color? heatColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeSolderingHeat(
        key: key,
        size: size,
        ironColor: ironColor,
        heatColor: heatColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );

  /// Escáner de diagnóstico electrónico sobre placa PCB.
  static Widget diagnosticScan({
    double size = 56.0,
    Color? boardColor,
    Color? scanColor,
    Duration duration = const Duration(milliseconds: 1800),
    String? semanticLabel,
    bool animate = true,
    bool repeat = true,
    VoidCallback? onCompleted,
    Key? key,
  }) =>
      NativeDiagnosticScan(
        key: key,
        size: size,
        boardColor: boardColor,
        scanColor: scanColor,
        duration: duration,
        semanticLabel: semanticLabel,
        animate: animate,
        repeat: repeat,
        onCompleted: onCompleted,
      );
}
