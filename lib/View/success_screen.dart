import 'package:flutter/material.dart';
import 'home_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 500,
            ),

            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,

                children: [
                  SizedBox(
                    height: height * 0.05,
                  ),

                  /// TITLE
                  Text(
                    "Congrats",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontFamily: "YeonSung",
                      fontSize: width * 0.055,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(
                    height: height * 0.008,
                  ),

                  /// SUBTITLE
                  Text(
                    "Your Order Placed",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontFamily: "YeonSung",
                      fontSize: width * 0.048,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(
                    height: height * 0.03,
                  ),

                  /// SUCCESS ICON
                  SizedBox(
                    height: height * 0.22,
                    width: width * 0.55,

                    child: Stack(
                      alignment: Alignment.center,

                      children: [

                        /// SMALL GREEN DOTS
                        Positioned(
                          top: height * 0.01,
                          left: width * 0.05,

                          child: buildDot(width * 0.025),
                        ),

                        Positioned(
                          top: height * 0.04,
                          right: width * 0.05,

                          child: buildDot(width * 0.020),
                        ),

                        Positioned(
                          bottom: height * 0.03,
                          left: width * 0.06,

                          child: buildDot(width * 0.018),
                        ),

                        Positioned(
                          bottom: height * 0.02,
                          right: width * 0.06,

                          child: buildDot(width * 0.015),
                        ),

                        /// MAIN GREEN CIRCLE
                        Container(
                          height: width * 0.32,
                          width: width * 0.32,

                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,

                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,

                              colors: [
                                Color(0xFF53E88B),
                                Color(0xFF15BE77),
                              ],
                            ),
                          ),

                          child: Stack(
                            alignment: Alignment.center,

                            children: [

                              /// SMALL WHITE DOTS
                              Positioned(
                                top: height * 0.025,
                                right: width * 0.08,

                                child: whiteDot(width * 0.008),
                              ),

                              Positioned(
                                left: width * 0.06,

                                child: whiteDot(width * 0.015),
                              ),

                              Positioned(
                                bottom: height * 0.025,
                                left: width * 0.10,

                                child: whiteDot(width * 0.006),
                              ),

                              Positioned(
                                right: width * 0.08,
                                bottom: height * 0.03,

                                child: whiteDot(width * 0.009),
                              ),

                              Positioned(
                                top: height * 0.045,

                                child: whiteDot(width * 0.005),
                              ),

                              /// CHECK ICON
                              Icon(
                                Icons.check,
                                size: width * 0.11,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: height * 0.03,
                  ),

                  /// BUTTON
                  SizedBox(
                    width: width * 0.30,
                    height: height * 0.07,

                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),

                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF53E88B),
                            Color(0xFF15BE77),
                          ],
                        ),
                      ),

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,

                            MaterialPageRoute(
                              builder: (_) => const HomeScreen(),
                            ),

                                (route) => false,
                          );
                        },

                        child: Text(
                          "Go Home",

                          style: TextStyle(
                            fontFamily: "YeonSung",
                            fontSize: width * 0.038,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildDot(double size) {
    return Container(
      height: size,
      width: size,

      decoration: const BoxDecoration(
        shape: BoxShape.circle,

        gradient: LinearGradient(
          colors: [
            Color(0xFF53E88B),
            Color(0xFF15BE77),
          ],
        ),
      ),
    );
  }

  static Widget whiteDot(double size) {
    return Container(
      height: size,
      width: size,

      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}