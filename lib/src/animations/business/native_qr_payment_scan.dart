import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de escaneo y verificación de pago por código QR (60-120 FPS).
class NativeQrPaymentScan extends StatefulWidget {
  final double size;
  final Color? qrColor;
  final Color? laserColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeQrPaymentScan({
    super.key,
    this.size = 56.0,
    this.qrColor,
    this.laserColor,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeQrPaymentScan> createState() => _NativeQrPaymentScanState();
}

class _NativeQrPaymentScanState extends State<NativeQrPaymentScan>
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
  void didUpdateWidget(covariant NativeQrPaymentScan oldWidget) {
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
    final palette = (widget.qrColor == null || widget.laserColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final qrColor = widget.qrColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF263238));
    final laserColor = widget.laserColor ??
        (palette!.isDark ? const Color(0xFF00E676) : const Color(0xFF00C853));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _QrPaymentScanPainter(
            animation: _controller,
            qrColor: qrColor,
            laserColor: laserColor,
          ),
        ),
      ),
    );
  }
}

class _QrPaymentScanPainter extends CustomPainter {
  static final Path _cornersPath = Path()
    // Esquina superior izquierda
    ..moveTo(6.0, 15.0)
    ..lineTo(6.0, 9.0)
    ..quadraticBezierTo(6.0, 6.0, 9.0, 6.0)
    ..lineTo(15.0, 6.0)
    // Esquina superior derecha
    ..moveTo(41.0, 6.0)
    ..lineTo(47.0, 6.0)
    ..quadraticBezierTo(50.0, 6.0, 50.0, 9.0)
    ..lineTo(50.0, 15.0)
    // Esquina inferior derecha
    ..moveTo(50.0, 41.0)
    ..lineTo(50.0, 47.0)
    ..quadraticBezierTo(50.0, 50.0, 47.0, 50.0)
    ..lineTo(41.0, 50.0)
    // Esquina inferior izquierda
    ..moveTo(15.0, 50.0)
    ..lineTo(9.0, 50.0)
    ..quadraticBezierTo(6.0, 50.0, 6.0, 47.0)
    ..lineTo(6.0, 41.0);

  static final RRect _topLeftFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(13.0, 13.0, 11.0, 11.0),
    const Radius.circular(2.0),
  );
  static final RRect _topRightFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(32.0, 13.0, 11.0, 11.0),
    const Radius.circular(2.0),
  );
  static final RRect _bottomLeftFinder = RRect.fromRectAndRadius(
    const Rect.fromLTWH(13.0, 32.0, 11.0, 11.0),
    const Radius.circular(2.0),
  );

  static const List<Rect> _qrDataDots = [
    Rect.fromLTWH(16.5, 16.5, 4.0, 4.0),
    Rect.fromLTWH(35.5, 16.5, 4.0, 4.0),
    Rect.fromLTWH(16.5, 35.5, 4.0, 4.0),
    Rect.fromLTWH(26.5, 14.5, 3.0, 3.0),
    Rect.fromLTWH(26.5, 21.0, 3.0, 3.0),
    Rect.fromLTWH(14.5, 26.5, 3.0, 3.0),
    Rect.fromLTWH(21.0, 26.5, 3.0, 3.0),
    Rect.fromLTWH(26.5, 26.5, 3.0, 3.0),
    Rect.fromLTWH(32.5, 26.5, 3.5, 3.5),
    Rect.fromLTWH(39.0, 26.5, 3.5, 3.5),
    Rect.fromLTWH(32.5, 33.0, 3.5, 3.5),
    Rect.fromLTWH(39.0, 39.0, 3.5, 3.5),
    Rect.fromLTWH(32.5, 39.0, 3.5, 3.5),
    Rect.fromLTWH(39.0, 33.0, 3.5, 3.5),
  ];

  final Animation<double> animation;
  final Color qrColor;
  final Color laserColor;

  _QrPaymentScanPainter({
    required this.animation,
    required this.qrColor,
    required this.laserColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = Curves.easeInOut.transform(animation.value);
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Esquinas del visor de cámara
    final cornerPaint = Paint()
      ..color = qrColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    canvas.drawPath(_cornersPath, cornerPaint);

    // Bloques QR
    final qrStroke = Paint()
      ..color = qrColor.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..isAntiAlias = true;
    final qrFill = Paint()
      ..color = qrColor.withValues(alpha: 0.85)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_topLeftFinder, qrStroke);
    canvas.drawRRect(_topRightFinder, qrStroke);
    canvas.drawRRect(_bottomLeftFinder, qrStroke);
    for (final dot in _qrDataDots) {
      canvas.drawRect(dot, qrFill);
    }

    // Haz láser de escaneo horizontal con halo suave
    final laserY = 12.0 + progress * 32.0;

    final haloPaint = Paint()
      ..color = laserColor.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(9.0, laserY - 4.0, 47.0, laserY + 4.0),
        const Radius.circular(3.0),
      ),
      haloPaint,
    );

    final laserLine = Paint()
      ..color = laserColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    canvas.drawLine(Offset(8.5, laserY), Offset(47.5, laserY), laserLine);
  }

  @override
  bool shouldRepaint(covariant _QrPaymentScanPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.qrColor != qrColor ||
      oldDelegate.laserColor != laserColor;
}
