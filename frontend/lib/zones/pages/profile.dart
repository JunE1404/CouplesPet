import 'package:flutter/material.dart';
import 'package:pet/services/pet.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../zones.dart';

class ProfileHeader extends StatefulWidget {
  const ProfileHeader({super.key});

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader> {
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
              child: Text("Profile", style: TextStyle(fontSize: 20)),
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

class ProfileContent extends StatefulWidget {
  const ProfileContent({super.key});

  @override
  State<ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<ProfileContent> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [Text("Profile")]);
  }
}

class ProfileNavbar extends StatefulWidget {
  const ProfileNavbar({super.key});

  @override
  State<ProfileNavbar> createState() => _ProfileNavbarState();
}

class _ProfileNavbarState extends State<ProfileNavbar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(children: []),
    );
  }
}
