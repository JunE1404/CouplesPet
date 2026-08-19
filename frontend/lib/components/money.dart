import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pet/services/pet.dart';

class MoneyDisplay extends StatefulWidget {
  const MoneyDisplay({super.key});

  @override
  State<MoneyDisplay> createState() => _MoneyDisplayState();
}

class _MoneyDisplayState extends State<MoneyDisplay> {
  @override
  Widget build(BuildContext context) {
    final pet = context.watch<PetProvider>();
    const iconSize = 18.0;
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
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: const CircleBorder(),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () => {},
                  child: Icon(Icons.add, size: iconSize),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  pet.cash.toString(),
                  style: TextStyle(fontSize: 14),
                  textAlign: TextAlign.end,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
