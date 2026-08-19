import 'package:pet/services/storage.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class Food {
  final int _id;
  final String _type;
  final int _satValue;
  final String _name;
  Food(this._id, this._type, this._satValue, this._name);

  int get id => _id;
  String get type => _type;
  int get saturation => _satValue;
  String get name => _name;
}

class FeedingMGState extends ChangeNotifier {
  StorageService _prefs;
  late List<Food> _foods;
  late Food _foodAc;

  FeedingMGState(this._prefs) {
    _foods = _prefs.foods.getAllFoods();
    _foodAc = _foods[0];
  }

  void switchActiveFoodChoice(Food food) {
    _foodAc = food;
    notifyListeners(); // triggers rebuilds in watching widgets
  }

  Food get active => _foodAc;
  List<Food> get foods => _foods;
}

class Dirt {
  final int _id;
  final Offset _pos;
  int _hp;
  bool _contact;
  Dirt(this._id, this._pos, this._hp, this._contact);

  int get id => _id;
  Offset get pos => _pos;
  int get hp => _hp;
  bool get contact => _contact;

  void toggleContact() {
    _contact = !contact;
  }

  void damage() {
    _hp = _hp - 1;
  }
}
