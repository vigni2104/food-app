import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() =>
      _AdminProfileScreenState();
}

class _AdminProfileScreenState
    extends State<AdminProfileScreen> {

  final nameController =
  TextEditingController();

  final addressController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final restaurantController =
  TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfileData();
  }

  /// LOAD PROFILE DATA
  Future<void> loadProfileData() async {

    final prefs =
    await SharedPreferences.getInstance();

    setState(() {

      nameController.text =
          prefs.getString("adminOwner") ?? "";

      addressController.text =
          prefs.getString("adminLocation") ?? "";

      emailController.text =
          prefs.getString("adminEmail") ?? "";

      phoneController.text =
          prefs.getString("adminPhone") ?? "";

      passwordController.text =
          prefs.getString("adminPassword") ?? "";

      restaurantController.text =
          prefs.getString("adminRestaurant") ?? "";

      isLoading = false;
    });
  }

  /// SAVE PROFILE DATA
  Future<void> saveProfileData() async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "adminOwner",
      nameController.text.trim(),
    );

    await prefs.setString(
      "adminLocation",
      addressController.text.trim(),
    );

    await prefs.setString(
      "adminEmail",
      emailController.text.trim(),
    );

    await prefs.setString(
      "adminPhone",
      phoneController.text.trim(),
    );

    await prefs.setString(
      "adminPassword",
      passwordController.text.trim(),
    );

    await prefs.setString(
      "adminRestaurant",
      restaurantController.text.trim(),
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          "Profile Saved Successfully",
        ),
      ),
    );
  }

  Widget buildField({

    required String title,

    required TextEditingController
    controller,

    required double width,

    required double height,

    int maxLines = 1,

    bool obscure = false,

  }) {

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Text(

          title,

          style: TextStyle(
            fontFamily: "YeonSung",
            fontSize: width * 0.033,
          ),
        ),

        SizedBox(
          height: height * 0.004,
        ),

        Container(

          height: maxLines == 1
              ? height * 0.06
              : height * 0.09,

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
            BorderRadius.circular(
              width * 0.025,
            ),

            border: Border.all(
              color: Colors.black12,
            ),
          ),

          child: TextField(

            controller: controller,

            maxLines: maxLines,

            minLines: 1,

            obscureText: obscure,

            textAlignVertical: TextAlignVertical.center,

            style: TextStyle(
              fontSize: width * 0.033,
              height: 1.2,
            ),

            decoration: InputDecoration(

              border: InputBorder.none,

              isCollapsed: true,

              contentPadding: EdgeInsets.symmetric(

                horizontal: width * 0.03,

                vertical: maxLines == 1
                    ? height * 0.018
                    : height * 0.012,
              ),
            ),
          ),
        ),

        SizedBox(
          height: height * 0.008,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final size =
        MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      body: SafeArea(

        child: isLoading
            ? const Center(
          child:
          CircularProgressIndicator(),
        )

            : Padding(

          padding: EdgeInsets.symmetric(

            horizontal:
            width * 0.035,

            vertical:
            height * 0.008,
          ),

          child: Column(

            children: [

              /// HEADER
              Row(

                children: [

                  const BackButton(),

                  Expanded(

                    child: Text(

                      "Admin Profile",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(

                        fontFamily:
                        "YeonSung",

                        fontSize:
                        width * 0.046,
                      ),
                    ),
                  ),

                  SizedBox(
                    width: width * 0.10,
                  ),
                ],
              ),

              SizedBox(
                height: height * 0.008,
              ),

              /// SUBTITLE
              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

                children: [

                  Text(

                    "Edit Your Profile",

                    style: TextStyle(

                      fontSize:
                      width * 0.031,

                      fontFamily:
                      "YeonSung",

                      color:
                      const Color(
                          0xFF53E88B),
                    ),
                  ),

                  Text(

                    "Click here to edit",

                    style: TextStyle(

                      fontSize:
                      width * 0.031,

                      fontFamily:
                      "YeonSung",

                      color:
                      const Color(
                          0xFF53E88B),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: height * 0.008,
              ),

              Expanded(

                child: Column(

                  children: [

                    buildField(

                      title: "Owner Name",

                      controller:
                      nameController,

                      width: width,

                      height: height,
                    ),

                    buildField(

                      title:
                      "Restaurant Name",

                      controller:
                      restaurantController,

                      width: width,

                      height: height,
                    ),

                    buildField(

                      title: "Address",

                      controller:
                      addressController,

                      width: width,

                      height: height,

                      maxLines: 2,
                    ),

                    buildField(

                      title: "Email",

                      controller:
                      emailController,

                      width: width,

                      height: height,
                    ),

                    buildField(

                      title: "Phone",

                      controller:
                      phoneController,

                      width: width,

                      height: height,
                    ),

                    buildField(

                      title: "Password",

                      controller:
                      passwordController,

                      width: width,

                      height: height,

                      obscure: true,
                    ),

                    SizedBox(
                      height: height * 0.012,
                    ),

                    /// SAVE BUTTON
                    SizedBox(

                      width: double.infinity,

                      height:
                      height * 0.06,

                      child: Container(

                        decoration:
                        BoxDecoration(

                          gradient:
                          const LinearGradient(

                            colors: [

                              Color(
                                  0xFF53E88B),

                              Color(
                                  0xFF15BE77),
                            ],
                          ),

                          borderRadius:
                          BorderRadius.circular(
                            width * 0.03,
                          ),
                        ),

                        child: TextButton(

                          onPressed: () async {

                            await saveProfileData();
                          },

                          child: Text(

                            "Save Information",

                            style: TextStyle(

                              fontFamily:
                              "YeonSung",

                              fontSize:
                              width * 0.036,

                              color:
                              Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    /// FOOTER
                    Text(

                      "Design By\nNeatRoots",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(

                        fontSize:
                        width * 0.028,

                        fontFamily:
                        "YeonSung",

                        color:
                        const Color(
                            0xFF53E88B),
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

  @override
  void dispose() {

    nameController.dispose();

    addressController.dispose();

    emailController.dispose();

    phoneController.dispose();

    passwordController.dispose();

    restaurantController.dispose();

    super.dispose();
  }
}

