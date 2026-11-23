# ⚡ Guía de Animaciones Nativas (60–120 FPS)

Las **48 animaciones nativas** de **`flutter_native_ui_nyk`** están construidas sobre `AnimationController` y `CustomPainter` con **0 rebuilds de widgets por frame**. Cada animación se encuentra envuelta en un widget `RepaintBoundary` para garantizar el máximo rendimiento a 60–120 FPS.

---

## ⚙️ Propiedades Comunes de las Animaciones

La mayoría de los widgets de animación aceptan los siguientes parámetros configurables:

| Parámetro | Tipo | Valor por Defecto | Descripción |
| :--- | :--- | :--- | :--- |
| **`size`** | `double` | Variables (`48.0` a `64.0`) | Dimensión cuadrada (ancho y alto) de la animación. |
| **`duration`** | `Duration` | `Duration(milliseconds: 1500)` | Tiempo de ciclo completo de la animación (actualizable dinámicamente vía `didUpdateWidget`). |
| **`color`** | `Color?` | `null` | Color primario de la animación (si aplica). |
| **`semanticLabel`** | `String?` | `null` | Etiqueta descriptiva opcional para lectores de pantalla (`Semantics`). |

> **Accesibilidad de movimiento reducido:** Todas las animaciones respetan automáticamente `MediaQuery.disableAnimationsOf(context)`, pausando el movimiento continuo y mostrando un fotograma estático limpio cuando el usuario tiene activada la reducción de animaciones en el sistema.

---

## 🎭 Catálogo Completo de las 48 Animaciones Nativas

### 1. 💼 Negocios, Cobranzas, Pagos QR & Préstamos (`business` / `loans`)

- **`NativeCashPaymentFlow`** (`NativeAnimations.cashPaymentFlow`): Flujo dinámico de billetes en efectivo ingresando a caja/billetera al registrar un pago o cobro de cuota.
- **`NativeQrPaymentScan`** (`NativeAnimations.qrPaymentScan`): Visor de escaneo QR con haz láser horizontal animado para cobros y validaciones.
- **`NativeReceiptPrint`** (`NativeAnimations.receiptPrint`): Impresora POS térmica emitiendo un ticket zig-zag con LED de estado parpadeante.
- **`NativeLoanProgressArc`** (`NativeAnimations.loanProgressArc`): Arco circular animado de progreso de amortización de préstamos y saldos liquidados.
- **`NativePaidStampAnimation`** (`NativeAnimations.paidStamp`): Efecto de impacto visual de sello inclinado con la inscripción "PAID" para créditos cancelados.
- **`NativeOverdueAlertPulse`** (`NativeAnimations.overdueAlertPulse`): Reloj de cuota vencida con breve vibración de alerta y onda roja pulsante de mora.
- **`NativeCapitalGrowth`** (`NativeAnimations.capitalGrowth`): Columnas de capital creciendo escalonadamente con flecha ascendente de rendimiento.

### 2. 🔧 Taller de Microsoldadura & Electrónica (`repair`)

- **`NativeSolderingHeat`** (`NativeAnimations.solderingHeat`): Punta de cautín apoyándose sobre pad PCB con brillo térmico incandescente y volutas ascendentes de flux.
- **`NativeDiagnosticScan`** (`NativeAnimations.diagnosticScan`): Haz de diagnóstico recorriendo una placa PCB e iluminando dinámicamente los nodos de prueba.

### 3. 🤖 Inteligencia Artificial & Chatbots (`ai`)

- **`NativeAiThinkingOrbit`**: Esfera central con partículas en órbitas elípticas rotando mientras la IA genera una respuesta.
- **`NativeTypingIndicator`**: Tres puntos de escritura oscilando ("Escribiendo...").

### 4. 🔒 Seguridad & Biometría (`security`)

- **`NativeFingerprintScan`**: Huella dactilar con rayo láser horizontal animado subiendo y bajando.

### 5. 💳 Finanzas & Pagos (`finance`)

- **`NativeCreditCardNfc`**: Tarjeta de crédito emitiendo ondas de señal *Contactless* (NFC) en vivo.
- **`NativeCryptoChartUp`**: Gráfica de velas / tendencia cripto dibujándose en tiempo real.

### 6. 🏋️ Salud & Fitness (`fitness`)

- **`NativeWaterWaveFill`**: Gota de agua llenándose con ondas de líquido animadas.

### 7. 📦 Logística & Envíos (`logistics`)

- **`NativeTruckMoving`**: Camión de reparto avanzando en vivo con ruedas giratorias y viento.
- **`NativeRadarPin`**: Pin de mapa emitiendo pulso radial de búsqueda por GPS.

### 8. 🔥 Firebase & Nube (`cloud`)

