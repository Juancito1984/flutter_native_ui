import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

void main() {
  group('Iconos Vectoriales Nativos - Categorías Básicas', () {
    testWidgets('FirebaseIcon renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: FirebaseIcon(size: 36))),
      );
      expect(find.byType(FirebaseIcon), findsOneWidget);
    });

    testWidgets('GoogleIcon renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: GoogleIcon(size: 36))),
      );
      expect(find.byType(GoogleIcon), findsOneWidget);
    });

    testWidgets('ShieldCheckIcon renders correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShieldCheckIcon(size: 36))),
      );
      expect(find.byType(ShieldCheckIcon), findsOneWidget);
    });

    testWidgets('VisaIcon renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: VisaIcon(size: 36))),
      );
      expect(find.byType(VisaIcon), findsOneWidget);
    });
  });

  group('Catálogo Centralizado - NativeIcons y NativeAnimations', () {
    testWidgets('NativeIcons factory methods render correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeIcons.brainAi(size: 36),
                NativeIcons.firebase(size: 36),
                NativeIcons.google(size: 36),
                NativeIcons.smartLock(size: 36),
                NativeIcons.dumbbell(size: 36),
                NativeIcons.packageBox(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(BrainAiIcon), findsOneWidget);
      expect(find.byType(FirebaseIcon), findsOneWidget);
      expect(find.byType(GoogleIcon), findsOneWidget);
      expect(find.byType(SmartLockIcon), findsOneWidget);
      expect(find.byType(DumbbellIcon), findsOneWidget);
      expect(find.byType(PackageBoxIcon), findsOneWidget);
    });

    testWidgets('NativeAnimations factory methods render correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(size: 48),
                NativeAnimations.cloudSync(size: 48),
                NativeAnimations.fingerprintScan(size: 48),
                NativeAnimations.creditCardNfc(width: 64, height: 42),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(NativeAiThinkingOrbit), findsOneWidget);
      expect(find.byType(NativeCloudSync), findsOneWidget);
      expect(find.byType(NativeFingerprintScan), findsOneWidget);
      expect(find.byType(NativeCreditCardNfc), findsOneWidget);
    });
  });

  group('Iconos Vectoriales Nativos - Nuevas Categorías (v1.1.0)', () {
    testWidgets('Iconos de Inteligencia Artificial renderizan correctamente',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                BrainAiIcon(size: 36),
                BotMessageIcon(size: 36),
                WandMagicIcon(size: 36),
                CpuChipIcon(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(BrainAiIcon), findsOneWidget);
      expect(find.byType(BotMessageIcon), findsOneWidget);
      expect(find.byType(WandMagicIcon), findsOneWidget);
      expect(find.byType(CpuChipIcon), findsOneWidget);
    });

    testWidgets('Iconos de Biometría & Seguridad renderizan correctamente',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                FingerprintScanIcon(size: 36),
                FaceIdIcon(size: 36),
                KeyholeLockIcon(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(FingerprintScanIcon), findsOneWidget);
      expect(find.byType(FaceIdIcon), findsOneWidget);
      expect(find.byType(KeyholeLockIcon), findsOneWidget);
    });

    testWidgets('Iconos de Domótica & Smart Home renderizan correctamente',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                SmartLockIcon(size: 36),
                LightBulbSmartIcon(size: 36),
                ThermometerSmartIcon(size: 36),
                SolarPanelIcon(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(SmartLockIcon), findsOneWidget);
      expect(find.byType(LightBulbSmartIcon), findsOneWidget);
      expect(find.byType(ThermometerSmartIcon), findsOneWidget);
      expect(find.byType(SolarPanelIcon), findsOneWidget);
    });

    testWidgets('Iconos de Fitness & Deportes renderizan correctamente',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                DumbbellIcon(size: 36),
                FlameKcalIcon(size: 36),
                WaterDropIcon(size: 36),
                TrophyAwardIcon(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(DumbbellIcon), findsOneWidget);
      expect(find.byType(FlameKcalIcon), findsOneWidget);
      expect(find.byType(WaterDropIcon), findsOneWidget);
      expect(find.byType(TrophyAwardIcon), findsOneWidget);
    });

    testWidgets('Iconos de Logística & Envíos renderizan correctamente',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                PackageBoxIcon(size: 36),
                QrScannerIcon(size: 36),
                LocationRadarIcon(size: 36),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(PackageBoxIcon), findsOneWidget);
      expect(find.byType(QrScannerIcon), findsOneWidget);
      expect(find.byType(LocationRadarIcon), findsOneWidget);
    });
  });

  group('Animaciones Nativas - Nuevas Animaciones (v1.1.0)', () {
    testWidgets('NativeAiThinkingOrbit animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
            home: Scaffold(body: NativeAiThinkingOrbit(size: 48))),
      );
      expect(find.byType(NativeAiThinkingOrbit), findsOneWidget);
    });

    testWidgets('NativeTypingIndicator animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
            home: Scaffold(body: NativeTypingIndicator(size: 36))),
      );
      expect(find.byType(NativeTypingIndicator), findsOneWidget);
    });

    testWidgets('NativeFingerprintScan animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
            home: Scaffold(body: NativeFingerprintScan(size: 48))),
      );
      expect(find.byType(NativeFingerprintScan), findsOneWidget);
    });

    testWidgets('NativeCreditCardNfc animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
            home: Scaffold(body: NativeCreditCardNfc(width: 64, height: 42))),
      );
      expect(find.byType(NativeCreditCardNfc), findsOneWidget);
    });

    testWidgets('NativeWaterWaveFill animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: NativeWaterWaveFill(size: 48))),
      );
      expect(find.byType(NativeWaterWaveFill), findsOneWidget);
    });

    testWidgets('NativeTruckMoving animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: NativeTruckMoving(size: 48))),
      );
      expect(find.byType(NativeTruckMoving), findsOneWidget);
    });

    testWidgets('NativeRadarPin animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: NativeRadarPin(size: 48))),
      );
      expect(find.byType(NativeRadarPin), findsOneWidget);
    });

    testWidgets('NativeRingProgress animates correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: NativeRingProgress(size: 48))),
      );
      expect(find.byType(NativeRingProgress), findsOneWidget);
    });
  });

  group('Nuevos Componentes - Negocios, Servicios y Préstamos', () {
    testWidgets('Iconos de Negocios y Clientes render correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeIcons.clientDirectory(size: 32),
                NativeIcons.phoneCallContact(size: 32),
                NativeIcons.workOrderTool(size: 32),
                NativeIcons.receiptBill(size: 32),
                NativeIcons.debtAlertBadge(size: 32),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(ClientDirectoryIcon), findsOneWidget);
      expect(find.byType(PhoneCallContactIcon), findsOneWidget);
      expect(find.byType(WorkOrderToolIcon), findsOneWidget);
      expect(find.byType(ReceiptBillIcon), findsOneWidget);
      expect(find.byType(DebtAlertBadgeIcon), findsOneWidget);
    });

    testWidgets('Iconos de Control de Préstamos render correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeIcons.loanHandMoney(size: 32),
                NativeIcons.calendarSchedulePay(size: 32),
                NativeIcons.promissoryNote(size: 32),
                NativeIcons.loanCalculator(size: 32),
                NativeIcons.collateralAsset(size: 32),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(LoanHandMoneyIcon), findsOneWidget);
      expect(find.byType(CalendarSchedulePayIcon), findsOneWidget);
      expect(find.byType(PromissoryNoteIcon), findsOneWidget);
      expect(find.byType(LoanCalculatorIcon), findsOneWidget);
      expect(find.byType(CollateralAssetIcon), findsOneWidget);
    });

    testWidgets('Animaciones de Negocios y Préstamos animate correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeAnimations.cashPaymentFlow(size: 48),
                NativeAnimations.loanProgressArc(size: 48),
                NativeAnimations.paidStamp(size: 48),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(NativeCashPaymentFlow), findsOneWidget);
      expect(find.byType(NativeLoanProgressArc), findsOneWidget);
      expect(find.byType(NativePaidStampAnimation), findsOneWidget);
    });
  });

  group('Cobertura Exhaustiva, Accesibilidad y Ciclo de Vida (v1.4.0)', () {
    List<Widget> buildAll160Icons() => [
          NativeIcons.brainAi(),
          NativeIcons.botMessage(),
          NativeIcons.wandMagic(),
          NativeIcons.cpuChip(),
          NativeIcons.aiVoiceMic(),
          NativeIcons.aiSearchSparkle(),
          NativeIcons.fingerprintScan(),
          NativeIcons.faceId(),
          NativeIcons.keyholeLock(),
          NativeIcons.shieldCheck(),
          NativeIcons.passkey(),
          NativeIcons.smartLock(),
          NativeIcons.lightBulbSmart(),
          NativeIcons.thermometerSmart(),
          NativeIcons.solarPanel(),
          NativeIcons.dumbbell(),
          NativeIcons.flameKcal(),
          NativeIcons.waterDrop(),
          NativeIcons.trophyAward(),
          NativeIcons.packageBox(),
          NativeIcons.qrScanner(),
          NativeIcons.locationRadar(),
          NativeIcons.firebase(),
          NativeIcons.firestore(),
          NativeIcons.firebaseAuth(),
          NativeIcons.cloudStorage(),
          NativeIcons.databaseDisabled(),
          NativeIcons.cloudOfflineSaved(),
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
          NativeIcons.visa(),
          NativeIcons.mastercard(),
          NativeIcons.paypal(),
          NativeIcons.sparkles(),
          NativeIcons.hardhatWorker(),
          NativeIcons.workCrew(),
          NativeIcons.excavator(),
          NativeIcons.dumpTruck(),
          NativeIcons.tractor(),
          NativeIcons.engineeringTools(),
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
          NativeIcons.pill(),
          NativeIcons.syringe(),
          NativeIcons.stethoscope(),
          NativeIcons.firstAidKit(),
          NativeIcons.hospitalBuilding(),
          NativeIcons.medicineBottle(),
          NativeIcons.shoppingBag(),
          NativeIcons.shoppingCart(),
          NativeIcons.tagDiscount(),
          NativeIcons.deliveryTruck(),
          NativeIcons.barcodeQr(),
          NativeIcons.restaurantPlate(),
          NativeIcons.burgerPizza(),
          NativeIcons.coffeeCup(),
          NativeIcons.deliveryMotorcycle(),
          NativeIcons.chefHat(),
          NativeIcons.wallet(),
          NativeIcons.piggyBank(),
          NativeIcons.bitcoinCrypto(),
          NativeIcons.trendingChart(),
          NativeIcons.bankBuilding(),
          NativeIcons.airplane(),
          NativeIcons.suitcase(),
          NativeIcons.mapPin(),
          NativeIcons.compass(),
          NativeIcons.hotelBed(),
          NativeIcons.graduationCap(),
          NativeIcons.bookOpen(),
          NativeIcons.certificateAward(),
          NativeIcons.ideaBulb(),
          NativeIcons.car(),
          NativeIcons.fuelGas(),
          NativeIcons.speedometer(),
          NativeIcons.carKey(),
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
          NativeIcons.solderingIron(),
          NativeIcons.microscopeLab(),
          NativeIcons.circuitBoardPcb(),
          NativeIcons.smartphoneRepair(),
          NativeIcons.diagnosticChecklist(),
          NativeIcons.warrantySeal(),
          NativeIcons.sparePartsBox(),
          NativeIcons.bitcoin(),
          NativeIcons.tetherUsdt(),
          NativeIcons.usdc(),
          NativeIcons.ethereum(),
          NativeIcons.solana(),
          NativeIcons.binance(),
          NativeIcons.tronTrx(),
          NativeIcons.litecoin(),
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
        ];

    List<Widget> buildAll48Animations() => [
          NativeAnimations.aiThinkingOrbit(),
          NativeAnimations.typingIndicator(),
          NativeAnimations.fingerprintScan(),
          NativeAnimations.creditCardNfc(),
          NativeAnimations.cryptoChartUp(),
          NativeAnimations.waterWaveFill(),
          NativeAnimations.truckMoving(),
          NativeAnimations.radarPin(),
          NativeAnimations.cloudSync(),
          NativeAnimations.dataUpload(),
          NativeAnimations.dataDownload(),
          NativeAnimations.databaseOffline(),
          NativeAnimations.cloudSyncSuccess(),
          NativeAnimations.loadingSpinner(),
          NativeAnimations.pulsingHeart(),
          NativeAnimations.pulseRipple(),
          NativeAnimations.bouncingDots(),
          NativeAnimations.successCheckmark(),
          NativeAnimations.errorCross(),
          NativeAnimations.waveBars(),
          NativeAnimations.confettiBurst(),
          NativeAnimations.shimmerButton(text: 'Pagar', onPressed: () {}),
          NativeAnimations.pulseBadge(
            count: '5',
            child: const Icon(Icons.notifications),
          ),
          NativeAnimations.skeletonShimmer(width: 120, height: 16),
          NativeAnimations.ringProgress(),
          NativeAnimations.liveBroadcastDot(),
          NativeAnimations.emptyStateFloat(),
          NativeAnimations.cartBadgePulse(),
          NativeAnimations.ideaBulbGlow(),
          NativeAnimations.excavatorDigging(),
          NativeAnimations.coffeeSteam(),
          NativeAnimations.soccerBallBounce(),
          NativeAnimations.matchTimerPulse(),
          NativeAnimations.audioEqualizer(),
          NativeAnimations.metronomeSwing(),
          NativeAnimations.autoScrollIndicator(),
          NativeAnimations.heartbeatPulse(),
          NativeAnimations.pillDrip(),
          NativeAnimations.flightTakeoff(),
          NativeAnimations.cashPaymentFlow(),
          NativeAnimations.qrPaymentScan(),
          NativeAnimations.receiptPrint(),
          NativeAnimations.loanProgressArc(),
          NativeAnimations.paidStamp(),
          NativeAnimations.overdueAlertPulse(),
          NativeAnimations.capitalGrowth(),
          NativeAnimations.solderingHeat(),
          NativeAnimations.diagnosticScan(),
        ];

    testWidgets('Los 160 iconos renderizan en modo claro y modo oscuro',
        (WidgetTester tester) async {
      final icons = buildAll160Icons();
      expect(icons.length, 160);

      for (final theme in [ThemeData.light(), ThemeData.dark()]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Scaffold(
              body: SingleChildScrollView(
                child: Wrap(children: icons),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('Las 48 animaciones renderizan y avanzan frames sin errores',
        (WidgetTester tester) async {
      final animations = buildAll48Animations();
      expect(animations.length, 48);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: Wrap(children: animations),
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pump(const Duration(milliseconds: 500));
      expect(
        find.descendant(
          of: find.byType(Wrap),
          matching: find.byType(AnimatedBuilder),
        ),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('semanticLabel expone nodos Semantics en iconos y animaciones',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeIcons.brainAi(semanticLabel: 'Icono IA'),
                NativeAnimations.cloudSync(semanticLabel: 'Sincronizando nube'),
                NativeAnimations.shimmerButton(
                  text: 'Confirmar',
                  semanticLabel: 'Botón confirmar pago',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.bySemanticsLabel('Icono IA'), findsOneWidget);
      expect(find.bySemanticsLabel('Sincronizando nube'), findsOneWidget);
      expect(find.bySemanticsLabel('Botón confirmar pago'), findsOneWidget);
    });

    testWidgets('Las animaciones respetan MediaQuery.disableAnimations',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: Column(
                children: [
                  NativeAnimations.aiThinkingOrbit(),
                  NativeAnimations.successCheckmark(),
                  NativeAnimations.pulseRipple(),
                  NativeAnimations.shimmerButton(
                    text: 'Acción',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // pumpAndSettle completa inmediatamente cuando ningún AnimationController está activo.
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'Las animaciones actualizan duration dinámicamente en didUpdateWidget',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(
                  duration: const Duration(milliseconds: 2000),
                ),
                NativeAnimations.pulsingHeart(
                  duration: const Duration(milliseconds: 1000),
                ),
                NativeAnimations.skeletonShimmer(
                  width: 100,
                  height: 16,
                  duration: const Duration(milliseconds: 1400),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(
                  duration: const Duration(milliseconds: 500),
                ),
                NativeAnimations.pulsingHeart(
                  duration: const Duration(milliseconds: 400),
                ),
                NativeAnimations.skeletonShimmer(
                  width: 100,
                  height: 16,
                  duration: const Duration(milliseconds: 600),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'Funciona 100% sin MaterialApp usando únicamente flutter/widgets.dart',
        (WidgetTester tester) async {
      var tapped = false;
      final icons = buildAll160Icons();

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(
              size: Size(800, 1200),
              platformBrightness: Brightness.dark,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Wrap(children: icons),
                  NativeAnimations.shimmerButton(
                    text: 'Continuar',
                    onPressed: () => tapped = true,
                  ),
                  NativeAnimations.pulseBadge(
                    count: '9',
                    child: NativeIcons.brainAi(),
                  ),
                  NativeAnimations.skeletonShimmer(width: 120, height: 16),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);

      await tester.tap(find.byType(NativeShimmerButton));
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('NativeUiTheme propaga paleta y brillo personalizados',
        (WidgetTester tester) async {
      const customPrimary = Color(0xFF00BFA5);
      const customSecondary = Color(0xFFFF6D00);
      ResolvedNativeUiColors? resolved;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: NativeUiTheme(
            data: const NativeUiThemeData(
              brightness: Brightness.dark,
              primaryColor: customPrimary,
              secondaryColor: customSecondary,
            ),
            child: Builder(
              builder: (context) {
                resolved = NativeUiTheme.resolve(context);
                return Column(
                  children: [
                    NativeIcons.botMessage(),
                    NativeAnimations.bouncingDots(),
                  ],
                );
              },
            ),
          ),
        ),
      );

      expect(resolved, isNotNull);
      expect(resolved!.isDark, isTrue);
      expect(resolved!.primary, customPrimary);
      expect(resolved!.secondary, customSecondary);
      expect(tester.takeException(), isNull);
    });
  });
}
