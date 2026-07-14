import 'package:flutter/material.dart';
import 'package:food_app/admin_viewmodel/admin_pending.dart';
import 'package:provider/provider.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() =>
      _AdminHomeScreenState();
}

class _AdminHomeScreenState
    extends State<AdminHomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<AdminPendingModel>(
        context,
        listen: false,
      ).loadDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm =
    Provider.of<AdminPendingModel>(context);

    final size = MediaQuery
        .of(context)
        .size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.03,
            vertical: height * 0.008,
          ),

          child: Column(
            children: [

              /// HEADER
              Row(
                children: [

                  CircleAvatar(
                    radius: width * 0.043,
                    backgroundColor: Colors.white,
                    backgroundImage: const AssetImage(
                      "assets/images/splash_logo.png",
                    ),
                  ),

                  SizedBox(width: width * 0.02),

                  Text(
                    "Waves Of Food",
                    style: TextStyle(
                      fontFamily: "YeonSung",
                      fontSize: width * 0.06,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.012),

              /// DASHBOARD CARD
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.012,
                  horizontal: width * 0.025,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius:
                  BorderRadius.circular(16),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 3,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),

                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceAround,

                  children: [

                    GestureDetector(

                      onTap: () {

                        Navigator.pushNamed(
                          context,
                          "/pending",
                        );
                      },

                      child: dashboardItem(

                        icon: Icons.info_outline,

                        title: "Pending",

                        value: "${vm.pendingOrders}",

                        valueColor: Colors.black,

                        width: width,
                      ),
                    ),
                    dashboardItem(
                      icon:
                      Icons.check_circle_outline,
                      title: "Completed",
                      value:
                      "${vm.completedOrders}",
                      valueColor: Colors.orange,
                      width: width,
                    ),

                    dashboardItem(
                      icon: Icons.attach_money,
                      title: "Earning",
                      value:
                      "${vm.totalEarning.toStringAsFixed(0)}\$",
                      valueColor:
                      const Color(0xFF53E88B),
                      width: width,
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.015),

              /// GRID
              Expanded(
                child: GridView.builder(
                  physics:
                  const NeverScrollableScrollPhysics(),

                  padding: EdgeInsets.only(
                    bottom: height * 0.025,
                  ),

                  itemCount: 6,

                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,

                    crossAxisSpacing:
                    width * 0.028,

                    mainAxisSpacing:
                    height * 0.012,

                    childAspectRatio: 1.72,
                  ),

                  itemBuilder: (context, index) {
                    final items = [

                      (
                      "Add Menu",
                      Icons.add_circle_outline,
                      "/addMenu"
                      ),

                      (
                      "All Item Menu",
                      Icons.remove_red_eye_outlined,
                      "/allMenu"
                      ),

                      (
                      "Profile",
                      Icons.account_circle_outlined,
                      "/adminProfile"
                      ),

                      (
                      "Create User",
                      Icons.person_add_alt_1_outlined,
                      "/createUser"
                      ),

                      (
                      "Order Dispatch",
                      Icons.shopping_bag_outlined,
                      "/orderDispatch"
                      ),

                      (
                      "Log Out",
                      Icons.logout,
                      "/login"
                      ),
                    ];

                    final item = items[index];

                    return adminCard(
                      title: item.$1,
                      icon: item.$2,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          item.$3,
                        );
                      },
                    );
                  },
                ),
              ),

              /// FOOTER
              SizedBox(height: height * 0.01),

              Text(
                "Design By NeatRoots",
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontFamily: "YeonSung",
                  fontSize: width * 0.03,
                  color: const Color(0xFF53E88B),
                ),
              ),

              SizedBox(height: height * 0.008),
            ],
          ),
        ),
      ),
    );
  }

  /// DASHBOARD ITEM
  Widget dashboardItem({
    required IconData icon,
    required String title,
    required String value,
    required Color valueColor,
    required double width,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [

        Icon(
          icon,
          color: const Color(0xFF53E88B),
          size: width * 0.05,
        ),

        SizedBox(height: width * 0.005),

        Text(
          title,
          textAlign: TextAlign.center,

          style: TextStyle(
            fontFamily: "YeonSung",
            fontSize: width * 0.023,
            color: const Color(0xFF53E88B),
          ),
        ),

        SizedBox(height: width * 0.005),

        Text(
          value,

          style: TextStyle(
            fontFamily: "YeonSung",
            fontSize: width * 0.036,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  /// GRID CARD
  Widget adminCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final width =
        MediaQuery
            .of(context)
            .size
            .width;

    return GestureDetector(
      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          /// GRID BACKGROUND COLOR
          color: const Color(0xFFD1FF96),

          borderRadius:
          BorderRadius.circular(14),
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            /// ICON WITH GRADIENT
            ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [
                    Color(0xFF53E88B),
                    Color(0xFF15BE77),
                  ],
                ).createShader(bounds);
              },

              child: Icon(
                icon,
                color: Colors.white,
                size: width * 0.05,
              ),
            ),

            SizedBox(height: width * 0.008),

            /// TEXT WITH GRADIENT
            ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [
                    Color(0xFF53E88B),
                    Color(0xFF15BE77),
                  ],
                ).createShader(bounds);
              },

              child: Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 4,
                ),

                child: Text(
                  title,
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontFamily: "YeonSung",
                    fontSize: width * 0.021,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
