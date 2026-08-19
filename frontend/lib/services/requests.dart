import 'dart:io';
import 'pet.dart';

class RequestService {
  final HttpClient client;
  final String url;
  final int port;
  RequestService(this.client, this.url, this.port);

  // --- Getters (fetch from backend) ---

  Future<int> getPetTypeId() async {
    // TODO: implement backend request
    return 0;
  }

  Future<int> getCash() async {
    // TODO: implement backend request
    return 0;
  }

  Future<double> getHunger() async {
    // TODO: implement backend request
    return 0.0;
  }

  Future<double> getThirst() async {
    // TODO: implement backend request
    return 0.0;
  }

  Future<double> getEntertainment() async {
    // TODO: implement backend request
    return 0.0;
  }

  Future<String> getUuid() async {
    // TODO: implement backend request
    return '';
  }

  Future<String> getName(String value) async {
    // TODO: implement backend request
    return '';
  }
  // --- Setters (push to backend, return the server-confirmed value) ---

  Future<int> setPetTypeId(int value) async {
    // TODO: implement backend request
    return value;
  }

  Future<int> setCash(int value) async {
    // TODO: implement backend request
    return value;
  }

  Future<double> setHunger(double value) async {
    // TODO: implement backend request
    return value;
  }

  Future<double> setThirst(double value) async {
    // TODO: implement backend request
    return value;
  }

  Future<double> setEntertainment(double value) async {
    // TODO: implement backend request
    return value;
  }

  Future<String> setUuid(String value) async {
    // TODO: implement backend request
    return value;
  }

  Future<String> setName(String value) async {
    // TODO: implement backend request
    return value;
  }
}
