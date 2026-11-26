import 'package:flutter/widgets.dart';

import '../utils/native_ui_helpers.dart';
import 'ai/ai.dart';
import 'automotive/automotive.dart';
import 'business/business.dart';
import 'cloud/cloud.dart';
import 'crypto/crypto.dart';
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
import 'repair/repair.dart';
import 'security/security.dart';
import 'smarthome/smarthome.dart';
import 'social/social.dart';
import 'system/system.dart';
import 'travel/travel.dart';
import 'wallets/wallets.dart';

/// Catálogo centralizado de acceso a los 160 iconos vectoriales nativos.
///
/// Permite autocompletado nativo en el IDE mediante `NativeIcons.nombre(...)`,
/// personalización de tamaño, color principal (`color`), secundario (`secondaryColor`),
/// etiqueta de accesibilidad (`semanticLabel`), y adaptación bi-tonal viva
/// predeterminada en Modo Claro / plana en Modo Oscuro.
abstract class NativeIcons {
  // 🤖 Inteligencia Artificial & GenAI
  static Widget brainAi(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BrainAiIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget botMessage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BotMessageIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget wandMagic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WandMagicIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget cpuChip(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CpuChipIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget aiVoiceMic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: AiVoiceMicIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget aiSearchSparkle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: AiSearchSparkleIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🔒 Biometría & Seguridad
  static Widget fingerprintScan(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FingerprintScanIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget faceId(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FaceIdIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget keyholeLock(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: KeyholeLockIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget shieldCheck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ShieldCheckIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget passkey(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PasskeyIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🏠 Domótica & Smart Home
  static Widget smartLock(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SmartLockIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget lightBulbSmart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LightBulbSmartIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget thermometerSmart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ThermometerSmartIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget solarPanel(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SolarPanelIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🏋️ Salud, Fitness & Deportes
  static Widget dumbbell(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DumbbellIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget flameKcal(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FlameKcalIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget waterDrop(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WaterDropIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget trophyAward(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TrophyAwardIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 📦 Logística & Envíos
  static Widget packageBox(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PackageBoxIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget qrScanner(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: QrScannerIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget locationRadar(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LocationRadarIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🔥 Firebase & Nube
  static Widget firebase(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FirebaseIcon(key: key, size: size));

  static Widget firestore(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FirestoreIcon(key: key, size: size));

  static Widget firebaseAuth(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FirebaseAuthIcon(key: key, size: size));

  static Widget cloudStorage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CloudStorageIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget databaseDisabled({
    double size = 24.0,
    Color? color,
    Color? disabledColor,
    String? semanticLabel,
    Key? key,
  }) =>
      wrapWithSemantics(
        semanticLabel: semanticLabel,
        child: DatabaseDisabledIcon(
          key: key,
          size: size,
          color: color,
          disabledColor: disabledColor,
        ),
      );

  static Widget cloudOfflineSaved(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CloudOfflineSavedIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 📱 Redes Sociales & Autenticación
  static Widget google({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: GoogleIcon(key: key, size: size));

  static Widget facebook(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FacebookIcon(key: key, size: size));

  static Widget apple(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: AppleIcon(key: key, size: size, color: color));

  static Widget github(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: GitHubIcon(key: key, size: size, color: color));

  static Widget instagram(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: InstagramIcon(key: key, size: size));

  static Widget twitterX(
          {double size = 24.0,
          Color? color,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TwitterXIcon(key: key, size: size, color: color));

  static Widget linkedin(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LinkedInIcon(key: key, size: size));

  static Widget tiktok({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TikTokIcon(key: key, size: size));

  static Widget whatsapp(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WhatsAppIcon(key: key, size: size));

  static Widget youtube(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: YouTubeIcon(key: key, size: size));

  // 💳 Pasarelas de Pago
  static Widget visa({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel, child: VisaIcon(key: key, size: size));

  static Widget mastercard(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MastercardIcon(key: key, size: size));

  static Widget paypal({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PayPalIcon(key: key, size: size));

  // ✦ Sistema & UI
  static Widget sparkles(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SparklesIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🏗️ Ingeniería & Construcción
  static Widget hardhatWorker(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: HardhatWorkerIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget workCrew(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WorkCrewIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget excavator(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ExcavatorIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget dumpTruck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DumpTruckIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget tractor(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TractorIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget engineeringTools(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: EngineeringToolsIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🎵 Música & Controles
  static Widget musicSheet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MusicSheetIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget musicChords(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MusicChordsIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget playControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PlayControlIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget pauseControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PauseControlIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget stopControl(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: StopControlIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget guitarAcoustic(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: GuitarAcousticIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget pianoKeys(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PianoKeysIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget microphoneStage(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MicrophoneStageIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget metronomeBeat(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MetronomeBeatIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget transposePitch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TransposePitchIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget setlistQueue(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SetlistQueueIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget capoClip(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CapoClipIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget musicStandPresentation(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MusicStandPresentationIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // ⚽ Deportes & Fútbol
  static Widget soccerBall(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SoccerBallIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget soccerPlayer(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SoccerPlayerIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget soccerTeam(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SoccerTeamIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget yellowCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: YellowCardIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget redCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RedCardIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget refereeCard(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RefereeCardIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget refereeWhistle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RefereeWhistleIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget matchCalendar(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MatchCalendarIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget tournamentBracket(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TournamentBracketIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget standingsPodium(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: StandingsPodiumIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget scoreboardLive(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ScoreboardLiveIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget soccerField(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SoccerFieldIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget goalNet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: GoalNetIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget playerSubstitution(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PlayerSubstitutionIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget matchStopwatch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MatchStopwatchIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget clubCrest(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ClubCrestIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 💊 Farmacia & Salud
  static Widget pill(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PillIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget syringe(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SyringeIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget stethoscope(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: StethoscopeIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget firstAidKit(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FirstAidKitIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget hospitalBuilding(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: HospitalBuildingIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget medicineBottle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MedicineBottleIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🛒 Comercio Electrónico
  static Widget shoppingBag(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ShoppingBagIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget shoppingCart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ShoppingCartIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget tagDiscount(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TagDiscountIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget deliveryTruck(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DeliveryTruckIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget barcodeQr(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BarcodeQrIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🍔 Gastronomía & Delivery
  static Widget restaurantPlate(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RestaurantPlateIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget burgerPizza(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BurgerPizzaIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget coffeeCup(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CoffeeCupIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget deliveryMotorcycle(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DeliveryMotorcycleIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget chefHat(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ChefHatIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 💼 Finanzas & Cripto
  static Widget wallet(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WalletIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget piggyBank(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PiggyBankIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget bitcoinCrypto(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BitcoinCryptoIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget trendingChart(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TrendingChartIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget bankBuilding(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BankBuildingIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // ✈️ Viajes & Turismo
  static Widget airplane(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: AirplaneIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget suitcase(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SuitcaseIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget mapPin(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MapPinIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget compass(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CompassIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget hotelBed(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: HotelBedIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🎓 Educación & Cursos
  static Widget graduationCap(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: GraduationCapIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget bookOpen(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BookOpenIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget certificateAward(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CertificateAwardIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget ideaBulb(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: IdeaBulbIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🚗 Automotriz & Movilidad
  static Widget car(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CarIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget fuelGas(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: FuelGasIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget speedometer(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SpeedometerIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget carKey(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CarKeyIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 👥 Gestión de Negocios, Clientes & Servicios
  static Widget clientDirectory(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ClientDirectoryIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget phoneCallContact(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PhoneCallContactIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget workOrderTool(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WorkOrderToolIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget receiptBill(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ReceiptBillIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget debtAlertBadge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DebtAlertBadgeIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget storeBranch(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: StoreBranchIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget cashRegister(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CashRegisterIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget qrPayment(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: QrPaymentIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget cashPayment(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CashPaymentIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget thermalPrinter(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ThermalPrinterIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget roleUserShield(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RoleUserShieldIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget exportReportPdf(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: ExportReportPdfIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 💰 Control de Préstamos & Microfinanzas
  static Widget loanHandMoney(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LoanHandMoneyIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget calendarSchedulePay(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CalendarSchedulePayIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget promissoryNote(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: PromissoryNoteIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget loanCalculator(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LoanCalculatorIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget collateralAsset(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CollateralAssetIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget overdueClockAlert(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: OverdueClockAlertIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget interestRateBadge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: InterestRateBadgeIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget creditScoreGauge(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CreditScoreGaugeIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget idCardKyc(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: IdCardKycIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget collectorRoute(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CollectorRouteIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget vaultCapital(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: VaultCapitalIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🔧 Taller de Microsoldadura & Electrónica
  static Widget solderingIron(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SolderingIronIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget microscopeLab(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MicroscopeLabIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget circuitBoardPcb(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: CircuitBoardPcbIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget smartphoneRepair(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SmartphoneRepairIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget diagnosticChecklist(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: DiagnosticChecklistIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget warrantySeal(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: WarrantySealIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  static Widget sparePartsBox(
          {double size = 24.0,
          Color? color,
          Color? secondaryColor,
          String? semanticLabel,
          Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SparePartsBoxIcon(
              key: key,
              size: size,
              color: color,
              secondaryColor: secondaryColor));

  // 🪙 Criptomonedas Populares de Pago
  static Widget bitcoin(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BitcoinIcon(key: key, size: size));

  static Widget tetherUsdt(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TetherUsdtIcon(key: key, size: size));

  static Widget usdc({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel, child: UsdcIcon(key: key, size: size));

  static Widget ethereum(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: EthereumIcon(key: key, size: size));

  static Widget solana({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: SolanaIcon(key: key, size: size));

  static Widget binance(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BinanceIcon(key: key, size: size));

  static Widget tronTrx(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TronTrxIcon(key: key, size: size));

  static Widget litecoin(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: LitecoinIcon(key: key, size: size));

  // 🇧🇴 Billeteras Virtuales (Bolivia & LatAm)
  static Widget yapeBolivia(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: YapeBoliviaIcon(key: key, size: size));

  static Widget tigoMoney(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TigoMoneyIcon(key: key, size: size));

  static Widget yoloPago(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: YoloPagoIcon(key: key, size: size));

  static Widget altoke({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: AltokeIcon(key: key, size: size));

  static Widget yasta({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel, child: YastaIcon(key: key, size: size));

  static Widget billeBnb(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: BilleBnbIcon(key: key, size: size));

  static Widget koinBmsc(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: KoinBmscIcon(key: key, size: size));

  static Widget movilink(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: MovilinkIcon(key: key, size: size));

  static Widget takenos(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: TakenosIcon(key: key, size: size));

  static Widget meru({double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel, child: MeruIcon(key: key, size: size));

  static Widget redotPay(
          {double size = 24.0, String? semanticLabel, Key? key}) =>
      wrapWithSemantics(
          semanticLabel: semanticLabel,
          child: RedotPayIcon(key: key, size: size));
}
