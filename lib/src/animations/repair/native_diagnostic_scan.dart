import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de escaneo y diagnóstico de circuito PCB (60-120 FPS).
class NativeDiagnosticScan extends StatefulWidget {
  final double size;
  final Color? boardColor;
  final Color? scanColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeDiagnosticScan({
    super.key,
    this.size = 56.0,
    this.boardColor,
    this.scanColor,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeDiagnosticScan> createState() => _NativeDiagnosticScanState();
}

class _NativeDiagnosticScanState extends State<NativeDiagnosticScan>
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
      widget.repeat ? NativeAnimationMode.repeatReverse : NativeAnimationMode.forward;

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
  void didUpdateWidget(covariant NativeDiagnosticScan oldWidget) {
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
    final palette = (widget.boardColor == null || widget.scanColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final boardColor = widget.boardColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final scanColor = widget.scanColor ??
        (palette!.isDark ? const Color(0xFF00E5FF) : const Color(0xFF00ACC1));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _DiagnosticScanPainter(
            animation: _controller,
            boardColor: boardColor,
            scanColor: scanColor,
          ),
        ),
      ),
    );
  }
}

class _DiagnosticScanPainter extends CustomPainter {
  static final RRect _boardRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.0, 8.0, 40.0, 40.0),
    const Radius.circular(6.0),
  );

  static final RRect _chipRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(21.5, 21.5, 13.0, 13.0),
    const Radius.circular(2.5),
  );

  static final Path _tracesPath = Path()
    ..moveTo(15.0, 16.0)
    ..lineTo(24.0, 16.0)
    ..lineTo(24.0, 21.5)
    ..moveTo(34.5, 25.5)
    ..lineTo(41.0, 25.5)
    ..lineTo(41.0, 16.0)
    ..moveTo(21.5, 30.5)
    ..lineTo(15.0, 30.5)
    ..lineTo(15.0, 40.0)
    ..moveTo(31.0, 34.5)
    ..lineTo(31.0, 40.0)
    ..lineTo(41.0, 40.0);

  static const List<Offset> _testNodes = [
    Offset(15.0, 16.0),
    Offset(41.0, 16.0),
    Offset(28.0, 28.0),
    Offset(15.0, 40.0),
    Offset(41.0, 40.0),
  ];

  final Animation<double> animation;
  final Color boardColor;
  final Color scanColor;

  _DiagnosticScanPainter({
    required this.animation,
    required this.boardColor,
    required this.scanColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = Curves.easeInOut.transform(animation.value);
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    final boardFill = Paint()
      ..color = boardColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final boardStroke = Paint()
      ..color = boardColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Placa PCB, pistas y chip central
    canvas.drawRRect(_boardRRect, boardFill);
    canvas.drawRRect(_boardRRect, boardStroke);
    canvas.drawPath(_tracesPath, boardStroke..strokeWidth = 1.6);
    canvas.drawRRect(
        _chipRRect, boardFill..color = boardColor.withValues(alpha: 0.2));
    canvas.drawRRect(_chipRRect, boardStroke..strokeWidth = 1.8);

    // Posición vertical de la barra de diagnóstico
    final scanY = 12.0 + progress * 32.0;

    // Iluminación reactiva de los nodos de prueba cercanos al haz
    for (final node in _testNodes) {
      final dist = (node.dy - scanY).abs();
      final active = (1.0 - (dist / 12.0)).clamp(0.0, 1.0);
      if (active > 0.05) {
        canvas.drawCircle(
          node,
          3.0 + active * 2.4,
          Paint()
            ..color = scanColor.withValues(alpha: active * 0.35)
            ..style = PaintingStyle.fill
            ..isAntiAlias = true,
        );
      }
      canvas.drawCircle(
        node,
        2.3,
        Paint()
          ..color = Color.lerp(boardColor, scanColor, active)!
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
    }

    // Haz escáner horizontal con estela suave
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(9.5, scanY - 3.5, 46.5, scanY + 3.5),
        const Radius.circular(2.5),
      ),
      Paint()
        ..color = scanColor.withValues(alpha: 0.22)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawLine(
      Offset(9.5, scanY),
      Offset(46.5, scanY),
      Paint()
        ..color = scanColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _DiagnosticScanPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.boardColor != boardColor ||
      oldDelegate.scanColor != scanColor;
}
