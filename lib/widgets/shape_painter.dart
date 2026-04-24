import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class ShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  final bool isShadow;
  final double rotationAngle;

  ShapePainter({
    required this.shapeType,
    required this.color,
    this.isShadow = false,
    this.rotationAngle = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isShadow ? Colors.black.withOpacity(0.85) : color
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.38;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotationAngle * math.pi / 180);
    canvas.translate(-center.dx, -center.dy);

    switch (shapeType) {
      case ShapeType.cube: _drawCube(canvas, center, radius, paint, size); break;
      case ShapeType.sphere: _drawSphere(canvas, center, radius, paint); break;
      case ShapeType.pyramid: _drawPyramid(canvas, center, radius, paint, size); break;
      case ShapeType.cylinder: _drawCylinder(canvas, center, radius, paint, size); break;
      case ShapeType.star: _drawStar(canvas, center, radius, paint, 5); break;
      case ShapeType.heart: _drawHeart(canvas, center, radius, paint); break;
      case ShapeType.diamond: _drawDiamond(canvas, center, radius, paint); break;
      case ShapeType.cross: _drawCross(canvas, center, radius, paint); break;
      case ShapeType.arrow: _drawArrow(canvas, center, radius, paint); break;
      case ShapeType.moon: _drawMoon(canvas, center, radius, paint); break;
      case ShapeType.hexagon: _drawHexagon(canvas, center, radius, paint); break;
      case ShapeType.triangle: _drawTriangle(canvas, center, radius, paint); break;
    }
    canvas.restore();
    if (!isShadow) _addSheen(canvas, center, radius, size);
  }

  void _drawCube(Canvas canvas, Offset c, double r, Paint paint, Size size) {
    final s = r * 0.85;
    canvas.drawRect(Rect.fromCenter(center: c, width: s * 2, height: s * 2), paint);
    if (!isShadow) {
      final topPaint = Paint()..color = color.withOpacity(0.7)..style = PaintingStyle.fill;
      canvas.drawPath(Path()
        ..moveTo(c.dx - s, c.dy - s)..lineTo(c.dx - s + s * 0.5, c.dy - s - s * 0.5)
        ..lineTo(c.dx + s + s * 0.5, c.dy - s - s * 0.5)..lineTo(c.dx + s, c.dy - s)..close(), topPaint);
      final rightPaint = Paint()..color = color.withOpacity(0.5)..style = PaintingStyle.fill;
      canvas.drawPath(Path()
        ..moveTo(c.dx + s, c.dy - s)..lineTo(c.dx + s + s * 0.5, c.dy - s - s * 0.5)
        ..lineTo(c.dx + s + s * 0.5, c.dy + s - s * 0.5)..lineTo(c.dx + s, c.dy + s)..close(), rightPaint);
    }
  }

  void _drawSphere(Canvas canvas, Offset c, double r, Paint paint) {
    if (isShadow) {
      canvas.drawCircle(c, r, paint);
    } else {
      final gPaint = Paint()..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3), radius: 0.8,
        colors: [color.withOpacity(0.9), color, color.withOpacity(0.6)],
      ).createShader(Rect.fromCircle(center: c, radius: r));
      canvas.drawCircle(c, r, gPaint);
    }
  }

  void _drawPyramid(Canvas canvas, Offset c, double r, Paint paint, Size size) {
    canvas.drawPath(Path()
      ..moveTo(c.dx, c.dy - r)..lineTo(c.dx + r, c.dy + r * 0.7)
      ..lineTo(c.dx - r, c.dy + r * 0.7)..close(), paint);
    if (!isShadow) {
      canvas.drawPath(Path()
        ..moveTo(c.dx, c.dy - r)..lineTo(c.dx + r, c.dy + r * 0.7)
        ..lineTo(c.dx + r * 0.3, c.dy + r * 0.7)..close(),
          Paint()..color = color.withOpacity(0.6)..style = PaintingStyle.fill);
    }
  }

  void _drawCylinder(Canvas canvas, Offset c, double r, Paint paint, Size size) {
    final w = r * 1.2; final h = r * 1.6;
    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromCenter(center: c, width: w * 2, height: h), Radius.circular(w)), paint);
    if (!isShadow) {
      canvas.drawOval(Rect.fromCenter(center: Offset(c.dx, c.dy - h / 2), width: w * 2, height: w * 0.6),
          Paint()..color = color.withOpacity(0.8)..style = PaintingStyle.fill);
    }
  }

  void _drawStar(Canvas canvas, Offset c, double r, Paint paint, int points) {
    final path = Path();
    final innerR = r * 0.4;
    for (int i = 0; i < points * 2; i++) {
      final angle = (i * math.pi / points) - math.pi / 2;
      final radius = i.isEven ? r : innerR;
      final x = c.dx + radius * math.cos(angle);
      final y = c.dy + radius * math.sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(Path()
      ..moveTo(c.dx, c.dy + r * 0.3)
      ..cubicTo(c.dx - r * 1.2, c.dy - r * 0.5, c.dx - r * 1.2, c.dy - r * 1.3, c.dx, c.dy - r * 0.5)
      ..cubicTo(c.dx + r * 1.2, c.dy - r * 1.3, c.dx + r * 1.2, c.dy - r * 0.5, c.dx, c.dy + r * 0.3)
      ..close(), paint);
  }

  void _drawDiamond(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(Path()
      ..moveTo(c.dx, c.dy - r)..lineTo(c.dx + r * 0.65, c.dy)
      ..lineTo(c.dx, c.dy + r)..lineTo(c.dx - r * 0.65, c.dy)..close(), paint);
  }

  void _drawCross(Canvas canvas, Offset c, double r, Paint paint) {
    final w = r * 0.45;
    canvas.drawRect(Rect.fromCenter(center: c, width: w * 2, height: r * 2), paint);
    canvas.drawRect(Rect.fromCenter(center: c, width: r * 2, height: w * 2), paint);
  }

  void _drawArrow(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(Path()
      ..moveTo(c.dx - r, c.dy - r * 0.2)..lineTo(c.dx, c.dy - r * 0.2)..lineTo(c.dx, c.dy - r * 0.6)
      ..lineTo(c.dx + r, c.dy)..lineTo(c.dx, c.dy + r * 0.6)..lineTo(c.dx, c.dy + r * 0.2)
      ..lineTo(c.dx - r, c.dy + r * 0.2)..close(), paint);
  }

  void _drawMoon(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)), paint);
    canvas.drawOval(Rect.fromCircle(center: Offset(c.dx + r * 0.4, c.dy - r * 0.1), radius: r * 0.8),
        Paint()..color = isShadow ? Colors.grey.shade900 : const Color(0xFF1A1A2E)..style = PaintingStyle.fill);
  }

  void _drawHexagon(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 30) * math.pi / 180;
      i == 0 ? path.moveTo(c.dx + r * math.cos(angle), c.dy + r * math.sin(angle))
          : path.lineTo(c.dx + r * math.cos(angle), c.dy + r * math.sin(angle));
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawTriangle(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawPath(Path()
      ..moveTo(c.dx, c.dy - r)..lineTo(c.dx + r, c.dy + r * 0.6)
      ..lineTo(c.dx - r, c.dy + r * 0.6)..close(), paint);
  }

  void _addSheen(Canvas canvas, Offset c, double r, Size size) {
    canvas.drawPath(Path()
      ..addOval(Rect.fromCenter(center: Offset(c.dx - r * 0.2, c.dy - r * 0.3), width: r * 0.8, height: r * 0.4)),
        Paint()..color = Colors.white.withOpacity(0.15)..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(ShapePainter old) => old.shapeType != shapeType || old.rotationAngle != rotationAngle;
}

class ShapeWidget extends StatelessWidget {
  final ShapeType shapeType;
  final Color color;
  final bool isShadow;
  final double rotationAngle;
  final double size;

  const ShapeWidget({
    super.key, required this.shapeType, required this.color,
    this.isShadow = false, this.rotationAngle = 0, this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size, height: size,
      child: CustomPaint(painter: ShapePainter(
        shapeType: shapeType, color: color, isShadow: isShadow, rotationAngle: rotationAngle,
      )),
    );
  }
}