import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {

  static Future<void> saveUser(
      String name,
      String email,
      String password,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "name",
      name,
    );

    await prefs.setString(
      "email",
      email,
    );

    await prefs.setString(
      "password",
      password,
    );
  }

  /// GET NAME
  static Future<String?> getName() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("name");
  }

  /// GET EMAIL
  static Future<String?> getEmail() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("email");
  }

  /// GET PASSWORD
  static Future<String?> getPassword() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("password");
  }

  /// SAVE ADDRESS
  static Future<void> saveAddress(
      String address,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "address",
      address,
    );
  }

  /// GET ADDRESS
  static Future<String?> getAddress() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("address");
  }

  /// SAVE PHONE
  static Future<void> savePhone(
      String phone,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "phone",
      phone,
    );
  }

  /// GET PHONE
  static Future<String?> getPhone() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("phone");
  }

  /// LOGIN
  static Future<void> saveLogin(
      bool value,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setBool(
      "isLoggedIn",
      value,
    );
  }

  static Future<bool> isLoggedIn() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getBool(
        "isLoggedIn") ?? false;
  }

  /// APP SETTINGS
  static Future<void> setFirstTime(
      bool value,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setBool(
      "firstTime",
      value,
    );
  }

  static Future<bool> isFirstTime() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getBool(
        "firstTime") ?? true;
  }

  static Future<void> saveCity(
      String city,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "city",
      city,
    );
  }

  static Future<String?> getCity() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("city");
  }

  static Future<void> logoutUser() async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setBool(
      "isLoggedIn",
      false,
    );
  }
}
