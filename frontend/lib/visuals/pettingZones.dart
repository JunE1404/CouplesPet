import 'package:flutter/material.dart';
import '../zones/pages/petting_minigame.dart';

class PettingZonesPainter extends CustomPainter {
  List<TouchZone> activeZones;
  PettingZonesPainter(this.activeZones);
  @override
  void paint(Canvas canvas, Size size) {
    double r = size.width;

    final Paint paintB = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill; // Fill the shape

    for (TouchZone z in activeZones) {
      canvas.drawRect(
        // Head
        Rect.fromPoints(z.c1, z.c2),
        paintB,
      );
    }
  }

  @override
  bool shouldRepaint(PettingZonesPainter oldDelegate) {
    return true;
  }
}
