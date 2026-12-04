import 'package:flutter/services.dart';
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';
import 'package:material_ui/material_ui.dart';

/// Tipo de componente mostrado en el inspector interactivo.
enum InspectorItemKind { icon, animation }

/// Especificación base de una propiedad editable en el inspector.
sealed class PropertySpec {
  final String name;
  final String label;

  const PropertySpec({required this.name, required this.label});

  Object? get initialValue;
}

/// Propiedad numérica (`double`) editable con `Slider`.
class DoublePropertySpec extends PropertySpec {
  @override
  final double initialValue;
  final double min;
  final double max;
  final int? divisions;
  final String unit;
  final int fractionDigits;

  const DoublePropertySpec({
    required super.name,
    required super.label,
    required this.initialValue,
    required this.min,
    required this.max,
    this.divisions,
    this.unit = 'px',
    this.fractionDigits = 0,
  });
}

/// Propiedad de color (`Color` o `Color?`) editable con selector de muestras.
class ColorPropertySpec extends PropertySpec {
  @override
  final Color? initialValue;
  final bool nullable;

  const ColorPropertySpec({
    required super.name,
    required super.label,
    required this.initialValue,
    this.nullable = true,
  });
}

/// Propiedad de duración (`Duration`) editable con `Slider` en milisegundos.
class DurationPropertySpec extends PropertySpec {
  @override
  final Duration initialValue;
  final int minMs;
  final int maxMs;

  const DurationPropertySpec({
    required super.name,
    required super.label,
    required this.initialValue,
    this.minMs = 300,
    this.maxMs = 4000,
  });
}

/// Propiedad de texto (`String` o `String?`) editable con `TextField`.
class StringPropertySpec extends PropertySpec {
  @override
  final String initialValue;
  final bool nullable;
  final String hint;

  const StringPropertySpec({
    required super.name,
    required super.label,
    required this.initialValue,
    this.nullable = false,
    this.hint = '',
  });
}

/// Propiedad de lista de colores (`List<Color>?`), ej. `NativeConfettiBurst.colors`.
class ColorListPropertySpec extends PropertySpec {
  @override
  final List<Color>? initialValue;

  const ColorListPropertySpec({
    required super.name,
    required super.label,
    this.initialValue,
  });
}

/// Propiedad booleana (`bool`) editable con `SwitchListTile`.
class BoolPropertySpec extends PropertySpec {
  @override
  final bool initialValue;

  const BoolPropertySpec({
    required super.name,
    required super.label,
    required this.initialValue,
  });
}

/// Propiedad numérica opcional (`double?`) con interruptor Auto/Determinado y `Slider`.
class NullableDoublePropertySpec extends PropertySpec {
  @override
  final double? initialValue;
  final double defaultActiveValue;
  final double min;
  final double max;
  final int? divisions;
  final String unit;
  final int fractionDigits;

  const NullableDoublePropertySpec({
    required super.name,
    required super.label,
    this.initialValue,
    this.defaultActiveValue = 0.65,
    required this.min,
    required this.max,
    this.divisions,
    this.unit = '%',
    this.fractionDigits = 2,
  });
}

/// Modelo de un icono o animación del catálogo con todas sus propiedades editables.
class InspectorItem {
  final String title;
  final String apiCall;
  final String category;
  final InspectorItemKind kind;
  final List<PropertySpec> properties;
  final Widget Function(Map<String, Object?> values, Key? key) builder;
  final Widget Function() catalogPreview;

  const InspectorItem({
    required this.title,
    required this.apiCall,
    required this.category,
    required this.kind,
    required this.properties,
    required this.builder,
    required this.catalogPreview,
  });
}

/// Sección agrupada de elementos del catálogo.
class InspectorSection {
  final String title;
  final List<InspectorItem> items;

  const InspectorSection({required this.title, required this.items});
}

enum _PreviewSurfaceMode { auto, light, dark }

/// Segunda pantalla interactiva:
/// - **Parte superior**: lienzo de vista previa en vivo del icono o animación.
/// - **Parte inferior**: controles dinámicos para modificar todas sus propiedades.
class ComponentInspectorScreen extends StatefulWidget {
  final InspectorItem item;

