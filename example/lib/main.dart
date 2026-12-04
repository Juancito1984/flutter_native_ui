import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:material_ui/material_ui.dart';

import 'catalog_data.dart';
import 'inspector_screen.dart';

// Ok
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  static const _seedColor = Color(0xFF216971);
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
    );
    final darkScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'flutter_native_ui Demo (NyK)',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(colorScheme: lightScheme),
      darkTheme: ThemeData(colorScheme: darkScheme),
      builder: (context, child) {
        final scheme = Theme.of(context).colorScheme;
        return NativeUiTheme(
          data: NativeUiThemeData(
            brightness: scheme.brightness,
            primaryColor: scheme.primary,
            onPrimaryColor: scheme.onPrimary,
            secondaryColor: scheme.secondary,
            onSurfaceColor: scheme.onSurface,
            onSurfaceVariantColor: scheme.onSurfaceVariant,
            errorColor: scheme.error,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: DemoHomeScreen(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class DemoHomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const DemoHomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final totalIcons = iconCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );
    final totalAnimations = animationCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('flutter native ui (NyK)'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
            tooltip: 'Cambiar tema',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMenuCard(
                context: context,
                title: 'Catálogo de Iconos (NativeIcons)',
                subtitle:
                    '$totalIcons iconos interactivos — toca cualquiera para probar sus propiedades',
                leadingWidget: NativeIcons.sparkles(size: 38),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ExampleIconsScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildMenuCard(
                context: context,
                title: 'Catálogo de Animaciones (NativeAnimations)',
                subtitle:
                    '$totalAnimations animaciones interactivas — toca cualquiera para probar sus propiedades',
                leadingWidget: NativeAnimations.pulsingHeart(size: 38),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ExampleAnimacionesScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Widget leadingWidget,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer
                      .withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: leadingWidget,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

void _openInspector(BuildContext context, InspectorItem item) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ComponentInspectorScreen(item: item),
    ),
  );
}

class ExampleIconsScreen extends StatelessWidget {
  const ExampleIconsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalIcons = iconCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );

    return Scaffold(
      appBar: AppBar(title: Text('Catálogo NativeIcons ($totalIcons Iconos)')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildDxBanner(
            context,
            '💡 Toca cualquier icono para abrir el inspector y modificar su tamaño, colores y accesibilidad en vivo.',
          ),
          const SizedBox(height: 16),
          for (final section in iconCatalogSections) ...[
            Text(
              section.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildIconGrid(context, section.items),
            const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }

  Widget _buildIconGrid(BuildContext context, List<InspectorItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.0,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () => _openInspector(context, item),
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  item.catalogPreview(),
                  const SizedBox(height: 8),
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ExampleAnimacionesScreen extends StatelessWidget {
  const ExampleAnimacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalAnimations = animationCatalogSections.fold<int>(
      0,
      (sum, section) => sum + section.items.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Catálogo NativeAnimations ($totalAnimations Animaciones)'),
      ),
      body: ListView(
        addAutomaticKeepAlives: false,
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildDxBanner(
            context,
            '💡 Toca cualquier animación para abrir el inspector y modificar tamaño, colores, duración y movimiento reducido en vivo.',
          ),
          const SizedBox(height: 16),
          for (final section in animationCatalogSections) ...[
            Text(
              section.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildAnimationSectionCard(context, section.items),
            const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }

  Widget _buildAnimationSectionCard(
    BuildContext context,
    List<InspectorItem> items,
  ) {
    final standardItems = <InspectorItem>[];
    InspectorItem? shimmerButtonItem;
    InspectorItem? skeletonItem;

    for (final item in items) {
      if (item.apiCall == 'NativeShimmerButton') {
        shimmerButtonItem = item;
      } else if (item.apiCall == 'NativeSkeletonShimmer') {
        skeletonItem = item;
      } else {
        standardItems.add(item);
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Wrap(
              alignment: WrapAlignment.spaceAround,
              spacing: 12,
              runSpacing: 14,
              children: [
                for (final item in standardItems)
                  _AnimContainer(
                    title: item.title,
                    widget: item.catalogPreview(),
                    onTap: () => _openInspector(context, item),
                  ),
              ],
            ),
            if (shimmerButtonItem != null) ...[
              const SizedBox(height: 20),
              const Text(
                'Botón con Destello Metallic Shimmer (toca para inspeccionar)',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              NativeAnimations.shimmerButton(
                text: 'Procesar Transacción',
                onPressed: () => _openInspector(context, shimmerButtonItem!),
              ),
            ],
            if (skeletonItem != null) ...[
              const SizedBox(height: 20),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _openInspector(context, skeletonItem!),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Carga de Contenido Esqueleto (toca para inspeccionar)',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          NativeAnimations.skeletonShimmer(
                            width: 54,
                            height: 54,
                            borderRadius: 27,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                NativeAnimations.skeletonShimmer(
                                  width: double.infinity,
                                  height: 14,
                                ),
                                const SizedBox(height: 10),
                                NativeAnimations.skeletonShimmer(
                                  width: 160,
                                  height: 12,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Widget _buildDxBanner(BuildContext context, String text) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer
          .withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        const Icon(Icons.tips_and_updates, color: Color(0xFF216971)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}

class _AnimContainer extends StatelessWidget {
  final String title;
  final Widget widget;
  final VoidCallback onTap;

  const _AnimContainer({
    required this.title,
    required this.widget,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 56, child: Center(child: widget)),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
