import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../View_model/sign_viewmodel.dart';
import 'location_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Consumer<SignupViewModel>(

      builder: (context, viewModel, child) {

        return Scaffold(

          backgroundColor: const Color(0xFFF9F9F9),

          body: SafeArea(

            child: Padding(

              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
              ),

              child: Form(
                  key: viewModel.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    /// LOGO
                    Center(
                      child: Image.asset(
                        "assets/images/splash_logo.png",

                        width: size.width * 0.18,
                        height: size.width * 0.18,

                        fit: BoxFit.contain,
                      ),
                    ),

                    SizedBox(height: size.height * 0.008),

                    /// APP NAME
                    Text(
                      "Waves Of Food",

                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontSize: size.width * 0.06,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: size.height * 0.002),

                    /// SUBTITLE
                    Text(
                      "Deliver Favorite Food",

                      style: TextStyle(
                        fontFamily: "Lato",
                        fontSize: size.width * 0.028,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF53E88B),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    /// SIGNUP TITLE
                    Text(
                      "Sign Up Here",

                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontWeight: FontWeight.w400,
                        fontSize: size.width * 0.042,
                        color: const Color(0xFF15BE77),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    buildField(
                      size: size,
                      controller: viewModel.nameController,
                      validator: viewModel.validateName,
                      hint: "Name",
                      icon: Icons.person_outline,
                    ),

                    SizedBox(height: size.height * 0.015),

                    buildField(
                      size: size,
                      controller: viewModel.emailController,
                      validator: viewModel.validateEmail,
                      hint: "Email",
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: size.height * 0.015),

                    /// PASSWORD
                    buildField(
                      size: size,
                      controller: viewModel.passwordController,
                      validator: viewModel.validatePassword,
                      hint: "Password",
                      icon: Icons.lock_outline,
                      obscureText: true,
                    ),

                    SizedBox(height: size.height * 0.018),

                    /// OR
                    Text(
                      "Or",

                      style: TextStyle(
                        fontSize: size.width * 0.03,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: size.height * 0.01),

                    /// CONTINUE WITH
                    Text(
                      "Continue With",

                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontSize: size.width * 0.038,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    SizedBox(height: size.height * 0.015),

                    /// SOCIAL BUTTONS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        socialButton(
                          context,
                          "assets/images/facebook.png",
                          "Facebook",
                        ),

                        SizedBox(width: size.width * 0.025),

                        socialButton(
                          context,
                          "assets/images/google.png",
                          "Google",
                        ),
                      ],
                    ),

                    SizedBox(height: size.height * 0.025),

                    /// CREATE ACCOUNT BUTTON
                    SizedBox(
                      width: size.width * 0.35,
                      height: size.height * 0.062,

                      child: DecoratedBox(

                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(12),

                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF53E88B),
                              Color(0xFF15BE77),
                            ],
                          ),
                        ),

                        child: ElevatedButton(

                          onPressed: viewModel.isLoading
                              ? null
                              : () async {

                            if (viewModel.formKey
                                .currentState!
                                .validate()) {
                              bool success =
                              await viewModel
                                  .signUp(context);

                              if (success) {

                                Navigator.pushReplacement(
                                  context,

                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const SetLocationScreen(),
                                  ),
                                );
                              }
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            Colors.transparent,

                            shadowColor:
                            Colors.transparent,

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                          ),

                          child: viewModel.isLoading

                              ? const SizedBox(
                            width: 18,
                            height: 18,

                            child:
                            CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )

                              : Text(
                            "Create Account",

                            style: TextStyle(
                              fontFamily: "YeonSung",
                              fontSize:
                              size.width * 0.038,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.018),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, "/login");
                      },

                      child: Text(
                        "Already have an account?",

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontFamily: "Lato",
                          fontWeight: FontWeight.w700,
                          fontSize: size.width * 0.024,
                          letterSpacing: 0.8,
                          color: const Color(0xFF15BE77),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.015),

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

    required Size size,
    required TextEditingController controller,
    required String? Function(String?) validator,
    required String hint,
    required IconData icon,

    TextInputType keyboardType =
        TextInputType.text,

    bool obscureText = false,

    IconData? suffixIcon,
  }) {

    return SizedBox(

      width: size.width * 0.85,

      child: TextFormField(

        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        obscureText: obscureText,

        style: TextStyle(
          fontSize: size.width * 0.034,
        ),

        decoration: InputDecoration(

          hintText: hint,

          hintStyle: TextStyle(
            fontSize: size.width * 0.032,
            color: Colors.grey.shade400,
          ),

          prefixIcon: Icon(
            icon,
            size: size.width * 0.05,
          ),

          suffixIcon: suffixIcon != null
              ? Icon(
            suffixIcon,
            size: size.width * 0.05,
          )
              : null,

          filled: true,
          fillColor: Colors.white,

          contentPadding: EdgeInsets.symmetric(
            vertical: size.height * 0.012,
          ),

          enabledBorder: OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(12),

            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: const OutlineInputBorder(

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
      ),
    );
  }

  Widget socialButton(
      BuildContext context,
      String image,
      String title,
      ) {

    final size = MediaQuery.of(context).size;

    return Container(

      width: size.width * 0.34,
      height: size.height * 0.055,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(12),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Image.asset(
            image,

            width: size.width * 0.045,
            height: size.width * 0.045,
          ),

          SizedBox(width: size.width * 0.015),

          Text(
            title,

            style: TextStyle(
              fontSize:
              size.width * 0.032,

              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
