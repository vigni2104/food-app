import 'package:flutter/material.dart';
import 'package:food_app/View/Login_Screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final double imageHeight = size.height * 0.45;
    final double imageWidth = size.width * 0.9;

    final double buttonWidth = size.width * 0.30;
    final double buttonHeight = size.height * 0.07;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,

          child: Column(
            children: [

              SizedBox(height: size.height * 0.03),

              /// IMAGE (CENTERED LIKE DESIGN)
              Center(
                child: Image.asset(
                  "assets/images/g10.png",
                  width: imageWidth,
                  height: imageHeight,
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: size.height * 0.03),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.08,
                ),
                child: Text(
                  "Enjoy Restaurant Quality Meals\n at Home",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "YeonSung",
                    fontSize: size.width * 0.042,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6EDC92),
                    height: 1.3,
                  ),
                ),
              ),

              const Spacer(),

              /// NEXT BUTTON (MATCH DESIGN)
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: Container(
                  width: buttonWidth,
                  height: buttonHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF53E88B),
                        Color(0xFF15BE77),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Next",
                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.03),

              /// FOOTER
              const Text(
                "Design By\nNeatRoots",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "YeonSung",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF6EDC92),
                  height: 1.4,
                ),
              ),

              SizedBox(height: size.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
