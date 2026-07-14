import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {

  final formKey = GlobalKey<FormState>();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;
  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  bool isLoading = false;

  /// EMAIL VALIDATION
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

    if (value.length < 6) {
      return "Password must be 6 characters";
    }

    return null;
  }

  /// LOGIN
  Future<void> login(
      BuildContext context) async {

    try {

      isLoading = true;
      notifyListeners();

      UserCredential userCredential =
      await _auth.signInWithEmailAndPassword(

        email:
        emailController.text.trim(),

        password:
        passwordController.text.trim(),
      );

      /// CHECK USER DATA EXISTS
      DocumentSnapshot userDoc =
      await _firestore
          .collection("users")
          .doc(userCredential.user!.uid)
          .get();
      if (!userDoc.exists) {

        await _auth.signOut();

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              "User data not found. Create account first.",
            ),
          ),
        );

        isLoading = false;
        notifyListeners();
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Login Successful",
          ),
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        "/home",
      );

    } on FirebaseAuthException catch (e) {

      String message = "";

      switch (e.code) {

        case "invalid-credential":
          message =
          "Invalid email or password";
          break;

        case "invalid-email":
          message =
          "Invalid email";
          break;

        case "too-many-requests":
          message =
          "Too many attempts. Try again later.";
          break;

        default:
          message =
              e.message ??
                  "Login failed";
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

    } finally {

      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}