  const ComponentInspectorScreen({super.key, required this.item});

  @override
  State<ComponentInspectorScreen> createState() =>
      _ComponentInspectorScreenState();
}

class _ComponentInspectorScreenState extends State<ComponentInspectorScreen> {
  static const List<Color> _colorSwatches = [
    Color(0xFF216971),
    Color(0xFF1E88E5),
    Color(0xFF0288D1),
    Color(0xFF3949AB),
    Color(0xFF7B2CBF),
    Color(0xFFD81B60),
    Color(0xFFE53935),
    Color(0xFFFF6D00),
    Color(0xFFFFB300),
    Color(0xFF2E7D32),
    Color(0xFF00897B),
    Color(0xFF00E676),
    Color(0xFF263238),
    Color(0xFF78909C),
    Color(0xFF000000),
    Color(0xFFFFFFFF),
  ];

  static const List<({String name, List<Color>? colors})> _confettiPalettes = [
    (name: 'Auto', colors: null),
    (
      name: 'Fiesta',
      colors: [
        Color(0xFFFF1744),
        Color(0xFFFFC400),
        Color(0xFF00E676),
        Color(0xFF2979FF),
        Color(0xFFD500F9),
      ],
    ),
    (
      name: 'Fútbol',
      colors: [
        Color(0xFF2E7D32),
        Color(0xFFFFC107),
        Color(0xFFFFFFFF),
        Color(0xFF1565C0),
      ],
    ),
    (
      name: 'Dorado',
      colors: [
        Color(0xFFFFD54F),
        Color(0xFFFFB300),
        Color(0xFFFF8F00),
        Color(0xFFFFF8E1),
      ],
    ),
    (
      name: 'Neón',
      colors: [
        Color(0xFF00F5D4),
        Color(0xFF9B5DE5),
        Color(0xFFF15BB5),
        Color(0xFFFEE440),
      ],
    ),
  ];

  late Map<String, Object?> _values;
  final Map<String, TextEditingController> _textControllers = {};
  Key _previewKey = UniqueKey();
  _PreviewSurfaceMode _surfaceMode = _PreviewSurfaceMode.auto;
  bool _disableAnimations = false;

  @override
  void initState() {
    super.initState();
    _initDefaults();
  }

