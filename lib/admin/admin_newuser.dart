import 'package:flutter/material.dart';

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() =>
      _CreateUserScreenState();
}

class _CreateUserScreenState
    extends State<CreateUserScreen> {

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  @override
  void dispose() {
    nameController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  Widget buildField({

    required IconData icon,
    required String hint,
    required TextEditingController controller,
    bool obscure = false,

  }) {
    return Builder(
      builder: (context) {
        final width =
            MediaQuery
                .of(context)
                .size
                .width;

        final height =
            MediaQuery
                .of(context)
                .size
                .height;

        return Container(

          margin: EdgeInsets.only(
            bottom: height * 0.018,
          ),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
            BorderRadius.circular(13),

            border: Border.all(
              color: Colors.black12,
            ),
          ),

          child: TextField(

            controller: controller,

            obscureText: obscure,

            style: TextStyle(
              fontSize: width * 0.04,
            ),

            decoration: InputDecoration(

              prefixIcon: Icon(
                icon,

                color: Colors.black87,

                size: width * 0.055,
              ),

              hintText: hint,

              hintStyle: TextStyle(
                color: Colors.grey.shade400,

                fontSize:
                width * 0.035,
              ),

              border: InputBorder.none,

              contentPadding:
              EdgeInsets.symmetric(
                vertical:
                height * 0.02,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(

      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: width * 0.055,
          ),

          child: Column(

            children: [

              /// TOP SECTION
              Expanded(

                flex: 4,

                child: Column(

                  mainAxisAlignment: MainAxisAlignment.start,

                  children: [

                    SizedBox(
                      height: height * 0.01,
                    ),

                    /// BACK BUTTON
                    Align(

                      alignment: Alignment.centerLeft,

                      child: IconButton(

                        icon: Icon(
                          Icons.arrow_back,
                          size: width * 0.065,
                        ),

                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),

                    SizedBox(
                      height: height * 0.01,
                    ),

                    /// LOGO
                    CircleAvatar(

                      radius: width * 0.10,

                      backgroundColor: Colors.transparent,

                      backgroundImage: const AssetImage(
                        "assets/images/splash_logo.png",
                      ),
                    ),

                    SizedBox(
                      height: height * 0.018,
                    ),

                    /// TITLE
                    Text(
                      "Waves Of Food",

                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontSize: width * 0.065,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(
                      height: height * 0.005,
                    ),

                    /// SUBTITLE
                    Text(
                      "Create New User Admin",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontFamily: "Lato",
                        color: const Color(0xFF53E88B),
                        fontSize: width * 0.033,
                      ),
                    ),
                  ],
                ),
              ),

              /// FORM SECTION
              Expanded(

                flex: 5,

                child: Column(

                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    /// NAME
                    buildField(
                      icon: Icons.person_outline,
                      hint: "Name",
                      controller: nameController,
                    ),

                    /// EMAIL
                    buildField(
                      icon: Icons.mail_outline,
                      hint: "Email or Phone Number",
                      controller: emailController,
                    ),

                    /// PASSWORD
                    buildField(
                      icon: Icons.lock_outline,
                      hint: "Password",
                      controller: passwordController,
                      obscure: true,
                    ),

                    SizedBox(
                      height: height * 0.02,
                    ),

                    /// BUTTON
                    GestureDetector(

                      onTap: () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(

                          const SnackBar(
                            content: Text(
                              "New User Created",
                            ),
                          ),
                        );
                      },

                      child: Container(

                        width: width * 0.52,

                        height: height * 0.06,

                        decoration: BoxDecoration(

                          gradient: const LinearGradient(

                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,

                            colors: [
                              Color(0xFF53E88B),
                              Color(0xFF15BE77),
                            ],
                          ),

                          borderRadius:
                          BorderRadius.circular(14),
                        ),

                        child: Center(

                          child: Text(
                            "Create New User",

                            style: TextStyle(
                              fontFamily: "YeonSung",
                              color: Colors.white,
                              fontSize: width * 0.04,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// FOOTER
              Padding(

                padding: EdgeInsets.only(
                  bottom: height * 0.025,
                ),

                child: Text(
                  "Design By\nNeatRoots",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontFamily: "YeonSung",
                    color: const Color(0xFF53E88B),
                    fontSize: width * 0.036,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