- **`NativeCloudSync`**: Nube con flechas circulares de sincronización giratoria continua.
- **`NativeDataUpload`**: Nube con flecha de carga animada de abajo hacia arriba.
- **`NativeDataDownload`**: Nube con flecha de descarga animada de arriba hacia abajo.
- **`NativeDatabaseOffline`**: Base de datos con pulso de advertencia y estado fuera de línea.
- **`NativeCloudSyncSuccess`** (`NativeAnimations.cloudSyncSuccess`): Nube con trazado dinámico de checkmark y onda de confirmación de respaldo completado.

### 9. 🌀 Cargadores y Spinners (`loaders`)

- **`NativeLoadingSpinner`**: Spinner circular nativo fluido ultra liviano.
- **`NativePulsingHeart`**: Corazón con latido rítmico continuo.
- **`NativePulseRipple`**: Ondas concéntricas de pulso radial.
- **`NativeBouncingDots`**: Tres puntos rebotando en secuencia armónica.

### 10. ✅ Retroalimentación (`feedback`)

- **`NativeSuccessCheckmark`**: Marca de verificación (*Checkmark*) animada con efecto de trazado en vivo.
- **`NativeErrorCross`**: Cruz de error animada con dibujo de trazo de esquina a esquina.
- **`NativeWaveBars`**: Barras de onda de audio/voz oscilantes.
- **`NativeConfettiBurst`** (`NativeAnimations.confettiBurst`): Explosión festiva de confeti multicolor para goles, campeonatos, pagos completados y logros.

### 11. ✨ Interfaz de Usuario Avanzada (`ui`)

- **`NativeShimmerButton`**: Botón interactivo con destello de luz metálico continuo (*Shimmer*).
- **`NativePulseBadge`**: Insignia con halo de brillo radiante de notificación.
- **`NativeSkeletonShimmer`**: Bloque de carga esqueleto (*Skeleton Loader*) con degradado en movimiento.
- **`NativeRingProgress`**: Anillo circular de progreso con degradado.
- **`NativeLiveBroadcastDot`** (`NativeAnimations.liveBroadcastDot`): Indicador "EN VIVO / LIVE" con ondas concéntricas expansivas.
- **`NativeEmptyStateFloat`** (`NativeAnimations.emptyStateFloat`): Caja vacía flotando suavemente con sombra reactiva y chispas para estados vacíos de listas y búsquedas.

### 12. 🎭 Animaciones Temáticas Industriales

- **`NativeCartBadgePulse`** *(E-Commerce)*: Carrito de compras con número de items oscilante.
- **`NativeIdeaBulbGlow`** *(Educación)*: Bombilla con filamento y rayos de luz resplandeciente.
- **`NativeExcavatorDigging`** *(Ingeniería)*: Excavadora con brazo mecánico en movimiento de excavación.
- **`NativeCoffeeSteam`** *(Gastronomía)*: Taza de café con ondas de vapor flotantes y ascendentes.
- **`NativeSoccerBallBounce`** *(Fútbol)*: Balón de fútbol rebotando con física de sombra dinámica.
- **`NativeMatchTimerPulse`** *(Fútbol)*: Cronómetro de partido en vivo con aguja giratoria, arco de tiempo y pulso superior.
- **`NativeAudioEqualizer`** *(Música)*: Ecualizador gráfico de música con 4 barras independientes.
- **`NativeMetronomeSwing`** *(Música)*: Metrónomo con péndulo oscilante y destello visual de compás (BPM).
- **`NativeAutoScrollIndicator`** *(Música)*: Cápsula con 3 chevrones en cascada rítmica para auto-scroll de letras y acordes.
- **`NativeHeartbeatPulse`** *(Farmacia)*: Línea de electrocardiograma (ECG) con trazo en movimiento.
- **`NativePillDrip`** *(Farmacia)*: Cápsula goteando sustancia médica activa.
- **`NativeFlightTakeoff`** *(Viajes)*: Avión despegando sobre línea de horizonte animada.

---

## 💻 Ejemplos de Integración

### 1. Indicador de IA Pensando
```dart
import 'package:material_ui/material_ui.dart'; // o package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

Widget aiThinking() {
  return const Column(
    children: [
      NativeAiThinkingOrbit(size: 64),
      SizedBox(height: 12),
      Text('Generando respuesta de IA...'),
    ],
  );
}
```

---

### 2. Animación NFC de Tarjeta de Crédito
```dart
Widget pagoNfc() {
  return const NativeCreditCardNfc(
    width: 64,
    height: 42,
  );
}
```

---

### 3. Botón de Acción Principal con Efecto Shimmer
```dart
NativeShimmerButton(
  text: 'PROCESAR PAGO',
  height: 52,
  onPressed: () {
    print('Procesando pago...');
  },
);
```
