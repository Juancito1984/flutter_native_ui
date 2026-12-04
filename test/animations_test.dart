import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<Widget> buildAll63Animations() => [
        // IA & Voz (3)
        NativeAnimations.aiThinkingOrbit(),
        NativeAnimations.typingIndicator(),
        NativeAnimations.voiceWaveform(),
        NativeAnimations.aiSparkleReveal(),
        // Seguridad & Biometría (4)
        NativeAnimations.fingerprintScan(),
        NativeAnimations.faceIdScan(),
        NativeAnimations.shieldVerify(),
        NativeAnimations.otpPulse(),
        // Finanzas & Pagos (3)
        NativeAnimations.creditCardNfc(),
        NativeAnimations.cryptoChartUp(),
        NativeAnimations.transferArrows(),
        // Fitness (1)
        NativeAnimations.waterWaveFill(),
        // Logística (2)
        NativeAnimations.truckMoving(),
        NativeAnimations.radarPin(),
        // Nube & Sync (6)
        NativeAnimations.cloudSync(),
        NativeAnimations.dataUpload(),
        NativeAnimations.dataDownload(),
        NativeAnimations.databaseOffline(),
        NativeAnimations.cloudSyncSuccess(),
        NativeAnimations.noInternetPulse(),
        // Cargadores (4)
        NativeAnimations.loadingSpinner(),
        NativeAnimations.pulsingHeart(),
        NativeAnimations.pulseRipple(),
        NativeAnimations.bouncingDots(),
        // Feedback (7)
        NativeAnimations.successCheckmark(),
        NativeAnimations.errorCross(),
        NativeAnimations.waveBars(),
        NativeAnimations.confettiBurst(),
        NativeAnimations.starBurst(),
        NativeAnimations.bookmarkPop(),
        NativeAnimations.warningPulse(),
        // UI Avanzada (11)
        NativeAnimations.shimmerButton(text: 'Pagar', onPressed: () {}),
        NativeAnimations.pulseBadge(
          count: '5',
          child: NativeIcons.bellNotification(size: 24),
        ),
        NativeAnimations.skeletonShimmer(width: 120, height: 16),
        NativeAnimations.ringProgress(),
        NativeAnimations.liveBroadcastDot(),
        NativeAnimations.emptyStateFloat(),
        NativeAnimations.bellRing(),
        NativeAnimations.lockUnlock(),
        NativeAnimations.copyCheck(),
        NativeAnimations.themeSunMoon(),
        NativeAnimations.maintenanceGears(),
        // Temáticas por industria (12)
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
        // Negocios & Préstamos (7)
        NativeAnimations.cashPaymentFlow(),
        NativeAnimations.qrPaymentScan(),
        NativeAnimations.receiptPrint(),
        NativeAnimations.loanProgressArc(),
        NativeAnimations.paidStamp(),
        NativeAnimations.overdueAlertPulse(),
        NativeAnimations.capitalGrowth(),
        // Taller & Reparación (2)
        NativeAnimations.solderingHeat(),
        NativeAnimations.diagnosticScan(),
      ];

  group('Catálogo de 63 Animaciones Nativas (60-120 FPS)', () {
    testWidgets(
        'Las 63 animaciones renderizan y avanzan frames con 0 AnimatedBuilder',
        (WidgetTester tester) async {
      final animations = buildAll63Animations();
      expect(animations.length, 63);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(800, 2000)),
            child: SingleChildScrollView(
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

    testWidgets('Soporta animate: false y pausa sin errores',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 400)),
            child: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(animate: false),
                NativeAnimations.bellRing(animate: false),
                NativeAnimations.voiceWaveform(animate: false, amplitude: 0.6),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('repeat: false dispara onCompleted al finalizar',
        (WidgetTester tester) async {
      var checkDone = false;
      var confettiDone = false;
      var shieldDone = false;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 400)),
            child: Column(
              children: [
                NativeAnimations.successCheckmark(
                  duration: const Duration(milliseconds: 300),
                  repeat: false,
                  onCompleted: () => checkDone = true,
                ),
                NativeAnimations.confettiBurst(
                  duration: const Duration(milliseconds: 300),
                  repeat: false,
                  onCompleted: () => confettiDone = true,
                ),
                NativeAnimations.shieldVerify(
                  duration: const Duration(milliseconds: 300),
                  repeat: false,
                  onCompleted: () => shieldDone = true,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(checkDone, isTrue);
      expect(confettiDone, isTrue);
      expect(shieldDone, isTrue);
    });

    testWidgets(
        'Soporta progress determinado en RingProgress, WaterWaveFill y LoanProgressArc',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 400)),
            child: Column(
              children: [
                NativeAnimations.ringProgress(
                  progress: 0.65,
                  duration: const Duration(milliseconds: 300),
                ),
                NativeAnimations.waterWaveFill(
                  progress: 0.80,
                  duration: const Duration(milliseconds: 300),
                ),
                NativeAnimations.loanProgressArc(
                  progress: 0.45,
                  duration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('Respeta MediaQuery.disableAnimations y cambios de duration',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(
              size: Size(400, 400),
              disableAnimations: true,
            ),
            child: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(),
                NativeAnimations.successCheckmark(),
                NativeAnimations.faceIdScan(),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 400)),
            child: Column(
              children: [
                NativeAnimations.aiThinkingOrbit(
                  duration: const Duration(milliseconds: 600),
                ),
                NativeAnimations.voiceWaveform(
                  duration: const Duration(milliseconds: 700),
                  amplitude: 0.9,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);
    });
  });
}
