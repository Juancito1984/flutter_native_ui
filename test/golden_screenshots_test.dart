import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _showcaseShell({
  required bool isDark,
  required Widget child,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: MediaQueryData(
        size: const Size(1200, 750),
        platformBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: NativeUiTheme(
        data: NativeUiThemeData(
          brightness: isDark ? Brightness.dark : Brightness.light,
          primaryColor:
              isDark ? const Color(0xFF4DD0E1) : const Color(0xFF1565C0),
          onPrimaryColor:
              isDark ? const Color(0xFF0A1929) : const Color(0xFFFFFFFF),
          secondaryColor:
              isDark ? const Color(0xFF00E676) : const Color(0xFF00897B),
          onSurfaceColor:
              isDark ? const Color(0xFFF1F5F9) : const Color(0xFF1E293B),
          onSurfaceVariantColor:
              isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
        ),
        child: Container(
          width: 1200,
          height: 750,
          color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
          padding: const EdgeInsets.all(40),
          child: child,
        ),
      ),
    ),
  );
}

Widget _tile(Widget child, {required bool isDark}) {
  return Container(
    width: 96,
    height: 96,
    decoration: BoxDecoration(
      color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
        width: 1.5,
      ),
    ),
    child: Center(child: child),
  );
}

void main() {
  testWidgets(
    'Golden showcase: icons_showcase.png',
    tags: 'golden',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1200, 750);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final lightIcons = [
        NativeIcons.brainAi(size: 52),
        NativeIcons.openAi(size: 52),
        NativeIcons.claudeAi(size: 52),
        NativeIcons.geminiSpark(size: 52),
        NativeIcons.flutterLogo(size: 52),
        NativeIcons.supabase(size: 52),
        NativeIcons.docker(size: 52),
        NativeIcons.aws(size: 52),
        NativeIcons.googleCloud(size: 52),
        NativeIcons.stripe(size: 52),
        NativeIcons.wise(size: 52),
        NativeIcons.applePay(size: 52),
        NativeIcons.googlePay(size: 52),
        NativeIcons.pix(size: 52),
        NativeIcons.nubank(size: 52),
        NativeIcons.mercadoPago(size: 52),
        NativeIcons.yapeBolivia(size: 52),
        NativeIcons.yapePeru(size: 52),
        NativeIcons.bitcoin(size: 52),
        NativeIcons.ethereum(size: 52),
        NativeIcons.solana(size: 52),
        NativeIcons.tetherUsdt(size: 52),
        NativeIcons.firebase(size: 52),
        NativeIcons.github(size: 52),
      ];

      final darkIcons = [
        NativeIcons.aiAgent(size: 52),
        NativeIcons.codeAssistAi(size: 52),
        NativeIcons.gitBranch(size: 52),
        NativeIcons.apiWebhook(size: 52),
        NativeIcons.postgresDb(size: 52),
        NativeIcons.themeSunMoon(size: 52),
        NativeIcons.verifiedBadge(size: 52),
        NativeIcons.crownPro(size: 52),
        NativeIcons.ecgHeart(size: 52),
        NativeIcons.houseKey(size: 52),
        NativeIcons.fingerprintScan(size: 52),
        NativeIcons.solderingIron(size: 52),
      ];

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              SizedBox(
                width: 800,
                height: 750,
                child: _showcaseShell(
                  isDark: false,
                  child: Center(
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        for (final icon in lightIcons)
                          _tile(icon, isDark: false),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 400,
                height: 750,
                child: _showcaseShell(
                  isDark: true,
                  child: Center(
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        for (final icon in darkIcons) _tile(icon, isDark: true),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      await expectLater(
        find.byType(Row).first,
        matchesGoldenFile('../doc/screenshots/icons_showcase.png'),
      );
    },
  );

  test(
    'Animated GIF showcases exist and are valid GIF89a assets for pub.dev',
    () {
      for (final filePath in [
        'doc/screenshots/animations_showcase.gif',
        'doc/screenshots/inspector_demo.gif',
      ]) {
        final file = File(filePath);
        expect(file.existsSync(), isTrue, reason: '$filePath must exist');
        final bytes = file.readAsBytesSync();
        expect(bytes.length, greaterThan(10000));
        expect(bytes.length, lessThan(2 * 1024 * 1024));
        expect(String.fromCharCodes(bytes.take(6)), 'GIF89a');
      }
    },
  );
}
