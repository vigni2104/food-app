import 'dart:async';
import 'package:flutter/material.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() =>
      _BannerSliderState();
}

class _BannerSliderState
    extends State<BannerSlider> {

  final PageController _pageController =
  PageController(viewportFraction: 0.9);

  int currentBanner = 0;

  final List<String> banners = [

    "assets/images/banner1.png",
    "assets/images/banner2.png",
    "assets/images/banner3.png",
    "assets/images/banner4.png",
    "assets/images/banner5.png",
  ];

  Timer? timer;

  @override
  void initState() {

    super.initState();

    timer = Timer.periodic(
      const Duration(seconds: 3),

          (_) {

        if (!mounted) return;

        currentBanner =
            (currentBanner + 1) %
                banners.length;

        _pageController.animateToPage(

          currentBanner,

          duration:
          const Duration(milliseconds: 500),

          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {

    timer?.cancel();

    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final size =
        MediaQuery.of(context).size;

    return Column(

      children: [

        SizedBox(

          height: size.height * 0.17,

          child: PageView.builder(

            controller: _pageController,

            itemCount: banners.length,

            onPageChanged: (index) {

              setState(() {

                currentBanner = index;
              });
            },

            itemBuilder: (context, index) {

              return Padding(

                padding:
                EdgeInsets.symmetric(
                  horizontal: size.width * 0.015,
                ),

                child: ClipRRect(

                  borderRadius:
                  BorderRadius.circular(18),

                  child: Image.asset(

                    banners[index],

                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(
          height: size.height * 0.012,
        ),

        Row(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: List.generate(

            banners.length,

                (index) => AnimatedContainer(

              duration:
              const Duration(milliseconds: 300),

              margin:
              EdgeInsets.symmetric(
                horizontal: size.width * 0.008,
              ),

              height: size.width * 0.018,

              width: currentBanner == index
                  ? size.width * 0.05
                  : size.width * 0.018,

              decoration: BoxDecoration(

                color: currentBanner == index

                    ? const Color(0xFF15BE77)

                    : Colors.grey.shade300,

                borderRadius:
                BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

