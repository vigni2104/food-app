import 'package:flutter/material.dart';
import 'package:food_app/admin/admin_location.dart';
import 'package:provider/provider.dart';

import '../admin_viewmodel/admin_viewmodel.dart';

class AdminSignupScreen extends StatefulWidget {
  const AdminSignupScreen({super.key});

  @override
  State<AdminSignupScreen> createState() =>
      _AdminSignupScreenState();
}

class _AdminSignupScreenState
    extends State<AdminSignupScreen> {

  final _formKey =
  GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    final size =
        MediaQuery.of(context).size;

    final height = size.height;
    final width = size.width;

    return Builder(

      builder: (context) {

        final viewModel =
        Provider.of<AdminViewModel>(
          context,
        );

        return Scaffold(

          backgroundColor:
          const Color(0xFFF9F9F9),

          body: SafeArea(

            child: Padding(

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
              ),

              child: Form(

                key: _formKey,

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    /// LOGO
                    Image.asset(

                      "assets/images/splash_logo.png",

                      width: width * 0.18,
                      height: width * 0.18,
                    ),

                    SizedBox(
                      height: height * 0.008,
                    ),

                    /// TITLE
                    Text(
                      "Waves Of Food",

                      style: TextStyle(
                        fontFamily: "YeonSung",

                        fontSize:
                        width * 0.06,
                      ),
                    ),

                    SizedBox(
                      height: height * 0.004,
                    ),

                    /// SUBTITLE
                    Text(
                      "Sign Up Here For Your\nAdmin Dashboard",

                      textAlign: TextAlign.center,

                      style: TextStyle(

                        fontFamily: "Lato",

                        fontSize:
                        width * 0.032,

                        fontWeight:
                        FontWeight.w400,

                        color:
                        const Color(0xFF15BE77),
                      ),
                    ),

                    SizedBox(
                      height: height * 0.018,
                    ),

                    /// LOCATION
                    const AdminLocationPicker(),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    /// OWNER NAME
                    buildField(

                      width: width,

                      controller:
                      viewModel.nameController,

                      hint: "Name of Owner",

                      icon:
                      Icons.person_outline,

                      validator:
                      viewModel.validateName,
                    ),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    /// RESTAURANT
                    buildField(

                      width: width,

                      controller:
                      viewModel.restaurantController,

                      hint:
                      "Name of Restaurant",

                      icon:
                      Icons.restaurant,

                      validator:
                      viewModel.validateRestaurant,
                    ),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    /// EMAIL
                    buildField(

                      width: width,

                      controller:
                      viewModel.emailController,

                      hint:
                      "Email or Phone Number",

                      icon:
                      Icons.email_outlined,

                      validator:
                      viewModel.validateEmail,
                    ),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    /// PASSWORD
                    buildField(

                      width: width,

                      controller:
                      viewModel.passwordController,

                      hint: "Password",

                      icon:
                      Icons.lock_outline,

                      validator:
                      viewModel.validatePassword,

                      obscureText: true,
                    ),

                    SizedBox(
                      height: height * 0.022,
                    ),

                    /// BUTTON
                    SizedBox(

                      width: width * 0.42,
                      height: height * 0.055,

                      child: DecoratedBox(

                        decoration: BoxDecoration(

                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),

                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(0xFF53E88B),
                              Color(0xFF15BE77),
                            ],
                          ),
                        ),

                        child: ElevatedButton(

                          onPressed: () async {

                            if (_formKey
                                .currentState!
                                .validate()) {

                              bool success =
                              await viewModel.signUp(context);

                              if (success) {

                                Navigator.pushNamed(
                                  context,
                                  "/adminHome",
                                );
                              }
                            }
                          },
                          style:
                          ElevatedButton.styleFrom(

                            backgroundColor:
                            Colors.transparent,

                            shadowColor:
                            Colors.transparent,

                            shape:
                            RoundedRectangleBorder(

                              borderRadius:
                              BorderRadius.circular(
                                width * 0.03,
                              ),
                            ),
                          ),

                          child: Text(
                            "Create Account",

                            style: TextStyle(

                              fontFamily:
                              "YeonSung",

                              fontSize:
                              width * 0.038,

                              color:
                              Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: height * 0.018,
                    ),

                    GestureDetector(

                      onTap: () {

                        Navigator.pushNamed(
                          context,
                          "/adminLogin",
                        );
                      },

                      child: Text(
                        "Already Have An Account?",

                        textAlign: TextAlign.center,

                        style: TextStyle(

                          fontFamily: "Lato",
                          fontWeight: FontWeight.w700,
                          fontSize: width * 0.024,
                          letterSpacing: 0.8,
                          color: const Color(0xFF15BE77),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: height * 0.015,
                    ),

                    Text(
                      "Design By\nNeatRoots",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(

                        fontFamily:
                        "YeonSung",

                        fontSize:
                        width * 0.03,

                        color:
                        const Color(0xFF15BE77),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildField({

    required double width,

    required TextEditingController
    controller,

    required String hint,

    required IconData icon,

    required String? Function(String?)
    validator,

    bool obscureText = false,

  }) {

    return TextFormField(

      controller: controller,

      validator: validator,

      obscureText: obscureText,

      style: TextStyle(
        fontSize: width * 0.034,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: TextStyle(
          fontSize: width * 0.032,
          color: Colors.grey.shade400,
        ),

        prefixIcon: Icon(
          icon,

          size: width * 0.05,
        ),

        filled: true,

        fillColor: Colors.white,

        contentPadding:
        EdgeInsets.symmetric(

          vertical:
          width * 0.032,
        ),

        enabledBorder: OutlineInputBorder(

          borderRadius:
          BorderRadius.circular(
            width * 0.03,
          ),

          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        focusedBorder:
        const OutlineInputBorder(

          borderRadius:
          BorderRadius.all(
            Radius.circular(12),
          ),

          borderSide: BorderSide(
            color: Color(0xFF15BE77),
            width: 1.2,
          ),
        ),
      ),
    );
  }
}
