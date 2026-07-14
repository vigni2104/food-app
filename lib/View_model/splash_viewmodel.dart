import 'dart:async';
import 'package:flutter/material.dart';
import 'package:food_app/View/onboarding_screen.dart';

class SplashViewModel extends ChangeNotifier {
  void startSplash(BuildContext context) {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
        ),
      );
    });
  }
  void startAdminSplash(BuildContext context) {
    Future.delayed(
      const Duration(seconds: 3),
          () {
        Navigator.pushReplacementNamed(
          context,
          "/adminLogin",
        );
      },
    );
  }
}

