import 'package:pet/classes/feedingMG.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pet.dart';

class StorageService {
  final SharedPreferences prefs;

  final Account account;
  final Pair pair;
  final PetStorage pet;
  final FoodStorage foods;

  StorageService(this.prefs)
    : account = Account(prefs),
      pair = Pair(prefs),
      pet = PetStorage(prefs),
      foods = FoodStorage(prefs);

  void saveData() {
    // ...
  }
}

class Account {
  final SharedPreferences prefs;
  Account(this.prefs);
}

class Pair {
  final SharedPreferences prefs;
  Pair(this.prefs);
}

class PetStorage {
  final SharedPreferences prefs;
  PetStorage(this.prefs);

  Pet getPetDataLocal() {
    String petUuid = prefs.getString("petUUID") ?? "";
    String petName = prefs.getString("petName") ?? "Gnocci";
    int typeId = prefs.getInt("petTypeId") ?? -1;
    int cash = prefs.getInt("petTypeId") ?? -1;
    double hunger = prefs.getDouble("petHungerVal") ?? -1;
    double thirst = prefs.getDouble("petThirstVal") ?? -1;
    double entertainment = prefs.getDouble("petEntVal") ?? -1;
    Pet p = Pet(petUuid, petName, typeId, cash, hunger, thirst, entertainment);

    return p;
  }
}

class FoodStorage {
  final SharedPreferences prefs;
  FoodStorage(this.prefs) {
    setFoodList([
      Food(0, "dry", 20, "DryMunchies"),
      Food(0, "dry", 30, "DryMunchies2"),
      Food(0, "wet", 40, "WetMunchies"),
    ]);
  }

  List<Food> getAllFoods() {
    List<String> prev = prefs.getStringList("foodsAvailable") ?? [];
    return prev.map((e) {
      List<String> els = e.split("<::>");
      int id = int.parse(els[0]);
      String type = els[1];
      String name = els[2];
      int sat = int.parse(els[3]);
      return Food(id, type, sat, name);
    }).toList();
  }

  void insertNewAvailableFood(Food f) {
    List<String> prev = prefs.getStringList("foodsAvailable") ?? [];
    prev.add(
      "${f.id.toString()}<::>${f.type}<::>${f.name}<::>${f.saturation.toString()}",
    );
    prefs.setStringList("foodsAvailable", prev);
  }

  void setFoodList(List<Food> foods) {
    prefs.setStringList("foodsAvailable", []);
    for (Food f in foods) {
      insertNewAvailableFood(f);
    }
  }
}
