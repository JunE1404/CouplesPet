import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';
import '../../visuals/pettingZones.dart';
import 'dart:math';
import 'package:pet/misc/helpers.dart';
import '../../classes/feedingMG.dart';

class PettingMGHeader extends StatefulWidget {
  const PettingMGHeader({super.key});

  @override
  State<PettingMGHeader> createState() => _PettingMGHeaderState();
}

List<Dirt> getDirtPoints(int cvsX, int cvsY, int n) {
  double radius = (cvsX - 100) / 2;

  List<Dirt> rt = [];

  for (int index in Iterable.generate(n)) {
    var rndm = Random();

    double r = (radius - 50) * sqrt(rndm.nextDouble());
    double theta = rndm.nextDouble() * 2 * pi;
    double x = ((cvsX / 2) + r * cos(theta));
    double y = ((cvsY / 2) + r * sin(theta));
    rt.add(Dirt(index, Offset(x, y), 3, false));
  }

  return rt;
}

class TouchZone {
  Offset c1;
  Offset c2;

  TouchZone(this.c1, this.c2);

  bool isInZone(Offset point) {
    if (point.dx > c1.dx && point.dx < c2.dx) {
      if (point.dy > c1.dy && point.dy < c2.dy) {
        return true;
      }
    }
    return false;
  }
}

class _PettingMGHeaderState extends State<PettingMGHeader> {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final pet = context.watch<PetProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: IconButton.filled(
                iconSize: 32,
                icon: Icon(Icons.arrow_back),
                onPressed: () => state.switchZone(home),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: Text("Petting", style: TextStyle(fontSize: 20)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(alignment: Alignment.centerRight, child: Container()),
          ),
        ],
      ),
    );
  }
}

class PettingMGContent extends StatefulWidget {
  const PettingMGContent({super.key});

  @override
  State<PettingMGContent> createState() => _PettingMGContentState();
}

class _PettingMGContentState extends State<PettingMGContent> {
  int warmup = 0;
  double dw = 350;
  double dh = 450;
  bool isBeingPet = false; // ← moved here
  List<TouchZone> activeZones = [];
  String catPos = "upright";

  @override
  Widget build(BuildContext context) {
    final pet = context.watch<PetProvider>();
    double comfort = pet.entertainment;

    bool isBeingPet = false;

    void petCat(Offset touch, List<TouchZone> zones, String catPos) {
      bool touchInZone = false;
      for (TouchZone z in zones) {
        if (z.isInZone(touch)) {
          touchInZone = true;
        }
      }
      if (!isBeingPet && touchInZone) {
        setState(() {
          isBeingPet = true;
        });
      }
      if (isBeingPet && touchInZone) {
        setState(() {
          warmup += 1;
        });

        if (catPos == "upright") {
          pet.setEntertainment(comfort + 1);
        } else {
          pet.setEntertainment(comfort + 5);
        }
      }
    }

    return Padding(
      padding: EdgeInsetsGeometry.all(16),
      child: Column(
        children: [
          Center(child: Text(comfort.toString() + " " + warmup.toString())),
          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double dw = constraints.maxWidth * 0.8;
                  double dh = constraints.maxHeight * 0.7;
                  TouchZone headUR = TouchZone(
                    Offset(0, 0),
                    Offset(dw / 3, dh / 4),
                  );
                  TouchZone chinUR = TouchZone(
                    Offset(0, dh / 4 + 10),
                    Offset(dw / 3, dh / 2 + 10),
                  );
                  TouchZone backUR = TouchZone(
                    Offset(dw / 3 + 10, 0),
                    Offset(dw, dh),
                  );
                  TouchZone chinB = TouchZone(
                    Offset(0, (dh / 3) * 2 + 10),
                    Offset(dw, dh),
                  );
                  TouchZone backB = TouchZone(
                    Offset(0, 0),
                    Offset(dw, (dh / 3) * 2),
                  );
                  List<TouchZone> zonesUpright = [headUR, chinUR, backUR];
                  List<TouchZone> zonesBack = [chinB, backB];

                  catPos = warmup > 500 ? "back" : "upright";
                  activeZones = warmup > 500 ? zonesBack : zonesUpright;

                  return GestureDetector(
                    onTapDown: (TapDownDetails details) {},

                    onVerticalDragStart: (DragStartDetails details) {
                      petCat(details.localPosition, activeZones, catPos);
                    },
                    onVerticalDragUpdate: (DragUpdateDetails details) {
                      petCat(details.localPosition, activeZones, catPos);
                    },
                    onVerticalDragEnd: (DragEndDetails details) {
                      setState(() {
                        isBeingPet = false;
                      });
                    },
                    child: CustomPaint(
                      size: Size(dw, dh),
                      painter: PettingZonesPainter(activeZones),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PettingMGNavbar extends StatefulWidget {
  const PettingMGNavbar({super.key});

  @override
  State<PettingMGNavbar> createState() => _PettingMGNavbarState();
}

class _PettingMGNavbarState extends State<PettingMGNavbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(children: []),
    );
  }
}
