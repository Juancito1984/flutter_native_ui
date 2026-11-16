import 'package:flutter/material.dart';

/// Animación nativa de flujo de billetes / pago de abono en efectivo ingresando a caja (60-120 FPS).
class NativeCashPaymentFlow extends StatefulWidget {
  final double size;
  final Color billColor;
  final Color walletColor;
  final Duration duration;

  const NativeCashPaymentFlow({
    super.key,
    this.size = 56.0,
    this.billColor = const Color(0xFF2E7D32),
    this.walletColor = const Color(0xFF5D4037),
    this.duration = const Duration(milliseconds: 1600),
  });

  @override
  State<NativeCashPaymentFlow> createState() => _NativeCashPaymentFlowState();
}

class _NativeCashPaymentFlowState extends State<NativeCashPaymentFlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: _CashPaymentFlowPainter(
                progress: _controller.value,
                billColor: widget.billColor,
                walletColor: widget.walletColor,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CashPaymentFlowPainter extends CustomPainter {
  final double progress;
  final Color billColor;
  final Color walletColor;

  const _CashPaymentFlowPainter({
    required this.progress,
    required this.billColor,
    required this.walletColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Billetera / Caja en la parte inferior
    final walletPaint = Paint()
      ..color = walletColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final walletStroke = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final walletRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8.0, 32.0, 40.0, 20.0),
      const Radius.circular(5.0),
    );
    canvas.drawRRect(walletRRect, walletPaint);
    canvas.drawRRect(walletRRect, walletStroke);

    // Broche dorado de la billetera
    canvas.drawCircle(const Offset(28.0, 37.0), 3.0, Paint()..color = const Color(0xFFFFD54F));

    // Billete flotando descendente (de y=6 a y=30)
    // progress va de 0.0 a 1.0
    final billY = 6.0 + (progress * 22.0);
    final billAlpha = progress < 0.2
        ? (progress / 0.2).clamp(0.0, 1.0)
        : (progress > 0.85 ? ((1.0 - progress) / 0.15).clamp(0.0, 1.0) : 1.0);

    final billPaint = Paint()
      ..color = billColor.withValues(alpha: billAlpha)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final billStroke = Paint()
      ..color = const Color(0xFF1B5E20).withValues(alpha: billAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..isAntiAlias = true;

    final billRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(13.0, billY, 30.0, 15.0),
      const Radius.circular(2.5),
    );

    canvas.drawRRect(billRect, billPaint);
    canvas.drawRRect(billRect, billStroke);

    // Símbolo de dinero en el billete
    canvas.drawCircle(
      Offset(28.0, billY + 7.5),
      3.2,
      Paint()..color = Colors.white.withValues(alpha: billAlpha * 0.9),
    );

    // Ondas o destellos de cobro exitoso
    if (progress > 0.6) {
      final sparkleAlpha = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);
      final spPaint = Paint()
        ..color = const Color(0xFFFFC107).withValues(alpha: (1.0 - sparkleAlpha) * 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(const Offset(10.0, 28.0), const Offset(6.0, 24.0), spPaint);
      canvas.drawLine(const Offset(46.0, 28.0), const Offset(50.0, 24.0), spPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CashPaymentFlowPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.billColor != billColor ||
      oldDelegate.walletColor != walletColor;
}
