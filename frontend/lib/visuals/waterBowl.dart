import 'package:flutter/material.dart';
import '../classes/feedingMG.dart';

class WaterBowlPainter extends CustomPainter {
  List<Dirt> dirtPositions;
  double dirtRadius;
  String stage;
  int fillLevel;
  Offset spongePos;
  WaterBowlPainter(
    this.dirtPositions,
    this.dirtRadius,
    this.stage,
    this.fillLevel,
    this.spongePos,
  );
  @override
  void paint(Canvas canvas, Size size) {
    double r = size.width;

    final Paint paintB = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill; // Fill the shape

    final Paint paintW = Paint()
      ..color = Color.fromRGBO(103, 228, 252, 0.7)
      ..style = PaintingStyle.fill; // Fill the shape

    final Paint paintS = Paint()
      ..color = Color.fromRGBO(244, 252, 103, 1)
      ..style = PaintingStyle.fill; // Fill the shape

    canvas.drawCircle(
      // Bowl
      Offset(size.width / 2, size.height / 2), // Center
      (size.width - 100) / 2, // Radius
      paintB,
    );

    if (stage == "empty" || stage == "clean") {
      for (Dirt d in dirtPositions) {
        Color c = Color.fromRGBO(113, 204, 56, 1);
        if (d.hp == 3) {
          c = Color.fromRGBO(113, 204, 56, 1);
        } else if (d.hp == 2) {
          c = Color.fromRGBO(113, 204, 56, 0.67);
        } else if (d.hp == 1) {
          c = Color.fromRGBO(113, 204, 56, 0.32);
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
    if (stage == "empty" && fillLevel > 0) {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2), // Center
        ((size.width - 100) / 2) - 20,
        paintW,
      );
    }

    if (stage == "clean") {
      canvas.drawCircle(
        spongePos, // Center
        40,
        paintS,
      );
    }

    if (stage == "fill") {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2), // Center
        ((((size.width - 100) / 2) - 20) / 5) * fillLevel,
        paintW,
      );
    }
  }

  @override
  bool shouldRepaint(WaterBowlPainter oldDelegate) {
    return true;
  }
}
