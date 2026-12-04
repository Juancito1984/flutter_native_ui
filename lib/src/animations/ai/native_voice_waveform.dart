import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de onda de voz fluida para asistentes de IA y dictado (60–120 FPS).
///
/// Opcionalmente acepta [amplitude] (`0.0` a `1.0`) para modular las barras en tiempo real
/// según la entrada de micrófono.
class NativeVoiceWaveform extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  /// Amplitud opcional del micrófono entre `0.0` y `1.0`.
  final double? amplitude;

  const NativeVoiceWaveform({
    super.key,
    this.size = 56.0,
    this.color,
    this.accentColor,
    this.duration = const Duration(milliseconds: 1100),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
    this.amplitude,
  });

  @override
  State<NativeVoiceWaveform> createState() => _NativeVoiceWaveformState();
}

class _NativeVoiceWaveformState extends State<NativeVoiceWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener(_handleStatusChange);
  }

  NativeAnimationMode get _effectiveMode =>
      widget.repeat ? NativeAnimationMode.repeat : NativeAnimationMode.forward;

  void _handleStatusChange(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onCompleted?.call();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    syncNativeAnimationController(
      controller: _controller,
      duration: widget.duration,
      disableAnimations: MediaQuery.disableAnimationsOf(context),
      mode: _effectiveMode,
      animate: widget.animate,
    );
  }

  @override
  void didUpdateWidget(covariant NativeVoiceWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.animate != widget.animate ||
        oldWidget.repeat != widget.repeat) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: _effectiveMode,
        animate: widget.animate,
        modeChanged: oldWidget.repeat != widget.repeat,
      );
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatusChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = (widget.color == null || widget.accentColor == null)
        ? NativeUiTheme.resolve(context)
        : null;
    final barColor = widget.color ??
        (palette!.isDark ? palette.primary : const Color(0xFF7B2CBF));
    final tipColor = widget.accentColor ??
        (palette!.isDark ? palette.secondary : const Color(0xFF00BFA5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _VoiceWaveformPainter(
            animation: _controller,
            barColor: barColor,
            accentColor: tipColor,
            amplitude: widget.amplitude,
          ),
        ),
      ),
    );
  }
}

class _VoiceWaveformPainter extends CustomPainter {
  final Animation<double> animation;
  final Color barColor;
  final Color accentColor;
  final double? amplitude;

  _VoiceWaveformPainter({
    required this.animation,
    required this.barColor,
    required this.accentColor,
    required this.amplitude,
  }) : super(repaint: animation);

  static const List<double> _baseProfile = [
    0.35,
    0.6,
    0.85,
    1.0,
    0.85,
    0.6,
    0.35,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final ampFactor = amplitude != null ? (0.2 + 0.8 * amplitude!.clamp(0.0, 1.0)) : 1.0;

    for (int i = 0; i < 7; i++) {
      final x = 3.6 + i * 2.8;
      final phase = t * 2 * math.pi + i * 0.72;
      final osc = 0.45 + 0.55 * (0.5 + 0.5 * math.sin(phase));
      final barHeight = (3.2 + 12.6 * _baseProfile[i] * osc * ampFactor).clamp(2.4, 17.5);
      final top = 12.0 - barHeight / 2;

      final paint = Paint()
        ..color = Color.lerp(barColor, accentColor, (i / 6.0))!
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 0.9, top, 1.8, barHeight),
          const Radius.circular(0.9),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VoiceWaveformPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.barColor != barColor ||
      oldDelegate.accentColor != accentColor ||
      oldDelegate.amplitude != amplitude;
}
