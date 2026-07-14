import 'package:flutter/material.dart';
import 'package:food_app/admin_viewmodel/admin_loginviewmodel.dart';
import 'package:provider/provider.dart';

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Consumer<AdminLoginViewModel>(

      builder: (context, viewModel, child) {

        return Scaffold(

          backgroundColor: const Color(0xFFF9F9F9),

          body: SafeArea(

            child: Padding(

              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
              ),

              child: Form(

                key: GlobalKey<FormState>(),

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
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    /// LOGIN TITLE
                    Text(
                      "Login To Your \nAdmin Dashboard",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontFamily: "Lato",
                        fontSize: size.width * 0.038,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF15BE77),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    /// TEXTFIELDS
                    SizedBox(

                      width: size.width * 0.9,

                      child: Column(
                        children: [

                          /// EMAIL
                          TextFormField(

                            controller:
                            viewModel.emailController,

                            validator:
                            viewModel.validateEmail,

                            style: TextStyle(
                              fontSize: size.width * 0.034,
                            ),

                            decoration: InputDecoration(

                              hintText: "Email",

                              hintStyle: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: size.width * 0.032,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              contentPadding:
                              EdgeInsets.symmetric(
                                horizontal:
                                size.width * 0.04,

                                vertical:
                                size.height * 0.012,
                              ),

                              enabledBorder:
                              OutlineInputBorder(

                                borderRadius:
                                BorderRadius.circular(12),

                                borderSide: BorderSide(
                                  color:
                                  Colors.grey.shade300,
                                ),
                              ),

                              focusedBorder:
                              const OutlineInputBorder(

                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(12),
                                ),

                                borderSide: BorderSide(
                                  color:
                                  Color(0xFF15BE77),

                                  width: 1.2,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            height: size.height * 0.015,
                          ),

                          /// PASSWORD
                          TextFormField(

                            controller:
                            viewModel.passwordController,

                            validator:
                            viewModel.validatePassword,

                            obscureText: true,

                            style: TextStyle(
                              fontSize: size.width * 0.034,
                            ),

                            decoration: InputDecoration(

                              hintText: "Password",

                              hintStyle: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: size.width * 0.032,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              contentPadding:
                              EdgeInsets.symmetric(
                                horizontal:
                                size.width * 0.04,

                                vertical:
                                size.height * 0.012,
                              ),

                              enabledBorder:
                              OutlineInputBorder(

                                borderRadius:
                                BorderRadius.circular(12),

                                borderSide: BorderSide(
                                  color:
                                  Colors.grey.shade300,
                                ),
                              ),

                              focusedBorder:
                              const OutlineInputBorder(

                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(12),
                                ),

                                borderSide: BorderSide(
                                  color:
                                  Color(0xFF15BE77),

                                  width: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
                      mainAxisAlignment:
                      MainAxisAlignment.center,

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

                    /// LOGIN BUTTON
                    SizedBox(

                      width: size.width * 0.32,
                      height: size.height * 0.055,

                      child: DecoratedBox(

                        decoration: BoxDecoration(

                          borderRadius:
                          BorderRadius.circular(10),

                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(0xFF53E88B),
                              Color(0xFF15BE77),
                            ],
                          ),
                        ),

                        child: ElevatedButton(

                          onPressed:
                          viewModel.isLoading

                              ? null

                              : () {

                            viewModel.login(context);

                            Navigator.pushNamed(
                              context,
                              "/adminHome",
                            );
                          },

                          style:
                          ElevatedButton.styleFrom(

                            backgroundColor:
                            Colors.transparent,

                            shadowColor:
                            Colors.transparent,

                            elevation: 0,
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
                            "Login",

                            style: TextStyle(
                              fontFamily: "YeonSung",
                              fontSize: size.width * 0.04,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.015),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          "/adminSignup",
                        );
                      },

                      child: Text(
                        "Don't have an account?",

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

                    SizedBox(height: size.height * 0.075),

                    /// FOOTER
                    Text(
                      "Design By\nNeatRoots",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontWeight: FontWeight.w400,
                        fontSize: size.width * 0.03,
                        color: const Color(0xFF15BE77),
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