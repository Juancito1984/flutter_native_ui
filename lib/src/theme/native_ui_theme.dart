import 'package:flutter/widgets.dart';

/// Configuración opcional de colores y brillo para los iconos y animaciones
/// de `flutter_native_ui_nyk`.
///
/// Funciona exclusivamente sobre `package:flutter/widgets.dart`, por lo que
/// es compatible de forma nativa con `package:material_ui`, `package:cupertino_ui`,
/// `package:flutter/material.dart` y aplicaciones personalizadas con [WidgetsApp],
/// sin requerir `MaterialUiCompatibilityBridge`.
@immutable
class NativeUiThemeData {
  /// Brillo explícito ([Brightness.light] o [Brightness.dark]).
  /// Si es `null`, se detecta automáticamente desde [IconTheme],
  /// [DefaultTextStyle] o [MediaQuery.maybePlatformBrightnessOf].
  final Brightness? brightness;

  /// Color primario por defecto para iconos y animaciones.
  final Color? primaryColor;

  /// Color de contraste sobre [primaryColor] (por ejemplo, texto en botones).
  final Color? onPrimaryColor;

  /// Color secundario / de acento por defecto.
  final Color? secondaryColor;

  /// Color principal sobre superficies (modo oscuro e iconos monocromáticos).
  final Color? onSurfaceColor;

  /// Color atenuado sobre superficies (estados deshabilitados o secundarios).
  final Color? onSurfaceVariantColor;

  /// Color semántico para alertas y errores.
  final Color? errorColor;

  const NativeUiThemeData({
    this.brightness,
    this.primaryColor,
    this.onPrimaryColor,
    this.secondaryColor,
    this.onSurfaceColor,
    this.onSurfaceVariantColor,
    this.errorColor,
  });

  /// Crea una copia de esta configuración sobrescribiendo los campos indicados.
  NativeUiThemeData copyWith({
    Brightness? brightness,
    Color? primaryColor,
    Color? onPrimaryColor,
    Color? secondaryColor,
    Color? onSurfaceColor,
    Color? onSurfaceVariantColor,
    Color? errorColor,
  }) {
    return NativeUiThemeData(
      brightness: brightness ?? this.brightness,
      primaryColor: primaryColor ?? this.primaryColor,
      onPrimaryColor: onPrimaryColor ?? this.onPrimaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      onSurfaceColor: onSurfaceColor ?? this.onSurfaceColor,
      onSurfaceVariantColor:
          onSurfaceVariantColor ?? this.onSurfaceVariantColor,
      errorColor: errorColor ?? this.errorColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NativeUiThemeData &&
        other.brightness == brightness &&
        other.primaryColor == primaryColor &&
        other.onPrimaryColor == onPrimaryColor &&
        other.secondaryColor == secondaryColor &&
        other.onSurfaceColor == onSurfaceColor &&
        other.onSurfaceVariantColor == onSurfaceVariantColor &&
        other.errorColor == errorColor;
  }

  @override
  int get hashCode => Object.hash(
        brightness,
        primaryColor,
        onPrimaryColor,
        secondaryColor,
        onSurfaceColor,
        onSurfaceVariantColor,
        errorColor,
      );
}

/// Paleta resuelta lista para usarse durante el renderizado de iconos y animaciones.
@immutable
class ResolvedNativeUiColors {
  final Brightness brightness;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color error;

  const ResolvedNativeUiColors({
    required this.brightness,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.error,
  });

  /// Indica si el contexto efectivo se encuentra en modo oscuro.
  bool get isDark => brightness == Brightness.dark;
}

/// [InheritedWidget] ligero y opcional para inyectar una paleta global a todos
/// los iconos y animaciones descendientes de `flutter_native_ui_nyk`.
///
/// No es obligatorio envolver la app con [NativeUiTheme]: cuando no existe un
/// ancestro, [NativeUiTheme.resolve] detecta automáticamente el modo claro u
/// oscuro desde el árbol estándar de `flutter/widgets.dart` ([IconTheme],
/// [DefaultTextStyle] y [MediaQuery]).
class NativeUiTheme extends InheritedWidget {
  final NativeUiThemeData data;

  const NativeUiTheme({
    super.key,
    required this.data,
    required super.child,
  });

  /// Obtiene la configuración de [NativeUiTheme] más cercana, si existe.
  static NativeUiThemeData? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<NativeUiTheme>()?.data;
  }

  /// Resuelve el brillo y la paleta efectiva usando únicamente primitivas de
  /// `package:flutter/widgets.dart`.
  static ResolvedNativeUiColors resolve(BuildContext context) {
    final themeData = maybeOf(context);

    final inheritedIconColor =
        context.dependOnInheritedWidgetOfExactType<IconTheme>()?.data.color;

    Brightness brightness;
    if (themeData?.brightness != null) {
      brightness = themeData!.brightness!;
    } else if (inheritedIconColor != null && inheritedIconColor.a > 0) {
      brightness = inheritedIconColor.computeLuminance() >= 0.5
          ? Brightness.dark
          : Brightness.light;
    } else {
      final inheritedTextColor = DefaultTextStyle.of(context).style.color;
      if (inheritedTextColor != null && inheritedTextColor.a > 0) {
        brightness = inheritedTextColor.computeLuminance() >= 0.5
            ? Brightness.dark
            : Brightness.light;
      } else {
        brightness =
            MediaQuery.maybePlatformBrightnessOf(context) ?? Brightness.light;
      }
    }

    final isDark = brightness == Brightness.dark;

    return ResolvedNativeUiColors(
      brightness: brightness,
      primary: themeData?.primaryColor ??
          (isDark ? const Color(0xFFD0BCFF) : const Color(0xFF6750A4)),
      onPrimary: themeData?.onPrimaryColor ??
          (isDark ? const Color(0xFF381E72) : const Color(0xFFFFFFFF)),
      secondary: themeData?.secondaryColor ??
          (isDark ? const Color(0xFFCCC2DC) : const Color(0xFF625B71)),
      onSurface: themeData?.onSurfaceColor ??
          inheritedIconColor ??
          (isDark ? const Color(0xFFE6E1E5) : const Color(0xFF1C1B1F)),
      onSurfaceVariant: themeData?.onSurfaceVariantColor ??
          (isDark ? const Color(0xFFCAC4D0) : const Color(0xFF49454F)),
      error: themeData?.errorColor ??
          (isDark ? const Color(0xFFF2B8B5) : const Color(0xFFB3261E)),
    );
  }

  @override
  bool updateShouldNotify(covariant NativeUiTheme oldWidget) =>
      oldWidget.data != data;
}
