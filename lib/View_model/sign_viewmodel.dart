import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupViewModel extends ChangeNotifier {

  /// FORM KEY
  final GlobalKey<FormState> formKey =
  GlobalKey<FormState>();

  /// CONTROLLERS
  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  /// FIREBASE
  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  bool isLoading = false;

  /// NAME VALIDATION
  String? validateName(String? value) {

    if (value == null ||
        value.trim().isEmpty) {
      return "Enter Name";
    }

    if (value.trim().length < 3) {
      return "Name must be at least 3 letters";
    }

    return null;
  }

  /// EMAIL VALIDATION
  String? validateEmail(String? value) {

    if (value == null ||
        value.trim().isEmpty) {
      return "Enter Email";
    }

    if (!RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(value.trim())) {
      return "Enter Valid Email";
    }

    return null;
  }

  /// PASSWORD VALIDATION
  String? validatePassword(String? value) {

    if (value == null ||
        value.trim().isEmpty) {
      return "Enter Password";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  /// SIGNUP
  Future<bool> signUp(
      BuildContext context) async {

    try {

      isLoading = true;
      notifyListeners();

      /// CREATE USER
      UserCredential userCredential =
      await _auth
          .createUserWithEmailAndPassword(
        email:
        emailController.text.trim(),
        password:
        passwordController.text.trim(),
      );

      /// UPDATE DISPLAY NAME
      await userCredential.user!
          .updateDisplayName(
        nameController.text.trim(),
      );

      /// SAVE USER DATA IN FIRESTORE
      await _firestore
          .collection("users")
          .doc(userCredential.user!.uid)
          .set({

        "uid":
        userCredential.user!.uid,

        "name":
        nameController.text.trim(),

        "email":
        emailController.text.trim(),

        "createdAt":
        FieldValue.serverTimestamp(),
      });

      isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Account Created Successfully",
          ),
        ),
      );

      return true;

    } on FirebaseAuthException catch (e) {

      isLoading = false;
      notifyListeners();

      String message;

      switch (e.code) {

        case "email-already-in-use":
          message =
          "Email already exists";
          break;

        case "weak-password":
          message =
          "Password is too weak";
          break;

        case "invalid-email":
          message =
          "Invalid email";
          break;

        default:
          message =
              e.message ??
                  "Signup Failed";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

      return false;

    } catch (e) {

      isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

      return false;
    }
  }

  @override
  void dispose() {

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}
