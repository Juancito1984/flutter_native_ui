import 'package:example/catalog_data.dart';
import 'package:example/inspector_screen.dart';
import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('Catalog contains all 215 icons and 63 animations', () {
    final totalIcons = iconCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );
    final totalAnimations = animationCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );
    expect(totalIcons, 215);
    expect(totalAnimations, 63);
  });

  testWidgets(
    'Demo app renders, navigates catalogs, and opens interactive inspector',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.byType(MyApp), findsOneWidget);
      expect(find.text('Catálogo de Iconos (NativeIcons)'), findsOneWidget);
      expect(
        find.text('Catálogo de Animaciones (NativeAnimations)'),
        findsOneWidget,
      );

      // Toggle dark mode under material_ui + NativeUiTheme
      await tester.tap(find.byTooltip('Cambiar tema'));
      await tester.pump();
      expect(tester.takeException(), isNull);

      // Navigate to Icons catalog
      await tester.tap(find.text('Catálogo de Iconos (NativeIcons)'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Catálogo NativeIcons (215 Iconos)'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Tap an icon to open ComponentInspectorScreen
      await tester.tap(find.text('Cautín'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ComponentInspectorScreen), findsOneWidget);
      expect(find.text('NativeIcons.solderingIron'), findsOneWidget);
      expect(find.byType(Slider), findsOneWidget);

      // Modify size slider & surface toggle dynamically
      await tester.tap(find.text('Oscuro'));
      await tester.pump();
      await tester.tap(find.byTooltip('Restablecer propiedades'));
      await tester.pump();
      expect(tester.takeException(), isNull);

      // Return to Icons catalog -> Home -> Animations catalog
      await tester.pageBack();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pageBack();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.text('Catálogo de Animaciones (NativeAnimations)'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(
        find.text('Catálogo NativeAnimations (63 Animaciones)'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      // Tap an animation to open ComponentInspectorScreen
      await tester.tap(find.text('Soldadura'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ComponentInspectorScreen), findsOneWidget);
      expect(find.text('NativeSolderingHeat'), findsOneWidget);
      expect(find.byTooltip('Reiniciar animación'), findsOneWidget);

      // Toggle reduced motion & replay
      await tester.tap(find.text('Animando'));
      await tester.pump();
      expect(find.text('Pausado'), findsOneWidget);
      await tester.tap(find.byTooltip('Reiniciar animación'));
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Inspector supports SwitchListTile controls for progress and lifecycle',
    (WidgetTester tester) async {
      final ringItem = animationCatalogSections
          .expand((s) => s.items)
          .firstWhere((item) => item.apiCall == 'NativeRingProgress');

      await tester.pumpWidget(
        MaterialApp(home: ComponentInspectorScreen(item: ringItem)),
      );
      await tester.pump();

      await tester.scrollUntilVisible(
        find.byType(SwitchListTile),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -150));
      await tester.pump();
      expect(find.byType(SwitchListTile), findsWidgets);
      await tester.tap(find.byType(SwitchListTile).first);
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );
}
