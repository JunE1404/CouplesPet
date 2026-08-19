import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';
import 'package:pet/services/pet.dart';
import '../../components/money.dart';
import '../../components/needs.dart';
import '../../classes/feedingMG.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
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
                icon: Icon(Icons.person),
                onPressed: () => state.switchZone(profile),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: Text(pet.name, style: TextStyle(fontSize: 20)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton.filled(
                iconSize: 32,
                icon: Icon(Icons.settings),
                onPressed: () => state.switchZone(settings),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  @override
  Widget build(BuildContext context) {
    final petState = context.watch<PetProvider>();
    final state = context.watch<AppState>();
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: Needs()),
            Expanded(flex: 1, child: Container()),
            Expanded(flex: 2, child: MoneyDisplay()),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 7, child: Container()),
              Expanded(flex: 7, child: Container()),
              Expanded(
                flex: 3,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: const CircleBorder(),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => {state.switchZone(shop)},
                    child: Icon(Icons.shopping_cart, size: 32),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class HomeNavbar extends StatefulWidget {
  const HomeNavbar({super.key});

  @override
  State<HomeNavbar> createState() => _HomeNavbarState();
}

class _HomeNavbarState extends State<HomeNavbar> {
  OverlayEntry? _foodMenuOverlay;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: IconButton.filled(
              icon: Icon(Icons.fastfood),
              iconSize: 32,
              onPressed: () => {state.switchZone(feedingMG)},
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: IconButton.filled(
              icon: Icon(Icons.water_drop),
              iconSize: 32,
              onPressed: () => {state.switchZone(watergMG)},
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: IconButton.filled(
              icon: Icon(Icons.favorite),
              iconSize: 32,
              onPressed: () => {state.switchZone(pettingMG)},
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFoodMenu() {
    final foodMGState = context.read<FeedingMGState>();
    final state = context.read<AppState>();
    final foods = foodMGState.foods;
    if (_foodMenuOverlay != null) {
      _foodMenuOverlay!.remove();
      _foodMenuOverlay = null;
    } else {
      _foodMenuOverlay = OverlayEntry(
        builder: (context) => Stack(
          children: [
            // Dismiss when tapping outside the panel
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  _foodMenuOverlay?.remove();
                  _foodMenuOverlay = null;
                },
                child: Container(color: Colors.transparent),
              ),
            ),
            // The food panel, positioned above the navbar
            Positioned(
              left: 8,
              right: 8,
              bottom: kMinInteractiveDimension + 48,
              child: Material(
                elevation: 0,
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[200],
                child: Container(
                  height: 200,
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Food Items',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: foods.length,
                          itemBuilder: (BuildContext context, int index) {
                            final food = foods[index];
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: AspectRatio(
                                aspectRatio: 1,

                                child: TextButton(
                                  style: ButtonStyle(
                                    backgroundColor:
                                        WidgetStateProperty.all<Color>(
                                          Colors.greenAccent,
                                        ),
                                    shape:
                                        WidgetStateProperty.all<
                                          RoundedRectangleBorder
                                        >(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              18.0,
                                            ),
                                          ),
                                        ),
                                  ),
                                  onPressed: () => {
                                    foodMGState.switchActiveFoodChoice(food),
                                    state.switchZone(feedingMG),
                                    _toggleFoodMenu(),
                                  },
                                  child: Center(child: Text(food.name)),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
      Overlay.of(context).insert(_foodMenuOverlay!);
    }
  }
}
