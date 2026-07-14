import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminLoginViewModel extends ChangeNotifier {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;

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

  String? validatePassword(
      String? value) {

    if (value == null ||
        value.trim().isEmpty) {

      return "Enter password";
    }

    if (value.length < 8) {

      return "Minimum 8 characters";
    }

    if (!RegExp(r'[A-Z]')
        .hasMatch(value)) {

      return "Add uppercase letter";
    }

    if (!RegExp(r'[a-z]')
        .hasMatch(value)) {

      return "Add lowercase letter";
    }

    if (!RegExp(r'[0-9]')
        .hasMatch(value)) {

      return "Add number";
    }

    if (!RegExp(
        r'[!@#$%^&*(),.?":{}|<>]')
        .hasMatch(value)) {

      return "Add special character";
    }

    return null;
  }

  Future<void> login(
      BuildContext context) async {

    isLoading = true;

    notifyListeners();

    final prefs =
    await SharedPreferences.getInstance();

    final savedEmail =
    prefs.getString("adminEmail");

    final savedPassword =
    prefs.getString("adminPassword");

    final enteredEmail =
    emailController.text.trim();

    final enteredPassword =
    passwordController.text.trim();

    await Future.delayed(
      const Duration(seconds: 1),
    );

    if (enteredEmail == savedEmail &&
        enteredPassword ==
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

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }
}