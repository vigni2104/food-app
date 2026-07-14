import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../View_model/splash_viewmodel.dart';

class AdminSplashScreen extends StatefulWidget {
  const AdminSplashScreen({super.key});

  @override
  State<AdminSplashScreen> createState() =>
      _AdminSplashScreenState();
}

class _AdminSplashScreenState
    extends State<AdminSplashScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashViewModel>()
          .startAdminSplash(context);
    });
  }

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(

        child: Column(

          children: [

            SizedBox(
              height: size.height * 0.08,
            ),

            Center(
              child: Image.asset(
                "assets/images/splash_logo.png",

                width: size.width * 0.32,
                height: size.width * 0.32,

                fit: BoxFit.contain,
              ),
            ),

            SizedBox(
              height: size.height * 0.025,
            ),

            /// TITLE
            Text(
              "Waves Of Food",

              style: TextStyle(
                fontFamily: "YeonSung",

                fontSize: size.width * 0.07,

                fontWeight: FontWeight.w400,

                color: Colors.black,
              ),
            ),

            SizedBox(
              height: size.height * 0.008,
            ),

            /// SUBTITLE
            Text(
              "Deliver Favorite Food",

              style: TextStyle(
                fontSize: size.width * 0.032,

                fontWeight: FontWeight.w600,

                letterSpacing: 0.5,

                color: Colors.black,
              ),
            ),

            /// PUSH FOOTER TO BOTTOM
            const Spacer(),

            /// FOOTER
            ShaderMask(
              shaderCallback: (bounds) =>
                  const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF53E88B),
                      Color(0xFF15BE77),
                    ],
                  ).createShader(bounds),

              child: Text(
                "Design By\nNeatRoots",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontFamily: "YeonSung",

                  fontSize: size.width * 0.035,

                  fontWeight: FontWeight.w400,

                  color: Colors.white,

                  height: 1.4,
                ),
              ),
            ),

            SizedBox(
              height: size.height * 0.02,
            ),
          ],
        ),
      ),
    );
  }
}
