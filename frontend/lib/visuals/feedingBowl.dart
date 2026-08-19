import 'package:flutter/material.dart';
import '../classes/feedingMG.dart';

class BowlPainter extends CustomPainter {
  List<Dirt> dirtPositions;
  double dirtRadius;
  BowlPainter(this.dirtPositions, this.dirtRadius);
  @override
  void paint(Canvas canvas, Size size) {
    double r = size.width;
    final Paint paintB = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill; // Fill the shape

    canvas.drawCircle(
      // Bowl
      Offset(size.width / 2, size.height / 2), // Center
      size.width / 2, // Radius
      paintB,
    );

    for (Dirt d in dirtPositions) {
      Color c = Color.fromRGBO(79, 51, 27, 1);
      if (d.hp == 3) {
        c = Color.fromRGBO(79, 51, 27, 1);
      } else if (d.hp == 2) {
        c = Color.fromRGBO(79, 51, 27, 0.67);
      } else if (d.hp == 1) {
        c = Color.fromRGBO(79, 51, 27, 0.32);
      }
      final Paint paintD = Paint()
        ..color = c
        ..style = PaintingStyle.fill; // Fill the shape
      canvas.drawCircle(
        // Bowl
        d.pos, // Center
        dirtRadius, // Radius
        paintD,
      );
    }
  }

  @override
  bool shouldRepaint(BowlPainter oldDelegate) {
    return true;
  }
}

class BowlPainterFill extends CustomPainter {
  int fillLevel;
  BowlPainterFill(this.fillLevel);
  @override
  void paint(Canvas canvas, Size size) {
    double r = size.width;
    final Paint paintB = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill; // Fill the shape

    final Paint paintD = Paint()
      ..color = Colors.brown
      ..style = PaintingStyle.fill; // Fill the shape

    canvas.drawCircle(
      // Bowl
      Offset(size.width / 2, size.height / 2), // Center
      size.width / 2, // Radius
      paintB,
    );

    canvas.drawCircle(
      // Bowl
      Offset(size.width / 2, size.height / 2), // Center
      (((size.width / 2) - 20) / 5) * fillLevel, // Radius
      paintD,
    );
  }

  @override
  bool shouldRepaint(BowlPainterFill oldDelegate) {
    return true;
  }
}

class FoodPackagePainter extends CustomPainter {
  double openProgress;
  FoodPackagePainter(this.openProgress);
  @override
  void paint(Canvas canvas, Size size) {
    double r = size.width;
    final Paint paintB = Paint()
      ..color = Colors.redAccent
      ..style = PaintingStyle.fill; // Fill the shape

    final Paint paintD = Paint()
      ..color = Colors.brown
      ..style = PaintingStyle.fill; // Fill the shape

    canvas.drawRect(
      Rect.fromPoints(Offset(0 + (300 * openProgress), 0), Offset(300, 50)),
      paintB,
    );

    canvas.drawRect(Rect.fromPoints(Offset(0, 55), Offset(300, 205)), paintD);
  }

  @override
  bool shouldRepaint(FoodPackagePainter oldDelegate) {
    return true;
  }
}
