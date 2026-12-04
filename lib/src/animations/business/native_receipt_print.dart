import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de impresión térmica de comprobante / ticket POS (60-120 FPS).
class NativeReceiptPrint extends StatefulWidget {
  final double size;
  final Color? printerColor;
  final Color? paperColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeReceiptPrint({
    super.key,
    this.size = 56.0,
    this.printerColor,
    this.paperColor,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeReceiptPrint> createState() => _NativeReceiptPrintState();
}

class _NativeReceiptPrintState extends State<NativeReceiptPrint>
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
  void didUpdateWidget(covariant NativeReceiptPrint oldWidget) {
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
    final palette = (widget.printerColor == null || widget.paperColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final printerColor = widget.printerColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final paperColor = widget.paperColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00897B));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _ReceiptPrintPainter(
            animation: _controller,
            printerColor: printerColor,
            paperColor: paperColor,
          ),
        ),
      ),
    );
  }
}

class _ReceiptPrintPainter extends CustomPainter {
  static final RRect _bodyRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.0, 26.0, 40.0, 22.0),
    const Radius.circular(5.0),
  );

  static final RRect _slotRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(14.0, 24.5, 28.0, 3.0),
    const Radius.circular(1.5),
  );

  final Animation<double> animation;
  final Color printerColor;
  final Color paperColor;

  _ReceiptPrintPainter({
    required this.animation,
    required this.printerColor,
    required this.paperColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Fase de salida del papel (0.0 -> 0.72 sube suavemente, luego pausa y desvanece)
    final slideProgress = Curves.easeOutCubic.transform(
      (progress / 0.72).clamp(0.0, 1.0),
    );
    final fadeAlpha =
        progress > 0.85 ? ((1.0 - progress) / 0.15).clamp(0.0, 1.0) : 1.0;

    final paperHeight = 4.0 + slideProgress * 18.0;
    final paperTop = 26.0 - paperHeight;

    // Ticket recortado emergiendo de la ranura superior
    canvas.save();
    canvas.clipRect(const Rect.fromLTRB(12.0, 4.0, 44.0, 26.5));

    final ticketPath = Path()
      ..moveTo(16.5, 26.5)
      ..lineTo(16.5, paperTop + 2.0)
      ..lineTo(19.3, paperTop)
      ..lineTo(22.2, paperTop + 2.0)
      ..lineTo(25.1, paperTop)
      ..lineTo(28.0, paperTop + 2.0)
      ..lineTo(30.9, paperTop)
      ..lineTo(33.8, paperTop + 2.0)
      ..lineTo(36.7, paperTop)
      ..lineTo(39.5, paperTop + 2.0)
      ..lineTo(39.5, 26.5)
      ..close();

    final paperFill = Paint()
      ..color = paperColor.withValues(alpha: 0.18 * fadeAlpha)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final paperStroke = Paint()
      ..color = paperColor.withValues(alpha: fadeAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(ticketPath, paperFill);
    canvas.drawPath(ticketPath, paperStroke);

    // Líneas impresas en el ticket
    final linePaint = Paint()
      ..color = paperColor.withValues(alpha: 0.9 * fadeAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    if (paperHeight > 9.0) {
      canvas.drawLine(
        Offset(20.5, paperTop + 6.5),
        Offset(35.5, paperTop + 6.5),
        linePaint,
      );
    }
    if (paperHeight > 14.0) {
      canvas.drawLine(
        Offset(20.5, paperTop + 11.2),
        Offset(32.5, paperTop + 11.2),
        linePaint,
      );
    }
    if (paperHeight > 18.5) {
      canvas.drawLine(
        Offset(20.5, paperTop + 15.8),
        Offset(35.5, paperTop + 15.8),
        linePaint,
      );
    }
    canvas.restore();

    // Cuerpo de la impresora POS
    final bodyFill = Paint()
      ..color = printerColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final bodyStroke = Paint()
      ..color = printerColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_bodyRRect, bodyFill);
    canvas.drawRRect(_bodyRRect, bodyStroke);

    // Ranura superior
    canvas.drawRRect(
      _slotRRect,
      Paint()
        ..color = printerColor
        ..style = PaintingStyle.fill,
    );

    // Detalle frontal y LED parpadeante de impresión activa
    canvas.drawLine(
      const Offset(14.0, 40.5),
      const Offset(42.0, 40.5),
      bodyStroke..strokeWidth = 1.8,
    );

    final ledPulse =
        0.45 + 0.55 * (0.5 + 0.5 * math.sin(progress * math.pi * 4));
    canvas.drawCircle(
      const Offset(40.5, 33.5),
      2.4,
      Paint()
        ..color = paperColor.withValues(alpha: ledPulse)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _ReceiptPrintPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.printerColor != printerColor ||
      oldDelegate.paperColor != paperColor;
}
