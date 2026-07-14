import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AddMenuScreen extends StatefulWidget {
  const AddMenuScreen({super.key});

  @override
  State<AddMenuScreen> createState() =>
      _AddMenuScreenState();
}

class _AddMenuScreenState
    extends State<AddMenuScreen> {

  final ImagePicker _picker =
  ImagePicker();

  File? selectedImage;

  Uint8List? webImage;

  final nameController =
  TextEditingController();

  final priceController =
  TextEditingController();

  final descriptionController =
  TextEditingController();

  final ingredientsController =
  TextEditingController();

  /// PICK IMAGE
  Future<void> pickImage() async {

    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {

      if (kIsWeb) {

        webImage =
        await image.readAsBytes();

      } else {

        selectedImage =
            File(image.path);
      }

      setState(() {});
    }
  }

  /// ADD MENU ITEM API
  Future<void> addMenuItem() async {

    final url = Uri.parse(
      "https://dummyjson.com/products/add",
    );

    final response =
    await http.post(

      url,

      headers: {
        "Content-Type":
        "application/json",
      },

      body: jsonEncode({

        "title":
        nameController.text.trim(),

        "price":
        double.tryParse(
          priceController.text.trim(),
        ) ??
            0,

        "description":
        descriptionController.text.trim(),

        "category":
        "food",

        "ingredients":
        ingredientsController.text.trim(),
      }),
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Item Added Successfully",
          ),
        ),
      );

      clearFields();

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Failed To Add Item",
          ),
        ),
      );
    }
  }

  /// CLEAR FIELDS
  void clearFields() {

    nameController.clear();

    priceController.clear();

    descriptionController.clear();

    ingredientsController.clear();

    setState(() {

      selectedImage = null;

      webImage = null;
    });
  }

  @override
  void dispose() {

    nameController.dispose();

    priceController.dispose();

    descriptionController.dispose();

    ingredientsController.dispose();

    super.dispose();
  }

  Widget buildTextField({
    required String hint,
    TextEditingController? controller,
    int maxLines = 1,
    Widget? suffix,
    double width = 0,
  }) {

    return Container(
      margin:
      const EdgeInsets.only(bottom: 10),

      padding:
      const EdgeInsets.symmetric(
          horizontal: 12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(12),

        border: Border.all(
            color: Colors.black12),
      ),

      child: TextField(
        controller: controller,

        maxLines: maxLines,

        style: TextStyle(
          fontSize: width * 0.035,
        ),

        decoration: InputDecoration(
          hintText: hint,

          hintStyle: TextStyle(
            fontSize:
            width * 0.038,

            fontFamily:
            "YeonSung",
          ),

          border: InputBorder.none,

          suffixIcon: suffix,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final height =
        MediaQuery.of(context).size.height;

    final width =
        MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F5F5),

      body: SafeArea(

        child: Padding(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),

          child: Column(
            children: [

              /// TOP BAR
              Row(
                children: [

                  IconButton(
                    icon:
                    const Icon(Icons.arrow_back),

                    onPressed: () =>
                        Navigator.pop(context),
                  ),

                  const Expanded(
                    child: Text(
                      "Add Item",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(
                        fontFamily:
                        "YeonSung",

                        fontSize: 22,
                      ),
                    ),
                  ),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 10),

              /// CONTENT AREA
              Expanded(
                child: Column(
                  children: [

                    /// FORM
                    Expanded(
                      child: ListView(
                        children: [

                          buildTextField(
                            hint: "Item Name",

                            controller:
                            nameController,

                            width: width,
                          ),

                          buildTextField(
                            hint: "Item Price",

                            controller:
                            priceController,

                            width: width,
                          ),

                          /// IMAGE PICKER
                          Container(
                            margin:
                            const EdgeInsets.only(
                                bottom: 10),

                            padding:
                            const EdgeInsets.symmetric(
                                horizontal: 12),

                            decoration:
                            BoxDecoration(
                              color: Colors.white,

                              borderRadius:
                              BorderRadius.circular(
                                  12),

                              border: Border.all(
                                color:
                                Colors.black12,
                              ),
                            ),

                            child: TextField(
                              readOnly: true,

                              decoration:
                              InputDecoration(
                                hintText:
                                "Item Image",

                                border:
                                InputBorder.none,

                                suffixIcon:
                                GestureDetector(

                                  onTap: pickImage,

                                  child:
                                  const Icon(
                                    Icons
                                        .add_circle_outline,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          /// IMAGE PREVIEW
                          Container(
                            height: height * 0.18,

                            width: double.infinity,

                            decoration:
                            BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(
                                  12),

                              color: Colors
                                  .grey.shade200,
                            ),

                            child: ClipRRect(
                              borderRadius:
                              BorderRadius.circular(
                                  12),

                              child: webImage != null

                                  ? Image.memory(
                                webImage!,
                                fit: BoxFit.cover,
                              )

                                  : selectedImage != null

                                  ? Image.file(
                                selectedImage!,
                                fit: BoxFit.cover,
                              )

                                  : const Center(
                                child: Icon(
                                  Icons.image,
                                  size: 40,
                                  color:
                                  Colors.grey,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          buildTextField(
                            hint:
                            "Short Description",

                            controller:
                            descriptionController,

                            maxLines: 3,

                            width: width,
                          ),

                          buildTextField(
                            hint: "Ingredients",

                            controller:
                            ingredientsController,

                            maxLines: 3,

                            width: width,
                          ),
                        ],
                      ),
                    ),

                    /// ADD BUTTON
                    Container(
                      width: double.infinity,

                      height: 45,

                      margin:
                      const EdgeInsets.only(
                          top: 10),

                      decoration: BoxDecoration(
                        gradient:
                        const LinearGradient(

                          colors: [

                            Color(0xFF53E88B),

                            Color(0xFF15BE77),
                          ],
                        ),

                        borderRadius:
                        BorderRadius.circular(
                            12),
                      ),

                      child: TextButton(

                        onPressed: () async {

                          await addMenuItem();
                        },

                        child: const Text(
                          "Add Item",

                          style: TextStyle(
                            fontFamily:
                            "YeonSung",

                            fontSize: 16,

                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
