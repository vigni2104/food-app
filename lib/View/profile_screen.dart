import 'package:flutter/material.dart';
import 'package:food_app/View/status_screen.dart';
import 'package:provider/provider.dart';

import '../View_model/address_viewmodel.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final vm = Provider.of<AddressViewmodel>(context);

    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    final bool isTablet = width > 600;

    return Scaffold(

      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// HEADER
              Row(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Expanded(
                    child: Text(
                      "Explore Your Favorite Food",

                      maxLines: 2,

                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        fontFamily: "YeonSung",

                        fontSize:
                        isTablet
                            ? width * 0.028
                            : width * 0.042,

                        fontWeight: FontWeight.w500,

                        color: Colors.black,
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.02),

                  Icon(
                    Icons.notifications_none,

                    color: const Color(0xFF53E88B),

                    size:
                    isTablet
                        ? width * 0.032
                        : width * 0.05,
                  ),
                ],
              ),

              SizedBox(height: height * 0.025),

              /// NAME
              buildField(
                width: width,
                height: height,
                title: "Name",
                controller: vm.nameController,
                isTablet: isTablet,
              ),

              SizedBox(height: height * 0.015),

              /// ADDRESS
              buildField(
                width: width,
                height: height,
                title: "Address",
                controller: vm.addressController,
                maxLines: 3,

                fieldHeight:
                isTablet
                    ? height * 0.14
                    : height * 0.13,

                isTablet: isTablet,
              ),

              SizedBox(height: height * 0.015),

              /// EMAIL
              buildField(
                width: width,
                height: height,
                title: "Email",
                controller: vm.emailController,
                isTablet: isTablet,
              ),

              SizedBox(height: height * 0.015),

              /// PHONE
              buildField(
                width: width,
                height: height,
                title: "Phone",
                controller: vm.phoneController,
                keyboardType: TextInputType.phone,
                isTablet: isTablet,
              ),

              const Spacer(),

              /// BUTTON
              GestureDetector(

                onTap: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          StatusScreen(
                            userName:
                            vm.nameController.text,
                          ),
                    ),
                  );

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content: Text(
                        "Information Saved Successfully",
                      ),
                    ),
                  );
                },

                child: Container(

                  height:
                  isTablet
                      ? height * 0.06
                      : height * 0.068,

                  width: double.infinity,

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                    BorderRadius.circular(18),

                    boxShadow: const [

                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Center(

                    child: Text(
                      "Save Information",

                      style: TextStyle(
                        fontFamily: "YeonSung",

                        fontSize:
                        isTablet
                            ? width * 0.022
                            : width * 0.043,

                        color: const Color(0xFF53E88B),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 4,

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        elevation: 12,

        selectedItemColor: Colors.black,

        unselectedItemColor: Colors.black,

        showSelectedLabels: true,

        showUnselectedLabels: false,

        selectedFontSize:
        isTablet
            ? width * 0.016
            : width * 0.024,

        unselectedFontSize: 0,

        iconSize:
        isTablet
            ? width * 0.03
            : width * 0.052,

        onTap: (index) {

          if (index == 0) {
            Navigator.pushNamed(
              context,
              "/home",
            );
          }

          if (index == 1) {
            Navigator.pushNamed(
              context,
              "/cart",
            );
          }

          if (index == 2) {
            Navigator.pushNamed(
              context,
              "/truck",
            );
          }

          if (index == 3) {
            Navigator.pushNamed(
              context,
              "/history",
            );
          }

          if (index == 4) {
            Navigator.pushNamed(
              context,
              "/profile",
            );
          }
        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(
              Icons.home_outlined,
            ),

            activeIcon: Icon(
              Icons.home,
            ),

            label: "Home",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.shopping_cart_outlined,
            ),

            activeIcon: Icon(
              Icons.shopping_cart,
            ),

            label: "Cart",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.local_shipping_outlined,
            ),

            activeIcon: Icon(
              Icons.local_shipping,
            ),

            label: "Delivery",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.list_outlined,
            ),

            activeIcon: Icon(
              Icons.list,
            ),

            label: "History",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.person_outline,
            ),

            activeIcon: Icon(
              Icons.person,
            ),

            label: "Profile",
          ),
        ],
      ),
    );
  }

  static Widget buildField({

    required double width,
    required double height,
    required String title,
    required TextEditingController controller,
    required bool isTablet,

    int maxLines = 1,
    double? fieldHeight,

    TextInputType keyboardType =
        TextInputType.text,

  }) {

    return Container(

      height: fieldHeight ??
          (isTablet
              ? height * 0.075
              : height * 0.072),

      width: double.infinity,

      padding: EdgeInsets.symmetric(
        horizontal: width * 0.05,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: Colors.black12,
        ),

        boxShadow: const [

          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),

      child: Row(

        crossAxisAlignment:
        maxLines > 1
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,

        children: [

          /// LEFT TITLE
          SizedBox(

            width: width * 0.22,

            child: Padding(

              padding: EdgeInsets.only(
                top: maxLines > 1 ? 18 : 0,
              ),

              child: Text(

                title,

                style: TextStyle(
                  fontFamily: "YeonSung",

                  fontSize:
                  isTablet
                      ? width * 0.02
                      : width * 0.038,

                  color: Colors.black,
                ),
              ),
            ),
          ),

          /// RIGHT TEXTFIELD
          Expanded(

            child: Padding(

              padding: EdgeInsets.only(
                top: maxLines > 1 ? 18 : 0,
              ),

              child: TextField(

                controller: controller,

                maxLines: maxLines,

                keyboardType: keyboardType,

                cursorHeight:
                isTablet
                    ? width * 0.022
                    : width * 0.040,

                style: TextStyle(

                  fontFamily: "Lato",

                  fontWeight: FontWeight.w400,

                  fontSize:
                  isTablet
                      ? width * 0.018
                      : width * 0.034,

                  letterSpacing: 0.5,

                  height: 1,
                ),

                decoration:
                const InputDecoration(

                  border: InputBorder.none,

                  isCollapsed: true,

                  contentPadding:
                  EdgeInsets.zero,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

