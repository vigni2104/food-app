import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../View_model/location_viewmodel.dart';

class SetLocationScreen extends StatelessWidget {
  const SetLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final vm = Provider.of<LocationViewModel>(context);

    return Scaffold(

      backgroundColor: const Color(0xFFF8F8F8),

      body: SafeArea(

        child: LayoutBuilder(

          builder: (context, constraints) {

            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            return Padding(

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  SizedBox(
                    height: height * 0.04,
                  ),

                  /// TITLE
                  Text(
                    "Choose Your Location",

                    style: TextStyle(
                      fontFamily: "YeonSung",

                      fontSize: width * 0.050,

                      fontWeight: FontWeight.w400,

                      color: Colors.black,
                    ),
                  ),

                  SizedBox(
                    height: height * 0.025,
                  ),

                  /// CITY SELECTOR
                  GestureDetector(

                    onTap: () => _openCityPicker(context),

                    child: Container(

                      height: height * 0.07,

                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.045,
                      ),

                      decoration: BoxDecoration(

                        color: const Color(0xFFFDFDFD),

                        borderRadius:
                        BorderRadius.circular(16),

                        border: Border.all(
                          color: const Color(0xFFEDEDED),
                          width: 1,
                        ),
                      ),

                      child: Row(

                        children: [

                          Expanded(
                            child: Text(

                              vm.selectedCity ??
                                  "Select your city",

                              overflow:
                              TextOverflow.ellipsis,

                              style: TextStyle(
                                fontSize: width * 0.038,

                                fontFamily: "Lato",

                                color: Colors.black,
                              ),
                            ),
                          ),

                          Icon(
                            Icons.arrow_circle_down_outlined,

                            size: width * 0.065,

                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// PUSH DESCRIPTION TO BOTTOM
                  const Spacer(),

                  /// DESCRIPTION
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,

                      child: Text(
                        "To provide you with the best dining experience, we need your permission to access your device's location. "
                            "By enabling location services, we can offer personalized restaurant recommendations, accurate delivery estimates, "
                            "and ensure a seamless food delivery experience.",

                        textAlign: TextAlign.justify,

                        style: TextStyle(
                          fontFamily: "Lato",
                          fontSize: width * 0.032,
                          height: 1.5,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: width * 0.045,),

                  Center(
                    child: Padding(

                      padding: EdgeInsets.only(
                        bottom: height * 0.02,
                      ),

                      child: ShaderMask(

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

                            fontSize: width * 0.04,

                            fontWeight: FontWeight.w400,

                            color: Colors.white,

                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _openCityPicker(BuildContext context) {

    final vm = Provider.of<LocationViewModel>(
      context,
      listen: false,
    );

    final size = MediaQuery.of(context).size;

    showModalBottomSheet(

      context: context,

      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (_) {

        return Consumer<LocationViewModel>(

          builder: (context, vm, child) {

            return SizedBox(

              height: size.height * 0.7,

              child: Column(

                children: [

                  SizedBox(
                    height: size.height * 0.015,
                  ),

                  Padding(

                    padding: EdgeInsets.all(
                      size.width * 0.03,
                    ),

                    child: TextField(

                      onChanged: vm.searchCity,

                      decoration: InputDecoration(

                        hintText: "Search city",

                        prefixIcon:
                        const Icon(Icons.search),

                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  Expanded(

                    child: ListView.builder(

                      itemCount: vm.cities.length,

                      itemBuilder: (context, index) {

                        final city = vm.cities[index];

                        return ListTile(

                          title: Text(city),

                          onTap: () async {

                            final success =
                            await vm.selectCity(city);

                            if (!context.mounted) return;

                            if (success) {

                              Navigator
                                  .pushNamedAndRemoveUntil(
                                context,
                                "/home",
                                    (route) => false,
                              );
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() => vm.resetSearch());
  }
}
