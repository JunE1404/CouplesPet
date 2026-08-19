import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import 'package:pet/classes/feedingMG.dart';
import '../../main.dart';
import '../zones.dart';
import '../../visuals/feedingBowl.dart';
import 'dart:math';
import 'package:pet/misc/helpers.dart';

class FeedingMGHeader extends StatefulWidget {
  const FeedingMGHeader({super.key});

  @override
  State<FeedingMGHeader> createState() => _FeedingMGHeaderState();
}

List<Dirt> getDirtPoints(int cvsX, int cvsY, int n) {
  double radius = cvsX / 2;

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

class _FeedingMGHeaderState extends State<FeedingMGHeader> {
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
              child: Text("Feeding", style: TextStyle(fontSize: 20)),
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

class FeedingMGContent extends StatefulWidget {
  const FeedingMGContent({super.key});

  @override
  State<FeedingMGContent> createState() => _FeedingMGContentState();
}

class _FeedingMGContentState extends State<FeedingMGContent> {
  String stage = "clean";
  List<Dirt> dirt = getDirtPoints(200, 200, 5);
  int fillStage = 0;
  bool dragging = false;
  PackageOpenhandler package = PackageOpenhandler(
    0,
    Offset(300, 200),
    false,
    false,
  );

  void dirtTap(Offset tap) {
    List<Dirt> toRemove = [];
    Dirt closest = Dirt(9999, Offset(99999999, 9999999), 0, false);
    for (final o in dirt) {
      if (euclDist(o.pos, tap) < 20) {
        toRemove.add(o);
      }
    }
    for (Dirt d in toRemove) {
      if (euclDist(d.pos, tap) < euclDist(closest.pos, tap)) {
        closest = d;
      }
    }
    setState(() {
      if (closest.hp > 1) {
        closest.damage();
        dirt = [...dirt];
      } else {
        dirt.remove(closest);
      }
    });
    if (dirt.isEmpty) {
      stage = "open";
    }
  }

  void fillTap() {
    setState(() {
      if (fillStage < 5) {
        fillStage += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        (stage == "clean")
            ? Expanded(
                child: Center(
                  child: GestureDetector(
                    onTapDown: (TapDownDetails details) {
                      final double localX = details.localPosition.dx;
                      final double localY = details.localPosition.dy;
                      final Offset tap = Offset(localX, localY);
                      dirtTap(tap);
                    },
                    child: CustomPaint(
                      size: const Size(200, 200),
                      painter: BowlPainter(dirt, 30),
                    ),
                  ),
                ),
              )
            : (stage == "open")
            ? Expanded(
                child: Center(
                  child: GestureDetector(
                    onHorizontalDragStart: (DragStartDetails details) {
                      setState(() {
                        package.begin(details.localPosition);
                      });
                    },
                    onHorizontalDragUpdate: (DragUpdateDetails details) {
                      setState(() {
                        package.progressOpen(details.localPosition);
                      });
                    },
                    onHorizontalDragEnd: (DragEndDetails details) {
                      setState(() {
                        if (package.isOpen) {
                          stage = "fill";
                        }
                      });
                    },
                    child: CustomPaint(
                      size: const Size(300, 205),
                      painter: FoodPackagePainter(package.progress),
                    ),
                  ),
                ),
              )
            : Expanded(
                child: Center(
                  child: GestureDetector(
                    onVerticalDragStart: (DragStartDetails details) {
                      if (details.localPosition.dy > 205) {
                        dragging = true;
                      }
                    },
                    onVerticalDragEnd: (DragEndDetails details) {
                      if (details.localPosition.dy < 205 && dragging) {
                        dragging = false;
                        fillTap();
                      }
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomPaint(
                          size: const Size(200, 200),
                          painter: BowlPainterFill(fillStage),
                        ),
                        CustomPaint(
                          size: const Size(300, 205),
                          painter: FoodPackagePainter(1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ],
    );
  }
}

class FeedingMGNavbar extends StatefulWidget {
  const FeedingMGNavbar({super.key});

  @override
  State<FeedingMGNavbar> createState() => _FeedingMGNavbarState();
}

class _FeedingMGNavbarState extends State<FeedingMGNavbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(children: []),
    );
  }
}

class PackageOpenhandler {
  double progress;
  Offset pSize;
  bool startOpen;
  bool isOpen;

  PackageOpenhandler(this.progress, this.pSize, this.startOpen, this.isOpen);

  void begin(Offset start) {
    if (start.dx / pSize.dx < 0.20) {
      startOpen = true;
      progress = 0.20;
    }
    print(progress);
  }

  void progressOpen(Offset pos) {
    if (startOpen) {
      if (pos.dx / pSize.dx > progress && pos.dx / pSize.dx < 0.8) {
        progress = pos.dx / pSize.dx;
      } else if (pos.dx / pSize.dx > progress && pos.dx / pSize.dx > 0.8) {
        progress = 1;
        isOpen = true;
      }
      print(progress);
    }
  }
}
