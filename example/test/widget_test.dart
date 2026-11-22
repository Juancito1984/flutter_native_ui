import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Demo app renders and navigates with material_ui', (
    WidgetTester tester,
  ) async {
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
    expect(find.text('Catálogo NativeIcons (101 Iconos)'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Return home and open Animations catalog
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Catálogo de Animaciones (NativeAnimations)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.text('Catálogo NativeAnimations (35 Animaciones)'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
