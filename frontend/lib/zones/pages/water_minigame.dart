import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';
import '../../visuals/waterBowl.dart';
import 'dart:math';
import 'package:pet/misc/helpers.dart';
import '../../classes/feedingMG.dart';

class WaterMGHeader extends StatefulWidget {
  const WaterMGHeader({super.key});

  @override
  State<WaterMGHeader> createState() => _WaterMGHeaderState();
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

class _WaterMGHeaderState extends State<WaterMGHeader> {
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
            child: Center(child: Text("Water", style: TextStyle(fontSize: 20))),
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

class WaterMGContent extends StatefulWidget {
  const WaterMGContent({super.key});

  @override
  State<WaterMGContent> createState() => _WaterMGContentState();
}

class _WaterMGContentState extends State<WaterMGContent> {
  String stage = "empty";
  List<Dirt> dirt = getDirtPoints(350, 350, 10);
  int fillStage = 3;
  bool dragging = false;
  Offset spongePos = Offset(999999, 999999);

  void tapAction(Offset tap) {
    if (stage == "empty") {
      setState(() {
        fillStage = 0;
        stage = "clean";
      });
    }
    if (stage == "fill") {
      fillTap();
    }
  }

  void fillTap() {
    setState(() {
      if (fillStage < 5) {
        fillStage += 1;
      }
    });
  }

  void cleanDrag(Offset dragpos) {
    if (stage == "clean" && dragging) {
      List<Dirt> toRemove = [];
      Dirt closest = Dirt(9999, Offset(99999999, 9999999), 0, false);
      for (final o in dirt) {
        if (euclDist(o.pos, dragpos) < 50 && !o.contact) {
          o.toggleContact();
          toRemove.add(o);
        } else if (euclDist(o.pos, dragpos) > 80 && o.contact) {
          o.toggleContact();
        }
      }
      for (Dirt d in toRemove) {
        if (euclDist(d.pos, dragpos) < euclDist(closest.pos, dragpos)) {
          closest = d;
        }
      }
      setState(() {
        if (closest.hp > 1 && closest.contact) {
          closest.damage();
          dirt = [...dirt];
        } else if (closest.hp == 1 && closest.contact) {
          dirt.remove(closest);
        }
      });
      if (dirt.isEmpty) {
        stage = "fill";
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: GestureDetector(
              onTapDown: (TapDownDetails details) {
                if (stage == "empty" || stage == "fill") {
                  final Offset tap = details.localPosition;
                  tapAction(tap);
                }
              },

              onVerticalDragStart: (DragStartDetails details) {
                if (stage == "clean") {
                  setState(() {
                    dragging = true;
                  });
                }
              },
              onVerticalDragUpdate: (DragUpdateDetails details) {
                if (stage == "clean") {
                  setState(() {
                    spongePos = details.localPosition;
                    cleanDrag(details.localPosition);
                  });
                }
              },
              onVerticalDragEnd: (DragEndDetails details) {
                if (stage == "clean") {
                  setState(() {
                    dragging = false;
                  });
                }
              },
              child: CustomPaint(
                size: const Size(350, 350),
                painter: WaterBowlPainter(
                  dirt,
                  30,
                  stage,
                  fillStage,
                  spongePos,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class WaterMGNavbar extends StatefulWidget {
  const WaterMGNavbar({super.key});

  @override
  State<WaterMGNavbar> createState() => _WaterMGNavbarState();
}

class _WaterMGNavbarState extends State<WaterMGNavbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(children: []),
    );
  }
}