  void _initDefaults() {
    _values = {};
    for (final prop in widget.item.properties) {
      _values[prop.name] = prop.initialValue;
      if (prop is StringPropertySpec) {
        final existing = _textControllers[prop.name];
        if (existing != null) {
          existing.text = prop.initialValue;
        } else {
          _textControllers[prop.name] = TextEditingController(
            text: prop.initialValue,
          );
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _textControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _resetAll() {
    setState(() {
      _initDefaults();
      _surfaceMode = _PreviewSurfaceMode.auto;
      _disableAnimations = false;
      _previewKey = UniqueKey();
    });
  }

  void _replayAnimation() {
    setState(() {
      _previewKey = UniqueKey();
    });
  }

  String _formatColorHex(Color color) {
    final hex = color
        .toARGB32()
        .toRadixString(16)
        .toUpperCase()
        .padLeft(8, '0');
    return 'Color(0x$hex)';
  }

  String _generateCodeSnippet() {
    final args = <String>[];
    for (final prop in widget.item.properties) {
      final val = _values[prop.name];
      switch (prop) {
        case DoublePropertySpec():
          final d = val as double;
          args.add('${prop.name}: ${d.toStringAsFixed(prop.fractionDigits)}');
        case DurationPropertySpec():
          final dur = val as Duration;
          args.add(
            '${prop.name}: const Duration(milliseconds: ${dur.inMilliseconds})',
          );
        case ColorPropertySpec():
          if (val is Color) {
            args.add('${prop.name}: const ${_formatColorHex(val)}');
          }
        case ColorListPropertySpec():
          if (val is List<Color> && val.isNotEmpty) {
            final joined = val.map(_formatColorHex).join(', ');
            args.add('${prop.name}: const [$joined]');
          }
        case StringPropertySpec():
          final s = (val as String? ?? '').trim();
          if (s.isNotEmpty || !prop.nullable) {
            final escaped = s.replaceAll("'", r"\'");
            args.add("${prop.name}: '$escaped'");
          }
        case BoolPropertySpec():
          final b = val as bool;
          if (b != prop.initialValue) {
            args.add('${prop.name}: $b');
          }
        case NullableDoublePropertySpec():
          if (val is double) {
            args.add('${prop.name}: ${val.toStringAsFixed(prop.fractionDigits)}');
          }
      }
    }
    if (args.isEmpty) {
      return '${widget.item.apiCall}()';
    }
    return '${widget.item.apiCall}(\n  ${args.join(',\n  ')},\n)';
  }

  Future<void> _copyCode() async {
    await Clipboard.setData(ClipboardData(text: _generateCodeSnippet()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Código copiado al portapapeles'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  bool _isOnlySizeAndSemantics() {
    return widget.item.properties.every(
      (p) => p.name == 'size' || p.name == 'semanticLabel',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAnimation = widget.item.kind == InspectorItemKind.animation;
    final theme = Theme.of(context);
    final isAppDark = theme.brightness == Brightness.dark;

    final bool previewIsDark = switch (_surfaceMode) {
      _PreviewSurfaceMode.auto => isAppDark,
      _PreviewSurfaceMode.light => false,
      _PreviewSurfaceMode.dark => true,
    };

    final previewBg = previewIsDark
        ? const Color(0xFF14181D)
        : const Color(0xFFF4F7F9);
    final previewBorder = previewIsDark
        ? const Color(0xFF2B3440)
        : const Color(0xFFD5E1E6);

    final previewScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF216971),
      brightness: previewIsDark ? Brightness.dark : Brightness.light,
    );

    final previewThemeData = NativeUiThemeData(
      brightness: previewScheme.brightness,
      primaryColor: previewScheme.primary,
      onPrimaryColor: previewScheme.onPrimary,
      secondaryColor: previewScheme.secondary,
      onSurfaceColor: previewScheme.onSurface,
      onSurfaceVariantColor: previewScheme.onSurfaceVariant,
      errorColor: previewScheme.error,
    );

    final builtComponent = widget.item.builder(_values, _previewKey);
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.item.title, style: const TextStyle(fontSize: 16)),
            Text(
              widget.item.apiCall,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurfaceVariant,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        actions: [
          if (isAnimation)
            IconButton(
              icon: const Icon(Icons.replay),
              tooltip: 'Reiniciar animación',
              onPressed: _replayAnimation,
            ),
          IconButton(
            icon: const Icon(Icons.restart_alt),
            tooltip: 'Restablecer propiedades',
            onPressed: _resetAll,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // PARTE SUPERIOR: Escenario fijo con vista previa interactiva
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Container(
                width: double.infinity,
                height: 360,
                decoration: BoxDecoration(
                  color: previewBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: previewBorder, width: 1.2),
                ),
                child: Column(
                  children: [
                    // Barra superior del escenario (Fondo + Movimiento reducido)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                      child: Row(
                        children: [
                          _buildSurfaceChip(
                            label: 'Auto',
                            selected: _surfaceMode == _PreviewSurfaceMode.auto,
                            previewIsDark: previewIsDark,
                            onTap: () => setState(
                              () => _surfaceMode = _PreviewSurfaceMode.auto,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _buildSurfaceChip(
                            label: 'Claro',
                            selected: _surfaceMode == _PreviewSurfaceMode.light,
                            previewIsDark: previewIsDark,
                            onTap: () => setState(
                              () => _surfaceMode = _PreviewSurfaceMode.light,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _buildSurfaceChip(
                            label: 'Oscuro',
                            selected: _surfaceMode == _PreviewSurfaceMode.dark,
                            previewIsDark: previewIsDark,
                            onTap: () => setState(
                              () => _surfaceMode = _PreviewSurfaceMode.dark,
                            ),
                          ),
                          const Spacer(),
                          if (isAnimation)
                            _buildSurfaceChip(
                              label: _disableAnimations
                                  ? 'Pausado'
                                  : 'Animando',
                              icon: _disableAnimations
                                  ? Icons.motion_photos_off
                                  : Icons.motion_photos_on,
                              selected: _disableAnimations,
                              previewIsDark: previewIsDark,
                              onTap: () => setState(
                                () => _disableAnimations = !_disableAnimations,
                              ),
                            ),
                        ],
                      ),
                    ),
                    // Componente centrado
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: MediaQuery(
                            data: _disableAnimations
                                ? mediaQuery.copyWith(disableAnimations: true)
                                : mediaQuery,
                            child: IconTheme(
                              data: IconThemeData(
                                color: previewScheme.onSurface,
                              ),
                              child: NativeUiTheme(
                                data: previewThemeData,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: builtComponent,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Pie del escenario con categoría
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.item.category,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: previewIsDark
                                    ? const Color(0xFF9AA7B2)
                                    : const Color(0xFF546E7A),
                              ),
                            ),
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: _copyCode,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.copy,
                                    size: 14,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Copiar código',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            // PARTE INFERIOR: Panel desplazable con todas las propiedades dinámicas
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  Row(
                    children: [
                      const Icon(Icons.tune, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Propiedades (${widget.item.properties.length})',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (_isOnlySizeAndSemantics()) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer.withValues(
                          alpha: 0.45,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Este icono de marca utiliza colores oficiales fijos. Puedes ajustar dinámicamente su tamaño y etiqueta de accesibilidad.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  for (final prop in widget.item.properties) ...[
                    _buildPropertyControl(prop),
                    const SizedBox(height: 12),
                  ],
                  // Vista previa en vivo del código Dart generado
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.55,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.code, size: 16),
                              const SizedBox(width: 6),
                              const Text(
                                'Código Dart en vivo',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.copy, size: 16),
                                tooltip: 'Copiar código',
                                visualDensity: VisualDensity.compact,
                                onPressed: _copyCode,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          SelectableText(
                            _generateCodeSnippet(),
                            style: const TextStyle(
                              fontSize: 12,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurfaceChip({
    required String label,
    required bool selected,
    required bool previewIsDark,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    final primary = Theme.of(context).colorScheme.primary;
    final fg = selected
        ? Colors.white
        : (previewIsDark ? const Color(0xFFCFD8DC) : const Color(0xFF455A64));
    final bg = selected
        ? primary
        : (previewIsDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 13, color: fg),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyControl(PropertySpec prop) {
    return switch (prop) {
      DoublePropertySpec() => _buildDoubleControl(prop),
      DurationPropertySpec() => _buildDurationControl(prop),
      ColorPropertySpec() => _buildColorControl(prop),
      ColorListPropertySpec() => _buildColorListControl(prop),
      StringPropertySpec() => _buildStringControl(prop),
      BoolPropertySpec() => _buildBoolControl(prop),
      NullableDoublePropertySpec() => _buildNullableDoubleControl(prop),
    };
  }

  Widget _buildPropertyCard({
    required String title,
    required String paramName,
    required String badgeText,
    required Widget child,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        paramName,
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildDoubleControl(DoublePropertySpec prop) {
    final value = (_values[prop.name] as double).clamp(prop.min, prop.max);
    final formatted = prop.unit == '%'
        ? '${(value * 100).round()}%'
        : '${value.toStringAsFixed(prop.fractionDigits)} ${prop.unit}'.trim();

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: formatted,
      child: Slider(
        value: value,
        min: prop.min,
        max: prop.max,
        divisions: prop.divisions,
        onChanged: (next) {
          setState(() {
            _values[prop.name] = next;
          });
        },
      ),
    );
  }

  Widget _buildDurationControl(DurationPropertySpec prop) {
    final duration = _values[prop.name] as Duration;
    final ms = duration.inMilliseconds.clamp(prop.minMs, prop.maxMs);

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: '$ms ms',
      child: Slider(
        value: ms.toDouble(),
        min: prop.minMs.toDouble(),
        max: prop.maxMs.toDouble(),
        divisions: (prop.maxMs - prop.minMs) ~/ 50,
        onChanged: (next) {
          setState(() {
            _values[prop.name] = Duration(milliseconds: next.round());
          });
        },
      ),
    );
  }

  Widget _buildColorControl(ColorPropertySpec prop) {
    final current = _values[prop.name] as Color?;
    final hexLabel = current == null
        ? 'Auto (Tema)'
        : '#${current.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0').substring(2)}';

    final swatches = <Color>[
      if (prop.initialValue != null &&
          !_colorSwatches.contains(prop.initialValue))
        prop.initialValue!,
      ..._colorSwatches,
    ];

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: hexLabel,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (prop.nullable)
            ChoiceChip(
              label: const Text('Auto', style: TextStyle(fontSize: 12)),
              selected: current == null,
              onSelected: (_) {
                setState(() {
                  _values[prop.name] = null;
                });
              },
            ),
          for (final swatch in swatches)
            GestureDetector(
              onTap: () {
                setState(() {
                  _values[prop.name] = swatch;
                });
              },
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: swatch,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: current == swatch
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey.withValues(alpha: 0.45),
                    width: current == swatch ? 3 : 1.2,
                  ),
                ),
                child: current == swatch
                    ? Icon(
                        Icons.check,
                        size: 16,
                        color: swatch.computeLuminance() > 0.5
                            ? Colors.black
                            : Colors.white,
                      )
                    : null,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildColorListControl(ColorListPropertySpec prop) {
    final current = _values[prop.name] as List<Color>?;
    final activePalette = _confettiPalettes.firstWhere(
      (p) => p.colors == current,
      orElse: () => _confettiPalettes.first,
    );

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: activePalette.name,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final palette in _confettiPalettes)
            ChoiceChip(
              selected: current == palette.colors,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(palette.name, style: const TextStyle(fontSize: 12)),
                  if (palette.colors != null) ...[
                    const SizedBox(width: 6),
                    for (final c in palette.colors!.take(4))
                      Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsets.only(left: 2),
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ],
              ),
              onSelected: (_) {
                setState(() {
                  _values[prop.name] = palette.colors;
                });
              },
            ),
        ],
      ),
    );
  }

  Widget _buildStringControl(StringPropertySpec prop) {
    final controller = _textControllers[prop.name]!;
    final current = (_values[prop.name] as String? ?? '').trim();

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: current.isEmpty ? 'Vacío' : current,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: prop.hint,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          suffixIcon: controller.text.isNotEmpty && prop.nullable
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    controller.clear();
                    setState(() {
                      _values[prop.name] = '';
                    });
                  },
                )
              : null,
        ),
        onChanged: (value) {
          setState(() {
            _values[prop.name] = value;
          });
        },
      ),
    );
  }

  Widget _buildBoolControl(BoolPropertySpec prop) {
    final current = _values[prop.name] as bool;
    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: current ? 'true' : 'false',
      child: SwitchListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        title: Text(
          current ? 'Activado' : 'Desactivado',
          style: const TextStyle(fontSize: 13),
        ),
        value: current,
        onChanged: (next) {
          setState(() {
            _values[prop.name] = next;
          });
        },
      ),
    );
  }

  Widget _buildNullableDoubleControl(NullableDoublePropertySpec prop) {
    final current = _values[prop.name] as double?;
    final enabled = current != null;
    final formatted = current == null
        ? 'Auto'
        : (prop.unit == '%'
            ? '${(current * 100).round()}%'
            : '${current.toStringAsFixed(prop.fractionDigits)} ${prop.unit}'
                .trim());

    return _buildPropertyCard(
      title: prop.label,
      paramName: prop.name,
      badgeText: formatted,
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              enabled ? 'Modo manual / determinado' : 'Modo automático',
              style: const TextStyle(fontSize: 13),
            ),
            value: enabled,
            onChanged: (next) {
              setState(() {
                _values[prop.name] = next ? prop.defaultActiveValue : null;
              });
            },
          ),
          if (enabled)
            Slider(
              value: current.clamp(prop.min, prop.max),
              min: prop.min,
              max: prop.max,
              divisions: prop.divisions,
              onChanged: (next) {
                setState(() {
                  _values[prop.name] = next;
                });
              },
            ),
        ],
      ),
    );
  }
}
