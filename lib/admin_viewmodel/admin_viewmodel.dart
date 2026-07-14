import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminViewModel extends ChangeNotifier {
  final nameController =
  TextEditingController();

  final restaurantController =
  TextEditingController();

  final locationController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;

  String? validateName(String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Enter owner name";
    }

    if (value.trim().length < 3) {

      return "Minimum 3 characters";
    }

    return null;
  }

  String? validateRestaurant(
      String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Enter restaurant name";
    }

    return null;
  }

  String? validateLocation(
      String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Select location";
    }

    return null;
  }

  String? validateEmail(
      String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Enter email";
    }

    if (!value.contains("@") ||
        !value.contains(".")) {

      return "Enter valid email";
    }

    return null;
  }

  /// PASSWORD VALIDATION
  String? validatePassword(
      String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Enter password";
    }

    /// MINIMUM LENGTH
    if (value.length < 8) {

      return "Minimum 8 characters";
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {

      return "Add at least 1 uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {

      return "Add at least 1 lowercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {

      return "Add at least 1 number";
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]')
        .hasMatch(value)) {

      return "Add at least 1 special character";
    }

    return null;
  }
  Future<bool> signUp(
      BuildContext context) async {

    isLoading = true;

    notifyListeners();

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "adminOwner",
      nameController.text.trim(),
    );

    await prefs.setString(
      "adminRestaurant",
      restaurantController.text.trim(),
    );

    await prefs.setString(
      "adminLocation",
      locationController.text.trim(),
    );

    await prefs.setString(
      "adminEmail",
      emailController.text.trim(),
    );

    await prefs.setString(
      "adminPassword",
      passwordController.text.trim(),
    );

    await prefs.setBool(
      "isAdminLoggedIn",
      true,
    );

    isLoading = false;

    notifyListeners();

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          "Admin Account Created Successfully",
        ),
      ),
    );

    return true;
  }

  Future<void> login(
      BuildContext context) async {

    isLoading = true;

    notifyListeners();

    final prefs =
    await SharedPreferences.getInstance();

    String? savedEmail =
    prefs.getString("adminEmail");

    String? savedPassword =
    prefs.getString("adminPassword");

    if (emailController.text.trim() ==
        savedEmail &&
        passwordController.text.trim() ==
            savedPassword) {

      await prefs.setBool(
        "isAdminLoggedIn",
        true,
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Admin Login Successful",
          ),
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        "/adminHome",
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Invalid Email or Password",
          ),
        ),
      );
    }

    isLoading = false;

    notifyListeners();
  }

  /// LOGOUT
  Future<void> logout(
      BuildContext context) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setBool(
      "isAdminLoggedIn",
      false,
    );

    Navigator.pushReplacementNamed(
      context,
      "/adminLogin",
    );
  }

  @override
  void dispose() {

    nameController.dispose();

    restaurantController.dispose();

    locationController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }
}
