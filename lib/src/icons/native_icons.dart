import 'package:flutter/widgets.dart';

import 'ai/ai.dart';
import 'automotive/automotive.dart';
import 'business/business.dart';
import 'cloud/cloud.dart';
import 'crypto/crypto.dart';
import 'dev/dev.dart';
import 'ecommerce/ecommerce.dart';
import 'education/education.dart';
import 'engineering/engineering.dart';
import 'finance/finance.dart';
import 'fitness/fitness.dart';
import 'food/food.dart';
import 'football/football.dart';
import 'loans/loans.dart';
import 'logistics/logistics.dart';
import 'music/music.dart';
import 'payments/payments.dart';
import 'pharmacy/pharmacy.dart';
import 'realestate/realestate.dart';
import 'repair/repair.dart';
import 'security/security.dart';
import 'smarthome/smarthome.dart';
import 'social/social.dart';
import 'system/system.dart';
import 'travel/travel.dart';
import 'wallets/wallets.dart';

/// Catálogo centralizado de acceso a los 215 iconos vectoriales nativos.
///
/// Permite autocompletado nativo en el IDE mediante `NativeIcons.nombre(...)`,
/// personalización de tamaño, color principal (`color`), secundario (`secondaryColor`),
/// etiqueta de accesibilidad (`semanticLabel`), y adaptación bi-tonal viva
/// predeterminada en Modo Claro / plana en Modo Oscuro.
abstract class NativeIcons {
  // 🤖 Inteligencia Artificial & GenAI
  /// Icono vectorial bi-tonal `Brain Ai` (adaptativo al tema o colores personalizados).
  static Widget brainAi(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BrainAiIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Bot Message` (adaptativo al tema o colores personalizados).
  static Widget botMessage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BotMessageIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Wand Magic` (adaptativo al tema o colores personalizados).
  static Widget wandMagic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WandMagicIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Cpu Chip` (adaptativo al tema o colores personalizados).
  static Widget cpuChip(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CpuChipIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Ai Voice Mic` (adaptativo al tema o colores personalizados).
  static Widget aiVoiceMic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => AiVoiceMicIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Ai Search Sparkle` (adaptativo al tema o colores personalizados).
  static Widget aiSearchSparkle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => AiSearchSparkleIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de OpenAI (flor hexagonal entrelazada adaptativa al tema).
  static Widget openAi({
    double size = 24.0,
    Color? color,
    String? semanticLabel,
    Key? key,
  }) =>
      OpenAiIcon(
        key: key,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Claude AI (estallido solar terracota #D97757 o color personalizado).
  static Widget claudeAi({
    double size = 24.0,
    Color? color,
    String? semanticLabel,
    Key? key,
  }) =>
      ClaudeAiIcon(
        key: key,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Gemini Spark (estrella cóncava de 4 puntas con degradado o colores personalizados).
  static Widget geminiSpark({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      GeminiSparkIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Agente Autónomo de IA (adaptativo al tema o colores personalizados).
  static Widget aiAgent({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      AiAgentIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Terminal de Prompts IA (adaptativo al tema o colores personalizados).
  static Widget promptTerminal({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      PromptTerminalIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Generación de Imágenes IA (adaptativo al tema o colores personalizados).
  static Widget imageGenerateAi({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ImageGenerateAiIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Asistente de Código IA (adaptativo al tema o colores personalizados).
  static Widget codeAssistAi({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      CodeAssistAiIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Resumen de Documentos IA (adaptativo al tema o colores personalizados).
  static Widget documentSummaryAi({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      DocumentSummaryAiIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );
  // 🔒 Biometría & Seguridad
  /// Icono vectorial bi-tonal `Fingerprint Scan` (adaptativo al tema o colores personalizados).
  static Widget fingerprintScan(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => FingerprintScanIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Face Id` (adaptativo al tema o colores personalizados).
  static Widget faceId(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => FaceIdIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Keyhole Lock` (adaptativo al tema o colores personalizados).
  static Widget keyholeLock(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => KeyholeLockIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Shield Check` (adaptativo al tema o colores personalizados).
  static Widget shieldCheck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ShieldCheckIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Passkey` (adaptativo al tema o colores personalizados).
  static Widget passkey(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PasskeyIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🏠 Domótica & Smart Home
  /// Icono vectorial bi-tonal `Smart Lock` (adaptativo al tema o colores personalizados).
  static Widget smartLock(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SmartLockIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Light Bulb Smart` (adaptativo al tema o colores personalizados).
  static Widget lightBulbSmart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => LightBulbSmartIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Thermometer Smart` (adaptativo al tema o colores personalizados).
  static Widget thermometerSmart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ThermometerSmartIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Solar Panel` (adaptativo al tema o colores personalizados).
  static Widget solarPanel(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SolarPanelIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🏋️ Salud, Fitness & Deportes
  /// Icono vectorial bi-tonal `Dumbbell` (adaptativo al tema o colores personalizados).
  static Widget dumbbell(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DumbbellIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Flame Kcal` (adaptativo al tema o colores personalizados).
  static Widget flameKcal(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => FlameKcalIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Water Drop` (adaptativo al tema o colores personalizados).
  static Widget waterDrop(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WaterDropIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Trophy Award` (adaptativo al tema o colores personalizados).
  static Widget trophyAward(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TrophyAwardIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Sueño y Descanso (adaptativo al tema o colores personalizados).
  static Widget sleepMoon({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      SleepMoonIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Pasos y Actividad Física (adaptativo al tema o colores personalizados).
  static Widget stepsWalk({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      StepsWalkIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Nutrición Saludable (adaptativo al tema o colores personalizados).
  static Widget nutritionApple({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      NutritionAppleIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );
  // 📦 Logística & Envíos
  /// Icono vectorial bi-tonal `Package Box` (adaptativo al tema o colores personalizados).
  static Widget packageBox(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PackageBoxIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Qr Scanner` (adaptativo al tema o colores personalizados).
  static Widget qrScanner(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => QrScannerIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Location Radar` (adaptativo al tema o colores personalizados).
  static Widget locationRadar(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => LocationRadarIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🔥 Firebase & Nube
  /// Icono vectorial oficial `Firebase` (colores oficiales fijos de marca).
  static Widget firebase(
          {double size = 24.0, String? semanticLabel, Key? key}) => FirebaseIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Firestore` (colores oficiales fijos de marca).
  static Widget firestore(
          {double size = 24.0, String? semanticLabel, Key? key}) => FirestoreIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Firebase Auth` (colores oficiales fijos de marca).
  static Widget firebaseAuth(
          {double size = 24.0, String? semanticLabel, Key? key}) => FirebaseAuthIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Cloud Storage` (adaptativo al tema o colores personalizados).
  static Widget cloudStorage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CloudStorageIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial `Database Disabled` (adaptativo al tema o color personalizado).
  static Widget databaseDisabled({
    double size = 24.0,
    Color? color,
    Color? disabledColor,
    String? semanticLabel,
    Key? key,
  }) => DatabaseDisabledIcon(
        key: key,
          size: size,
          color: color,
          disabledColor: disabledColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Cloud Offline Saved` (adaptativo al tema o colores personalizados).
  static Widget cloudOfflineSaved(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CloudOfflineSavedIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 📱 Redes Sociales & Autenticación
  /// Icono vectorial oficial `Google` (colores oficiales fijos de marca).
  static Widget google({double size = 24.0, String? semanticLabel, Key? key}) => GoogleIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Facebook` (colores oficiales fijos de marca).
  static Widget facebook(
          {double size = 24.0, String? semanticLabel, Key? key}) => FacebookIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial `Apple` (adaptativo al tema o color personalizado).
  static Widget apple(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) => AppleIcon(
        key: key, size: size, color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial `Github` (adaptativo al tema o color personalizado).
  static Widget github(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) => GitHubIcon(
        key: key, size: size, color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Instagram` (colores oficiales fijos de marca).
  static Widget instagram(
          {double size = 24.0, String? semanticLabel, Key? key}) => InstagramIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial `Twitter X` (adaptativo al tema o color personalizado).
  static Widget twitterX(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) => TwitterXIcon(
        key: key, size: size, color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Linkedin` (colores oficiales fijos de marca).
  static Widget linkedin(
          {double size = 24.0, String? semanticLabel, Key? key}) => LinkedInIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Tiktok` (colores oficiales fijos de marca).
  static Widget tiktok({double size = 24.0, String? semanticLabel, Key? key}) => TikTokIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Whatsapp` (colores oficiales fijos de marca).
  static Widget whatsapp(
          {double size = 24.0, String? semanticLabel, Key? key}) => WhatsAppIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Youtube` (colores oficiales fijos de marca).
  static Widget youtube(
          {double size = 24.0, String? semanticLabel, Key? key}) => YouTubeIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  // 💳 Pasarelas de Pago
  /// Icono vectorial oficial `Visa` (colores oficiales fijos de marca).
  static Widget visa({double size = 24.0, String? semanticLabel, Key? key}) => VisaIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Mastercard` (colores oficiales fijos de marca).
  static Widget mastercard(
          {double size = 24.0, String? semanticLabel, Key? key}) => MastercardIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Paypal` (colores oficiales fijos de marca).
  static Widget paypal({double size = 24.0, String? semanticLabel, Key? key}) => PayPalIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Apple Pay (adaptativo al tema o color personalizado).
  static Widget applePay({
    double size = 24.0,
    Color? color,
    String? semanticLabel,
    Key? key,
  }) =>
      ApplePayIcon(
        key: key,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Google Pay (colores oficiales fijos de marca).
  static Widget googlePay({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      GooglePayIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Stripe (colores oficiales fijos de marca).
  static Widget stripe({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      StripeIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Wise (colores oficiales fijos de marca).
  static Widget wise({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      WiseIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Revolut (adaptativo al tema o color personalizado).
  static Widget revolut({
    double size = 24.0,
    Color? color,
    String? semanticLabel,
    Key? key,
  }) =>
      RevolutIcon(
        key: key,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Zelle (colores oficiales fijos de marca).
  static Widget zelle({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      ZelleIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );
  // ✦ Sistema & UI
  /// Icono vectorial bi-tonal `Sparkles` (adaptativo al tema o colores personalizados).
  static Widget sparkles(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SparklesIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Cambio de Tema Claro / Oscuro (adaptativo al tema o colores personalizados).
  static Widget themeSunMoon({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ThemeSunMoonIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Idioma / Globo Terráqueo (adaptativo al tema o colores personalizados).
  static Widget languageGlobe({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      LanguageGlobeIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Sin Conexión Wi-Fi (adaptativo al tema o colores personalizados).
  static Widget wifiOffline({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      WifiOfflineIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Campana de Notificaciones (adaptativo al tema o colores personalizados).
  static Widget bellNotification({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      BellNotificationIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Filtros Deslizantes (adaptativo al tema o colores personalizados).
  static Widget filterSliders({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      FilterSlidersIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Insignia de Verificación (adaptativo al tema o colores personalizados).
  static Widget verifiedBadge({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      VerifiedBadgeIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Corona Pro / Premium (adaptativo al tema o colores personalizados).
  static Widget crownPro({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      CrownProIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Copiar al Portapapeles (adaptativo al tema o colores personalizados).
  static Widget copyClipboard({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      CopyClipboardIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Compartir / Red de Nodos (adaptativo al tema o colores personalizados).
  static Widget shareNodes({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ShareNodesIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Exportar Excel / CSV (adaptativo al tema o colores personalizados).
  static Widget exportExcelCsv({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ExportExcelCsvIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );
  // 🏗️ Ingeniería & Construcción
  /// Icono vectorial bi-tonal `Hardhat Worker` (adaptativo al tema o colores personalizados).
  static Widget hardhatWorker(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => HardhatWorkerIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Work Crew` (adaptativo al tema o colores personalizados).
  static Widget workCrew(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WorkCrewIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Excavator` (adaptativo al tema o colores personalizados).
  static Widget excavator(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ExcavatorIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Dump Truck` (adaptativo al tema o colores personalizados).
  static Widget dumpTruck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DumpTruckIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Tractor` (adaptativo al tema o colores personalizados).
  static Widget tractor(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TractorIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Engineering Tools` (adaptativo al tema o colores personalizados).
  static Widget engineeringTools(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => EngineeringToolsIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🎵 Música & Controles
  /// Icono vectorial bi-tonal `Music Sheet` (adaptativo al tema o colores personalizados).
  static Widget musicSheet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MusicSheetIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Music Chords` (adaptativo al tema o colores personalizados).
  static Widget musicChords(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MusicChordsIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Play Control` (adaptativo al tema o colores personalizados).
  static Widget playControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PlayControlIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Pause Control` (adaptativo al tema o colores personalizados).
  static Widget pauseControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PauseControlIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Stop Control` (adaptativo al tema o colores personalizados).
  static Widget stopControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => StopControlIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Guitar Acoustic` (adaptativo al tema o colores personalizados).
  static Widget guitarAcoustic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => GuitarAcousticIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Piano Keys` (adaptativo al tema o colores personalizados).
  static Widget pianoKeys(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PianoKeysIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Microphone Stage` (adaptativo al tema o colores personalizados).
  static Widget microphoneStage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MicrophoneStageIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Metronome Beat` (adaptativo al tema o colores personalizados).
  static Widget metronomeBeat(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MetronomeBeatIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Transpose Pitch` (adaptativo al tema o colores personalizados).
  static Widget transposePitch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TransposePitchIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Setlist Queue` (adaptativo al tema o colores personalizados).
  static Widget setlistQueue(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SetlistQueueIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Capo Clip` (adaptativo al tema o colores personalizados).
  static Widget capoClip(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CapoClipIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Music Stand Presentation` (adaptativo al tema o colores personalizados).
  static Widget musicStandPresentation(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MusicStandPresentationIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // ⚽ Deportes & Fútbol
  /// Icono vectorial bi-tonal `Soccer Ball` (adaptativo al tema o colores personalizados).
  static Widget soccerBall(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SoccerBallIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Soccer Player` (adaptativo al tema o colores personalizados).
  static Widget soccerPlayer(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SoccerPlayerIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Soccer Team` (adaptativo al tema o colores personalizados).
  static Widget soccerTeam(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SoccerTeamIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Yellow Card` (adaptativo al tema o colores personalizados).
  static Widget yellowCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => YellowCardIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Red Card` (adaptativo al tema o colores personalizados).
  static Widget redCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => RedCardIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Referee Card` (adaptativo al tema o colores personalizados).
  static Widget refereeCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => RefereeCardIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Referee Whistle` (adaptativo al tema o colores personalizados).
  static Widget refereeWhistle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => RefereeWhistleIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Match Calendar` (adaptativo al tema o colores personalizados).
  static Widget matchCalendar(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MatchCalendarIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Tournament Bracket` (adaptativo al tema o colores personalizados).
  static Widget tournamentBracket(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TournamentBracketIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Standings Podium` (adaptativo al tema o colores personalizados).
  static Widget standingsPodium(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => StandingsPodiumIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Scoreboard Live` (adaptativo al tema o colores personalizados).
  static Widget scoreboardLive(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ScoreboardLiveIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Soccer Field` (adaptativo al tema o colores personalizados).
  static Widget soccerField(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SoccerFieldIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Goal Net` (adaptativo al tema o colores personalizados).
  static Widget goalNet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => GoalNetIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Player Substitution` (adaptativo al tema o colores personalizados).
  static Widget playerSubstitution(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PlayerSubstitutionIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Match Stopwatch` (adaptativo al tema o colores personalizados).
  static Widget matchStopwatch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MatchStopwatchIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Club Crest` (adaptativo al tema o colores personalizados).
  static Widget clubCrest(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ClubCrestIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 💊 Farmacia & Salud
  /// Icono vectorial bi-tonal `Pill` (adaptativo al tema o colores personalizados).
  static Widget pill(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PillIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Syringe` (adaptativo al tema o colores personalizados).
  static Widget syringe(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SyringeIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Stethoscope` (adaptativo al tema o colores personalizados).
  static Widget stethoscope(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => StethoscopeIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `First Aid Kit` (adaptativo al tema o colores personalizados).
  static Widget firstAidKit(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => FirstAidKitIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Hospital Building` (adaptativo al tema o colores personalizados).
  static Widget hospitalBuilding(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => HospitalBuildingIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Medicine Bottle` (adaptativo al tema o colores personalizados).
  static Widget medicineBottle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MedicineBottleIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Electrocardiograma / Corazón ECG (adaptativo al tema o colores personalizados).
  static Widget ecgHeart({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      EcgHeartIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Telemedicina / Videoconsulta Médica (adaptativo al tema o colores personalizados).
  static Widget doctorVideoCall({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      DoctorVideoCallIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Ambulancia de Emergencia Médica (adaptativo al tema o colores personalizados).
  static Widget ambulance({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      AmbulanceIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );
  // 🛒 Comercio Electrónico
  /// Icono vectorial bi-tonal `Shopping Bag` (adaptativo al tema o colores personalizados).
  static Widget shoppingBag(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ShoppingBagIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Shopping Cart` (adaptativo al tema o colores personalizados).
  static Widget shoppingCart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ShoppingCartIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Tag Discount` (adaptativo al tema o colores personalizados).
  static Widget tagDiscount(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TagDiscountIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Delivery Truck` (adaptativo al tema o colores personalizados).
  static Widget deliveryTruck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DeliveryTruckIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Barcode Qr` (adaptativo al tema o colores personalizados).
  static Widget barcodeQr(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BarcodeQrIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🍔 Gastronomía & Delivery
  /// Icono vectorial bi-tonal `Restaurant Plate` (adaptativo al tema o colores personalizados).
  static Widget restaurantPlate(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => RestaurantPlateIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Burger Pizza` (adaptativo al tema o colores personalizados).
  static Widget burgerPizza(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BurgerPizzaIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Coffee Cup` (adaptativo al tema o colores personalizados).
  static Widget coffeeCup(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CoffeeCupIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Delivery Motorcycle` (adaptativo al tema o colores personalizados).
  static Widget deliveryMotorcycle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DeliveryMotorcycleIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Chef Hat` (adaptativo al tema o colores personalizados).
  static Widget chefHat(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ChefHatIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 💼 Finanzas & Cripto
  /// Icono vectorial bi-tonal `Wallet` (adaptativo al tema o colores personalizados).
  static Widget wallet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WalletIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Piggy Bank` (adaptativo al tema o colores personalizados).
  static Widget piggyBank(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PiggyBankIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Bitcoin Crypto` (adaptativo al tema o colores personalizados).
  static Widget bitcoinCrypto(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BitcoinCryptoIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Trending Chart` (adaptativo al tema o colores personalizados).
  static Widget trendingChart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => TrendingChartIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Bank Building` (adaptativo al tema o colores personalizados).
  static Widget bankBuilding(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BankBuildingIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // ✈️ Viajes & Turismo
  /// Icono vectorial bi-tonal `Airplane` (adaptativo al tema o colores personalizados).
  static Widget airplane(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => AirplaneIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Suitcase` (adaptativo al tema o colores personalizados).
  static Widget suitcase(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SuitcaseIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Map Pin` (adaptativo al tema o colores personalizados).
  static Widget mapPin(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MapPinIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Compass` (adaptativo al tema o colores personalizados).
  static Widget compass(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CompassIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Hotel Bed` (adaptativo al tema o colores personalizados).
  static Widget hotelBed(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => HotelBedIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🎓 Educación & Cursos
  /// Icono vectorial bi-tonal `Graduation Cap` (adaptativo al tema o colores personalizados).
  static Widget graduationCap(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => GraduationCapIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Book Open` (adaptativo al tema o colores personalizados).
  static Widget bookOpen(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => BookOpenIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Certificate Award` (adaptativo al tema o colores personalizados).
  static Widget certificateAward(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CertificateAwardIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Idea Bulb` (adaptativo al tema o colores personalizados).
  static Widget ideaBulb(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => IdeaBulbIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🚗 Automotriz & Movilidad
  /// Icono vectorial bi-tonal `Car` (adaptativo al tema o colores personalizados).
  static Widget car(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CarIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Fuel Gas` (adaptativo al tema o colores personalizados).
  static Widget fuelGas(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => FuelGasIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Speedometer` (adaptativo al tema o colores personalizados).
  static Widget speedometer(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SpeedometerIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Car Key` (adaptativo al tema o colores personalizados).
  static Widget carKey(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CarKeyIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 👥 Gestión de Negocios, Clientes & Servicios
  /// Icono vectorial bi-tonal `Client Directory` (adaptativo al tema o colores personalizados).
  static Widget clientDirectory(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ClientDirectoryIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Phone Call Contact` (adaptativo al tema o colores personalizados).
  static Widget phoneCallContact(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PhoneCallContactIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Work Order Tool` (adaptativo al tema o colores personalizados).
  static Widget workOrderTool(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WorkOrderToolIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Receipt Bill` (adaptativo al tema o colores personalizados).
  static Widget receiptBill(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ReceiptBillIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Debt Alert Badge` (adaptativo al tema o colores personalizados).
  static Widget debtAlertBadge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DebtAlertBadgeIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Store Branch` (adaptativo al tema o colores personalizados).
  static Widget storeBranch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => StoreBranchIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Cash Register` (adaptativo al tema o colores personalizados).
  static Widget cashRegister(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CashRegisterIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Qr Payment` (adaptativo al tema o colores personalizados).
  static Widget qrPayment(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => QrPaymentIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Cash Payment` (adaptativo al tema o colores personalizados).
  static Widget cashPayment(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CashPaymentIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Thermal Printer` (adaptativo al tema o colores personalizados).
  static Widget thermalPrinter(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ThermalPrinterIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Role User Shield` (adaptativo al tema o colores personalizados).
  static Widget roleUserShield(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => RoleUserShieldIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Export Report Pdf` (adaptativo al tema o colores personalizados).
  static Widget exportReportPdf(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => ExportReportPdfIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 💰 Control de Préstamos & Microfinanzas
  /// Icono vectorial bi-tonal `Loan Hand Money` (adaptativo al tema o colores personalizados).
  static Widget loanHandMoney(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => LoanHandMoneyIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Calendar Schedule Pay` (adaptativo al tema o colores personalizados).
  static Widget calendarSchedulePay(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CalendarSchedulePayIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Promissory Note` (adaptativo al tema o colores personalizados).
  static Widget promissoryNote(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => PromissoryNoteIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Loan Calculator` (adaptativo al tema o colores personalizados).
  static Widget loanCalculator(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => LoanCalculatorIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Collateral Asset` (adaptativo al tema o colores personalizados).
  static Widget collateralAsset(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CollateralAssetIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Overdue Clock Alert` (adaptativo al tema o colores personalizados).
  static Widget overdueClockAlert(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => OverdueClockAlertIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Interest Rate Badge` (adaptativo al tema o colores personalizados).
  static Widget interestRateBadge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => InterestRateBadgeIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Credit Score Gauge` (adaptativo al tema o colores personalizados).
  static Widget creditScoreGauge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CreditScoreGaugeIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Id Card Kyc` (adaptativo al tema o colores personalizados).
  static Widget idCardKyc(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => IdCardKycIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Collector Route` (adaptativo al tema o colores personalizados).
  static Widget collectorRoute(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CollectorRouteIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Vault Capital` (adaptativo al tema o colores personalizados).
  static Widget vaultCapital(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => VaultCapitalIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🔧 Taller de Microsoldadura & Electrónica
  /// Icono vectorial bi-tonal `Soldering Iron` (adaptativo al tema o colores personalizados).
  static Widget solderingIron(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SolderingIronIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Microscope Lab` (adaptativo al tema o colores personalizados).
  static Widget microscopeLab(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => MicroscopeLabIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Circuit Board Pcb` (adaptativo al tema o colores personalizados).
  static Widget circuitBoardPcb(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => CircuitBoardPcbIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Smartphone Repair` (adaptativo al tema o colores personalizados).
  static Widget smartphoneRepair(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SmartphoneRepairIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Diagnostic Checklist` (adaptativo al tema o colores personalizados).
  static Widget diagnosticChecklist(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => DiagnosticChecklistIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Warranty Seal` (adaptativo al tema o colores personalizados).
  static Widget warrantySeal(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => WarrantySealIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal `Spare Parts Box` (adaptativo al tema o colores personalizados).
  static Widget sparePartsBox(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) => SparePartsBoxIcon(
        key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  // 🪙 Criptomonedas Populares de Pago
  /// Icono vectorial oficial `Bitcoin` (colores oficiales fijos de marca).
  static Widget bitcoin(
          {double size = 24.0, String? semanticLabel, Key? key}) => BitcoinIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Tether Usdt` (colores oficiales fijos de marca).
  static Widget tetherUsdt(
          {double size = 24.0, String? semanticLabel, Key? key}) => TetherUsdtIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Usdc` (colores oficiales fijos de marca).
  static Widget usdc({double size = 24.0, String? semanticLabel, Key? key}) => UsdcIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Ethereum` (colores oficiales fijos de marca).
  static Widget ethereum(
          {double size = 24.0, String? semanticLabel, Key? key}) => EthereumIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Solana` (colores oficiales fijos de marca).
  static Widget solana({double size = 24.0, String? semanticLabel, Key? key}) => SolanaIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Binance` (colores oficiales fijos de marca).
  static Widget binance(
          {double size = 24.0, String? semanticLabel, Key? key}) => BinanceIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Tron Trx` (colores oficiales fijos de marca).
  static Widget tronTrx(
          {double size = 24.0, String? semanticLabel, Key? key}) => TronTrxIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Litecoin` (colores oficiales fijos de marca).
  static Widget litecoin(
          {double size = 24.0, String? semanticLabel, Key? key}) => LitecoinIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  // 🇧🇴 Billeteras Virtuales (Bolivia & LatAm)
  /// Icono vectorial oficial `Yape Bolivia` (colores oficiales fijos de marca).
  static Widget yapeBolivia(
          {double size = 24.0, String? semanticLabel, Key? key}) => YapeBoliviaIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Tigo Money` (colores oficiales fijos de marca).
  static Widget tigoMoney(
          {double size = 24.0, String? semanticLabel, Key? key}) => TigoMoneyIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Yolo Pago` (colores oficiales fijos de marca).
  static Widget yoloPago(
          {double size = 24.0, String? semanticLabel, Key? key}) => YoloPagoIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Altoke` (colores oficiales fijos de marca).
  static Widget altoke({double size = 24.0, String? semanticLabel, Key? key}) => AltokeIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Yasta` (colores oficiales fijos de marca).
  static Widget yasta({double size = 24.0, String? semanticLabel, Key? key}) => YastaIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Bille Bnb` (colores oficiales fijos de marca).
  static Widget billeBnb(
          {double size = 24.0, String? semanticLabel, Key? key}) => BilleBnbIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Koin Bmsc` (colores oficiales fijos de marca).
  static Widget koinBmsc(
          {double size = 24.0, String? semanticLabel, Key? key}) => KoinBmscIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Movilink` (colores oficiales fijos de marca).
  static Widget movilink(
          {double size = 24.0, String? semanticLabel, Key? key}) => MovilinkIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Takenos` (colores oficiales fijos de marca).
  static Widget takenos(
          {double size = 24.0, String? semanticLabel, Key? key}) => TakenosIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Meru` (colores oficiales fijos de marca).
  static Widget meru({double size = 24.0, String? semanticLabel, Key? key}) => MeruIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial `Redot Pay` (colores oficiales fijos de marca).
  static Widget redotPay(
          {double size = 24.0, String? semanticLabel, Key? key}) => RedotPayIcon(
        key: key, size: size,
        semanticLabel: semanticLabel,
      );
  /// Icono vectorial oficial de Pix Brasil (colores oficiales fijos de marca).
  static Widget pix({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      PixIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Mercado Pago (colores oficiales fijos de marca).
  static Widget mercadoPago({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      MercadoPagoIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Nubank (colores oficiales fijos de marca).
  static Widget nubank({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      NubankIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Nequi Colombia (colores oficiales fijos de marca).
  static Widget nequi({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      NequiIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de PSE Colombia (colores oficiales fijos de marca).
  static Widget pse({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      PseIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Plin Perú (colores oficiales fijos de marca).
  static Widget plin({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      PlinIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Yape Perú (colores oficiales fijos de marca).
  static Widget yapePeru({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      YapePeruIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de MODO Argentina (colores oficiales fijos de marca).
  static Widget modo({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      ModoIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Ualá (colores oficiales fijos de marca).
  static Widget uala({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      UalaIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de OXXO Pay México (colores oficiales fijos de marca).
  static Widget oxxoPay({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      OxxoPayIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  // 💻 Desarrollo, Backend & DevOps
  /// Icono vectorial oficial de Supabase (colores oficiales fijos de marca).
  static Widget supabase({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      SupabaseIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de AWS (adaptativo al tema o colores personalizados).
  static Widget aws({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      AwsIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Google Cloud (colores oficiales fijos de marca).
  static Widget googleCloud({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      GoogleCloudIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial de Docker (azul #2496ED o color personalizado).
  static Widget docker({
    double size = 24.0,
    Color? color,
    String? semanticLabel,
    Key? key,
  }) =>
      DockerIcon(
        key: key,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Rama Git (git branch, adaptativo al tema o colores personalizados).
  static Widget gitBranch({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      GitBranchIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de API / Webhook (adaptativo al tema o colores personalizados).
  static Widget apiWebhook({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ApiWebhookIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de PostgreSQL (adaptativo al tema o colores personalizados).
  static Widget postgresDb({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      PostgresDbIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de SQLite (adaptativo al tema o colores personalizados).
  static Widget sqliteDb({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      SqliteDbIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Notificación Push Móvil (adaptativo al tema o colores personalizados).
  static Widget pushNotification({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      PushNotificationIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial oficial del logotipo de Flutter (colores oficiales fijos de marca).
  static Widget flutterLogo({
    double size = 24.0,
    String? semanticLabel,
    Key? key,
  }) =>
      FlutterLogoIcon(
        key: key,
        size: size,
        semanticLabel: semanticLabel,
      );

  // 🏠 Inmobiliaria & Servicios
  /// Icono vectorial bi-tonal de Llave y Propiedad Inmobiliaria (adaptativo al tema o colores personalizados).
  static Widget houseKey({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      HouseKeyIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Edificio de Departamentos (adaptativo al tema o colores personalizados).
  static Widget apartmentBuilding({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      ApartmentBuildingIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Plano Arquitectónico (adaptativo al tema o colores personalizados).
  static Widget blueprintPlan({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      BlueprintPlanIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Estrella de Calificación / Reseña (adaptativo al tema o colores personalizados).
  static Widget starRating({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      StarRatingIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );

  /// Icono vectorial bi-tonal de Soporte y Atención al Cliente (adaptativo al tema o colores personalizados).
  static Widget supportHeadset({
    double size = 24.0,
    Color? color,
    Color? secondaryColor,
    String? semanticLabel,
    Key? key,
  }) =>
      SupportHeadsetIcon(
        key: key,
        size: size,
        color: color,
        secondaryColor: secondaryColor,
        semanticLabel: semanticLabel,
      );
}
