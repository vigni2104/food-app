import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../View_model/product_viewmodel.dart';
import 'search_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewmodel>(context);
    final cartItems = vm.cartItems;

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final isTablet = width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.015,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Explore Your Favorite Food",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: "YeonSung",
                        fontSize: isTablet ? width * 0.026 : width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  Icon(
                    Icons.notifications_none_outlined,
                    color: const Color(0xFF53E88B),
                    size: isTablet ? 20 : 22,
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              Text(
                "Recent buy",
                style: TextStyle(
                  fontFamily: "YeonSung",
                  fontSize: isTablet ? width * 0.026 : width * 0.04,
                ),
              ),

              SizedBox(height: height * 0.01),

              if (cartItems.isNotEmpty)
                buildFoodCard(
                  context: context,
                  image: cartItems.last.image,
                  title: cartItems.last.title,
                  price: "₹ ${cartItems.last.price}",
                  width: width,
                  height: height,
                  isTablet: isTablet,
                  isRecent: true,
                ),

              SizedBox(height: height * 0.015),

              Text(
                "Previously buy",
                style: TextStyle(
                  fontFamily: "YeonSung",
                  fontSize: isTablet ? width * 0.026 : width * 0.04,
                ),
              ),

              SizedBox(height: height * 0.01),

              Expanded(
                child: cartItems.isEmpty
                    ? Center(
                  child: Text(
                    "No Orders Yet",
                    style: TextStyle(
                      fontSize: isTablet ? 14 : 16,
                    ),
                  ),
                )
                    : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: height * 0.012,
                      ),
                      child: buildFoodCard(
                        context: context,
                        image: item.image,
                        title: item.title,
                        price: "₹ ${item.price}",
                        width: width,
                        height: height,
                        isTablet: isTablet,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedFontSize: isTablet ? 10 : 12,
        iconSize: isTablet ? 20 : 24,

        onTap: (index) {
          if (index == 0) Navigator.pushNamed(context, "/home");
          if (index == 1) Navigator.pushNamed(context, "/cart");
          if (index == 2) Navigator.pushNamed(context, "/search");
          if (index == 3) Navigator.pushNamed(context, "/history");
          if (index == 4) Navigator.pushNamed(context, "/profile");
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping_outlined), label: "Delivery"),
          BottomNavigationBarItem(icon: Icon(Icons.list_outlined), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }

  static Widget buildFoodCard({
    required BuildContext context,
    required String image,
    required String title,
    required String price,
    required double width,
    required double height,
    required bool isTablet,
    bool isRecent = false,
  }) {
    return Container(
      height: isTablet ? height * 0.11 : height * 0.115,
      padding: EdgeInsets.all(width * 0.025),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              image,
              width: isTablet ? 50 : 55,
              height: isTablet ? 50 : 55,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: width * 0.025),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: "YeonSung",
                    fontSize: isTablet ? 14 : 16,
                  ),
                ),

                Text(
                  price,
                  style: TextStyle(
                    color: const Color(0xFF53E88B),
                    fontSize: isTablet ? 12 : 14,
                  ),
                ),
              ],
            ),
          ),

          isRecent
              ? Container(
            height: 14,
            width: 14,
            decoration: const BoxDecoration(
              color: Color(0xFF53E88B),
              shape: BoxShape.circle,
            ),
          )
              : GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SearchScreen(),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: height * 0.008,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF53E88B),
                    Color(0xFF15BE77),
                  ],
                ),
              ),
              child: const Text(
                "Buy Again",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}