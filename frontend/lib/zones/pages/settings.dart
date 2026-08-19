import 'package:flutter/material.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';

class SettingsHeader extends StatefulWidget {
  const SettingsHeader({super.key});

  @override
  State<SettingsHeader> createState() => _SettingsHeaderState();
}

class _SettingsHeaderState extends State<SettingsHeader> {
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
              child: Text("Settings", style: TextStyle(fontSize: 20)),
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

class SettingsContent extends StatefulWidget {
  const SettingsContent({super.key});

  @override
  State<SettingsContent> createState() => _SettingsContentState();
}

class _SettingsContentState extends State<SettingsContent> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [Text("Settings")]);
  }
}

class SettingsNavbar extends StatefulWidget {
  const SettingsNavbar({super.key});

  @override
  State<SettingsNavbar> createState() => _SettingsNavbarState();
}

class _SettingsNavbarState extends State<SettingsNavbar> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [Text("Settings nav")]);
  }
}
