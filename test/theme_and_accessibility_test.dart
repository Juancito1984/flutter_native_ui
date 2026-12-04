import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NativeUiTheme y Accesibilidad', () {
    test('NativeUiThemeData copyWith, equality y hashCode', () {
      const base = NativeUiThemeData(
        brightness: Brightness.light,
        primaryColor: Color(0xFF112233),
        secondaryColor: Color(0xFF445566),
      );
      final copied = base.copyWith(brightness: Brightness.dark);

      expect(copied.brightness, Brightness.dark);
      expect(copied.primaryColor, const Color(0xFF112233));
      expect(copied, isNot(base));
      expect(base, base.copyWith());
      expect(base.hashCode, base.copyWith().hashCode);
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

    testWidgets(
        'Resolución automática detecta modo oscuro desde IconTheme o MediaQuery',
        (WidgetTester tester) async {
      ResolvedNativeUiColors? resolved;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(platformBrightness: Brightness.dark),
            child: Builder(
              builder: (context) {
                resolved = NativeUiTheme.resolve(context);
                return NativeIcons.themeSunMoon();
              },
            ),
          ),
        ),
      );

      expect(resolved, isNotNull);
      expect(resolved!.isDark, isTrue);
    });

    testWidgets('NativeShimmerButton funciona y expone Semantics sin MaterialApp',
        (WidgetTester tester) async {
      var tapped = false;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 400)),
            child: Center(
              child: NativeAnimations.shimmerButton(
                text: 'Confirmar',
                semanticLabel: 'Botón confirmar pago',
                onPressed: () => tapped = true,
              ),
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));
      expect(find.bySemanticsLabel('Botón confirmar pago'), findsOneWidget);

      await tester.tap(find.byType(NativeShimmerButton));
      await tester.pump();
      expect(tapped, isTrue);
    });
  });
}
