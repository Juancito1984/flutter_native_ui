import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de usuario con escudo de rol y permisos administrativos.
class RoleUserShieldIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const RoleUserShieldIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = (color == null || secondaryColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF5E35B1));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _RoleUserShieldPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _RoleUserShieldPainter extends CustomPainter {
  static final Path _shouldersPath = Path()
    ..moveTo(3.4, 19.5)
    ..cubicTo(3.4, 15.2, 6.2, 13.4, 9.6, 13.4)
    ..cubicTo(10.8, 13.4, 11.8, 13.7, 12.6, 14.2);

  static final Path _shieldPath = Path()
    ..moveTo(17.0, 11.0)
    ..lineTo(20.6, 12.5)
    ..lineTo(20.6, 15.6)
    ..cubicTo(20.6, 18.2, 18.9, 19.9, 17.0, 20.8)
    ..cubicTo(15.1, 19.9, 13.4, 18.2, 13.4, 15.6)
    ..lineTo(13.4, 12.5)
    ..close();

  static final Path _checkPath = Path()
    ..moveTo(15.4, 15.8)
    ..lineTo(16.6, 17.0)
    ..lineTo(18.8, 14.6);

  final Color primaryColor;
  final Color accentColor;

  const _RoleUserShieldPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Cabeza y silueta de hombros del usuario
    canvas.drawCircle(const Offset(9.6, 7.2), 3.3, primaryStroke);
    canvas.drawPath(_shouldersPath, primaryStroke);

    // Escudo de rol / permisos con check interno
    canvas.drawPath(_shieldPath, accentFill);
    canvas.drawPath(_shieldPath, accentStroke);
    canvas.drawPath(_checkPath, accentStroke..strokeWidth = 1.45);
  }

  @override
  bool shouldRepaint(covariant _RoleUserShieldPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
