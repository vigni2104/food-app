import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminLocationViewModel extends ChangeNotifier {

  String? selectedCity;

  final List<String> allCities = [

    "Chennai",
    "Bangalore",
    "Mumbai",
    "Delhi",
    "Hyderabad",
    "Kolkata",
    "Pune",
    "Coimbatore",
    "Madurai",
    "Salem",
  ];

  List<String> cities = [];

  AdminLocationViewModel() {
    cities = allCities;
    loadSavedCity();
  }

  Future<void> loadSavedCity() async {

    final prefs =
    await SharedPreferences.getInstance();

    selectedCity =
        prefs.getString("adminCity");

    notifyListeners();
  }

  Future<void> selectCity(String city) async {

    selectedCity = city;

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "adminCity",
      city,
    );

    notifyListeners();
  }

  void searchCity(String value) {

    cities = allCities
        .where(
          (city) => city
          .toLowerCase()
          .contains(
        value.toLowerCase(),
      ),
    )
        .toList();

    notifyListeners();
  }

  void resetSearch() {

    cities = allCities;

    notifyListeners();
  }
}