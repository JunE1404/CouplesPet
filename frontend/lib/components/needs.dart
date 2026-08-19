import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pet/services/pet.dart';

class Needs extends StatefulWidget {
  const Needs({super.key});

  @override
  State<Needs> createState() => _NeedsState();
}

class _NeedsState extends State<Needs> {
  @override
  Widget build(BuildContext context) {
    final pet = context.watch<PetProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: ColoredBox(
        color: Colors.grey,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.lightGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: Text(pet.hunger.toString())),
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.lightBlue,
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: Text(pet.thirst.toString())),
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: Text(pet.entertainment.toString())),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
