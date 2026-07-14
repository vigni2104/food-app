import 'package:flutter/material.dart';

import '../service/shared_preference_service.dart';

class AddressViewmodel extends ChangeNotifier {

  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  addressController =
  TextEditingController();

  final TextEditingController
  phoneController =
  TextEditingController();

  final TextEditingController
  emailController =
  TextEditingController();

  /// CONSTRUCTOR
  AddressViewmodel() {
    loadUserData();
  }

  /// LOAD SAVED DATA
  Future<void> loadUserData() async {

    nameController.text =
        await SharedPrefService.getName() ?? "";

    emailController.text =
        await SharedPrefService.getEmail() ?? "";

    addressController.text =
        await SharedPrefService.getAddress() ?? "";

    phoneController.text =
        await SharedPrefService.getPhone() ?? "";

    notifyListeners();
  }

  /// SAVE DATA
  Future<void> saveUserData() async {

    await SharedPrefService.saveAddress(
      addressController.text,
    );

    await SharedPrefService.savePhone(
      phoneController.text,
    );
  }

  bool validateFields(
      BuildContext context) {

    String name =
    nameController.text.trim();

    String address =
    addressController.text.trim();

    String phone =
    phoneController.text.trim();

    String email =
    emailController.text.trim();

    if (name.isEmpty ||
        address.isEmpty ||
        phone.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
              "Please fill all fields"),
        ),
      );

      return false;
    }

    /// SAVE DATA
    saveUserData();

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content:
        Text("Order Placed Successfully"),
      ),
    );

    return true;
  }

  @override
  void dispose() {

    nameController.dispose();

    addressController.dispose();

    phoneController.dispose();

    emailController.dispose();

    super.dispose();
  }
}