import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<Widget> buildAll215Icons() => [
        // IA & GenAI (14)
        NativeIcons.brainAi(),
        NativeIcons.botMessage(),
        NativeIcons.wandMagic(),
        NativeIcons.cpuChip(),
        NativeIcons.aiVoiceMic(),
        NativeIcons.aiSearchSparkle(),
        NativeIcons.openAi(),
        NativeIcons.claudeAi(),
        NativeIcons.geminiSpark(),
        NativeIcons.aiAgent(),
        NativeIcons.promptTerminal(),
        NativeIcons.imageGenerateAi(),
        NativeIcons.codeAssistAi(),
        NativeIcons.documentSummaryAi(),
        // Biometría & Seguridad (4)
        NativeIcons.fingerprintScan(),
        NativeIcons.faceId(),
        NativeIcons.keyholeLock(),
        NativeIcons.passkey(),
        // Sistema & UI (12)
        NativeIcons.shieldCheck(),
        NativeIcons.sparkles(),
        NativeIcons.themeSunMoon(),
        NativeIcons.languageGlobe(),
        NativeIcons.wifiOffline(),
        NativeIcons.bellNotification(),
        NativeIcons.filterSliders(),
        NativeIcons.verifiedBadge(),
        NativeIcons.crownPro(),
        NativeIcons.copyClipboard(),
        NativeIcons.shareNodes(),
        NativeIcons.exportExcelCsv(),
        // Domótica & Smart Home (4)
        NativeIcons.smartLock(),
        NativeIcons.lightBulbSmart(),
        NativeIcons.thermometerSmart(),
        NativeIcons.solarPanel(),
        // Salud & Fitness (7)
        NativeIcons.dumbbell(),
        NativeIcons.flameKcal(),
        NativeIcons.waterDrop(),
        NativeIcons.trophyAward(),
        NativeIcons.sleepMoon(),
        NativeIcons.stepsWalk(),
        NativeIcons.nutritionApple(),
        // Logística & GPS (3)
        NativeIcons.packageBox(),
        NativeIcons.qrScanner(),
        NativeIcons.locationRadar(),
        // Nube & Sync (6)
        NativeIcons.firebase(),
        NativeIcons.firestore(),
        NativeIcons.firebaseAuth(),
        NativeIcons.cloudStorage(),
        NativeIcons.databaseDisabled(),
        NativeIcons.cloudOfflineSaved(),
        // Redes Sociales & Auth (10)
        NativeIcons.google(),
        NativeIcons.facebook(),
        NativeIcons.apple(),
        NativeIcons.github(),
        NativeIcons.instagram(),
        NativeIcons.twitterX(),
        NativeIcons.linkedin(),
        NativeIcons.tiktok(),
        NativeIcons.whatsapp(),
        NativeIcons.youtube(),
        // Pasarelas de Pago (9)
        NativeIcons.visa(),
        NativeIcons.mastercard(),
        NativeIcons.paypal(),
        NativeIcons.applePay(),
        NativeIcons.googlePay(),
        NativeIcons.stripe(),
        NativeIcons.wise(),
        NativeIcons.revolut(),
        NativeIcons.zelle(),
        // Ingeniería (6)
        NativeIcons.hardhatWorker(),
        NativeIcons.workCrew(),
        NativeIcons.excavator(),
        NativeIcons.dumpTruck(),
        NativeIcons.tractor(),
        NativeIcons.engineeringTools(),
        // Música (13)
        NativeIcons.musicSheet(),
        NativeIcons.musicChords(),
        NativeIcons.playControl(),
        NativeIcons.pauseControl(),
        NativeIcons.stopControl(),
        NativeIcons.guitarAcoustic(),
        NativeIcons.pianoKeys(),
        NativeIcons.microphoneStage(),
        NativeIcons.metronomeBeat(),
        NativeIcons.transposePitch(),
        NativeIcons.setlistQueue(),
        NativeIcons.capoClip(),
        NativeIcons.musicStandPresentation(),
        // Fútbol (16)
        NativeIcons.soccerBall(),
        NativeIcons.soccerPlayer(),
        NativeIcons.soccerTeam(),
        NativeIcons.yellowCard(),
        NativeIcons.redCard(),
        NativeIcons.refereeCard(),
        NativeIcons.refereeWhistle(),
        NativeIcons.matchCalendar(),
        NativeIcons.tournamentBracket(),
        NativeIcons.standingsPodium(),
        NativeIcons.scoreboardLive(),
        NativeIcons.soccerField(),
        NativeIcons.goalNet(),
        NativeIcons.playerSubstitution(),
        NativeIcons.matchStopwatch(),
        NativeIcons.clubCrest(),
        // Farmacia & Salud (9)
        NativeIcons.pill(),
        NativeIcons.syringe(),
        NativeIcons.stethoscope(),
        NativeIcons.firstAidKit(),
        NativeIcons.hospitalBuilding(),
        NativeIcons.medicineBottle(),
        NativeIcons.ecgHeart(),
        NativeIcons.doctorVideoCall(),
        NativeIcons.ambulance(),
        // Comercio Electrónico (5)
        NativeIcons.shoppingBag(),
        NativeIcons.shoppingCart(),
        NativeIcons.tagDiscount(),
        NativeIcons.deliveryTruck(),
        NativeIcons.barcodeQr(),
        // Gastronomía (5)
        NativeIcons.restaurantPlate(),
        NativeIcons.burgerPizza(),
        NativeIcons.coffeeCup(),
        NativeIcons.deliveryMotorcycle(),
        NativeIcons.chefHat(),
        // Finanzas (5)
        NativeIcons.wallet(),
        NativeIcons.piggyBank(),
        NativeIcons.bitcoinCrypto(),
        NativeIcons.trendingChart(),
        NativeIcons.bankBuilding(),
        // Viajes (5)
        NativeIcons.airplane(),
        NativeIcons.suitcase(),
        NativeIcons.mapPin(),
        NativeIcons.compass(),
        NativeIcons.hotelBed(),
        // Educación (4)
        NativeIcons.graduationCap(),
        NativeIcons.bookOpen(),
        NativeIcons.certificateAward(),
        NativeIcons.ideaBulb(),
        // Automotriz (4)
        NativeIcons.car(),
        NativeIcons.fuelGas(),
        NativeIcons.speedometer(),
        NativeIcons.carKey(),
        // Negocios & POS (12)
        NativeIcons.clientDirectory(),
        NativeIcons.phoneCallContact(),
        NativeIcons.workOrderTool(),
        NativeIcons.receiptBill(),
        NativeIcons.debtAlertBadge(),
        NativeIcons.storeBranch(),
        NativeIcons.cashRegister(),
        NativeIcons.qrPayment(),
        NativeIcons.cashPayment(),
        NativeIcons.thermalPrinter(),
        NativeIcons.roleUserShield(),
        NativeIcons.exportReportPdf(),
        // Préstamos & Microfinanzas (11)
        NativeIcons.loanHandMoney(),
        NativeIcons.calendarSchedulePay(),
        NativeIcons.promissoryNote(),
        NativeIcons.loanCalculator(),
        NativeIcons.collateralAsset(),
        NativeIcons.overdueClockAlert(),
        NativeIcons.interestRateBadge(),
        NativeIcons.creditScoreGauge(),
        NativeIcons.idCardKyc(),
        NativeIcons.collectorRoute(),
        NativeIcons.vaultCapital(),
        // Taller & Microsoldadura (7)
        NativeIcons.solderingIron(),
        NativeIcons.microscopeLab(),
        NativeIcons.circuitBoardPcb(),
        NativeIcons.smartphoneRepair(),
        NativeIcons.diagnosticChecklist(),
        NativeIcons.warrantySeal(),
        NativeIcons.sparePartsBox(),
        // Criptomonedas (8)
        NativeIcons.bitcoin(),
        NativeIcons.tetherUsdt(),
        NativeIcons.usdc(),
        NativeIcons.ethereum(),
        NativeIcons.solana(),
        NativeIcons.binance(),
        NativeIcons.tronTrx(),
        NativeIcons.litecoin(),
        // Billeteras Bolivia & LatAm (21)
        NativeIcons.yapeBolivia(),
        NativeIcons.tigoMoney(),
        NativeIcons.yoloPago(),
        NativeIcons.altoke(),
        NativeIcons.yasta(),
        NativeIcons.billeBnb(),
        NativeIcons.koinBmsc(),
        NativeIcons.movilink(),
        NativeIcons.takenos(),
        NativeIcons.meru(),
        NativeIcons.redotPay(),
        NativeIcons.pix(),
        NativeIcons.mercadoPago(),
        NativeIcons.nubank(),
        NativeIcons.nequi(),
        NativeIcons.pse(),
        NativeIcons.plin(),
        NativeIcons.yapePeru(),
        NativeIcons.modo(),
        NativeIcons.uala(),
        NativeIcons.oxxoPay(),
        // Desarrollo, Backend & DevOps (10)
        NativeIcons.supabase(),
        NativeIcons.aws(),
        NativeIcons.googleCloud(),
        NativeIcons.docker(),
        NativeIcons.gitBranch(),
        NativeIcons.apiWebhook(),
        NativeIcons.postgresDb(),
        NativeIcons.sqliteDb(),
        NativeIcons.pushNotification(),
        NativeIcons.flutterLogo(),
        // Inmobiliaria & Servicios (5)
        NativeIcons.houseKey(),
        NativeIcons.apartmentBuilding(),
        NativeIcons.blueprintPlan(),
        NativeIcons.starRating(),
        NativeIcons.supportHeadset(),
      ];

  group('Catálogo de 215 Iconos Vectoriales Nativos', () {
    testWidgets('Los 215 iconos renderizan en modo claro y oscuro sin MaterialApp',
        (WidgetTester tester) async {
      final icons = buildAll215Icons();
      expect(icons.length, 215);

      for (final brightness in [Brightness.light, Brightness.dark]) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: MediaQueryData(
                size: const Size(800, 2000),
                platformBrightness: brightness,
              ),
              child: NativeUiTheme(
                data: NativeUiThemeData(brightness: brightness),
                child: SingleChildScrollView(
                  child: Wrap(children: icons),
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets(
        'semanticLabel funciona tanto en NativeIcons.* como en clases individuales',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              NativeIcons.brainAi(semanticLabel: 'Catalog Brain'),
              const BrainAiIcon(semanticLabel: 'Direct Brain'),
              const YapeBoliviaIcon(semanticLabel: 'Direct Yape'),
              const OpenAiIcon(semanticLabel: 'Direct OpenAI'),
              const SupabaseIcon(semanticLabel: 'Direct Supabase'),
              const HouseKeyIcon(semanticLabel: 'Direct House Key'),
            ],
          ),
        ),
      );

      expect(find.bySemanticsLabel('Catalog Brain'), findsOneWidget);
      expect(find.bySemanticsLabel('Direct Brain'), findsOneWidget);
      expect(find.bySemanticsLabel('Direct Yape'), findsOneWidget);
      expect(find.bySemanticsLabel('Direct OpenAI'), findsOneWidget);
      expect(find.bySemanticsLabel('Direct Supabase'), findsOneWidget);
      expect(find.bySemanticsLabel('Direct House Key'), findsOneWidget);
    });
  });
}
