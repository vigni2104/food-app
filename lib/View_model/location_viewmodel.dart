import 'package:flutter/material.dart';

import '../service/shared_preference_service.dart';

class LocationViewModel extends ChangeNotifier {
  final List<String> _allCities = [
    "Mumbai", "Delhi", "Bangalore", "Chennai", "Hyderabad",
    "Kolkata", "Pune", "Ahmedabad", "Jaipur", "Lucknow",
    "Surat", "Indore", "Bhopal", "Nagpur", "Coimbatore",
    "Kochi", "Visakhapatnam", "Patna", "Chandigarh", "Madurai",
  ];

  List<String> _filtered = [];
  String? _selectedCity;

  LocationViewModel() {
    _filtered = _allCities;
    loadCity();
  }

  List<String> get cities => _filtered;
  String? get selectedCity => _selectedCity;

  Future<void> loadCity() async {
    _selectedCity = await SharedPrefService.getCity();
    notifyListeners();
  }

  Future<bool> selectCity(String city) async {
    _selectedCity = city;
    await SharedPrefService.saveCity(city);
    await SharedPrefService.setFirstTime(false);
    notifyListeners();
    return true;
  }

  void searchCity(String query) {
    _filtered = query.isEmpty
        ? _allCities
        : _allCities
        .where((c) => c.toLowerCase().contains(query.toLowerCase()))
        .toList();

    notifyListeners();
  }

  void resetSearch() {
    _filtered = _allCities;
    notifyListeners();
  }
}
