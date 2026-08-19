import 'package:flutter/material.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';

class ShopHeader extends StatefulWidget {
  const ShopHeader({super.key});

  @override
  State<ShopHeader> createState() => _ShopHeaderState();
}

class _ShopHeaderState extends State<ShopHeader> {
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
            child: Center(child: Text("Shop", style: TextStyle(fontSize: 20))),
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

class ShopContent extends StatefulWidget {
  const ShopContent({super.key});

  @override
  State<ShopContent> createState() => _ShopContentState();
}

class _ShopContentState extends State<ShopContent> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [Text("Shop")]);
  }
}

class ShopNavbar extends StatefulWidget {
  const ShopNavbar({super.key});

  @override
  State<ShopNavbar> createState() => _ShopNavbarState();
}

class _ShopNavbarState extends State<ShopNavbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: IconButton.filled(
              icon: Icon(Icons.fastfood),
              iconSize: 32,
              onPressed: () => {},
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: IconButton.filled(
              icon: Icon(Symbols.apparel),
              iconSize: 32,
              onPressed: () => {},
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: IconButton.filled(
              icon: Icon(Icons.sports_baseball),
              iconSize: 32,
              onPressed: () => {},
            ),
          ),
        ],
      ),
    );
  }
}
