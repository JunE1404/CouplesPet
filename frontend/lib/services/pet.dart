import 'package:pet/classes/feedingMG.dart';

import 'requests.dart';
import 'storage.dart';
import 'package:flutter/foundation.dart';

class Pet {
  int _typeId;
  int _cash;
  String _name;
  String _uuid;
  double _hunger;
  double _thirst;
  double _entertainment;

  Pet(
    this._uuid,
    this._name,
    this._typeId,
    this._cash,
    this._hunger,
    this._thirst,
    this._entertainment,
  );

  Future<void> setTypeId(int value, RequestService service) async {
    _typeId = value;
    final result = await service.setPetTypeId(value);
    _typeId = result;
  }

  Future<void> setCash(int value, RequestService service) async {
    _cash = value;
    final result = await service.setCash(value);
    _cash = result;
  }

  Future<void> setHunger(double value, RequestService service) async {
    _hunger = value;
    final result = await service.setHunger(value);
    _hunger = result;
  }

  Future<double> getHunger(RequestService service) async {
    final result = await service.getHunger();
    _hunger = result;
    return result;
  }

  Future<void> setThirst(double value, RequestService service) async {
    _thirst = value;
    final result = await service.setThirst(value);
    _thirst = result;
  }

  Future<void> setEntertainment(double value, RequestService service) async {
    _entertainment = value;
    final result = await service.setEntertainment(value);
    _entertainment = result;
  }

  Future<void> setUuid(String value, RequestService service) async {
    _uuid = value;
    final result = await service.setUuid(value);
    _uuid = result;
  }

  Future<void> setName(String value, RequestService service) async {
    _name = value;
    final result = await service.setName(value);
    _name = result;
  }

  // --- Getters ---

  String get uuid => _uuid;
  String get name => _name;
  int get typeId => _typeId;
  int get cash => _cash;
  double get hunger => _hunger;
  double get thirst => _thirst;
  double get entertainment => _entertainment;
}

class PetProvider extends ChangeNotifier {
  late Pet _pet;
  final StorageService _storageService;
  final RequestService _requestService;
  PetProvider(this._storageService, this._requestService) {
    _pet = _storageService.pet.getPetDataLocal();
  }

  // Delegate getters
  Pet get pet => _pet;
  int get cash => _pet.cash;
  double get hunger => _pet.hunger;
  double get thirst => _pet.thirst;
  double get entertainment => _pet.entertainment;
  int get typeId => _pet.typeId;
  String get uuid => _pet.uuid;
  String get name => _pet.name;

  // Async setters — call the request service, then notify listeners
  Future<void> setCash(int value) async {
    await _pet.setCash(value, _requestService);
    notifyListeners();
  }

  Future<void> setHunger(double value) async {
    await _pet.setHunger(value, _requestService);
    notifyListeners();
  }

  Future<void> setThirst(double value) async {
    await _pet.setThirst(value, _requestService);
    notifyListeners();
  }

  Future<void> setEntertainment(double value) async {
    await _pet.setEntertainment(value, _requestService);
    notifyListeners();
  }

  Future<void> setTypeId(int value) async {
    await _pet.setTypeId(value, _requestService);
    notifyListeners();
  }

  Future<void> setUuid(String value) async {
    await _pet.setUuid(value, _requestService);
    notifyListeners();
  }

  Future<void> setName(String value) async {
    await _pet.setName(value, _requestService);
    notifyListeners();
  }

  Future<void> feed(Food food) async {
    double fCurrent = await _pet.getHunger(_requestService);
    double fNew = fCurrent + food.saturation.toDouble();
    await setHunger(fNew);
  }
}
