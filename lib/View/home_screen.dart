import 'package:flutter/material.dart';
import 'package:food_app/View/foodmenudetail_screen.dart';
import 'package:provider/provider.dart';
import 'package:food_app/View/banner_slider.dart';

import '../View_model/product_viewmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ProductViewmodel>(
        context,
        listen: false,
      ).products();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final vm = Provider.of<ProductViewmodel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 8,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        selectedFontSize: width * 0.023,
        unselectedFontSize: 0,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        iconSize: width * 0.05,

        onTap: (index) {
          setState(() => currentIndex = index);

          if (index == 0) Navigator.pushNamed(context, "/home");
          if (index == 1) Navigator.pushNamed(context, "/cart");
          if (index == 2) Navigator.pushNamed(context, "/search");
          if (index == 3) Navigator.pushNamed(context, "/history");
          if (index == 4) Navigator.pushNamed(context, "/profile");
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_outlined),
            activeIcon: Icon(Icons.list),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),

      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.045),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.015),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      "Explore Your Favorite Food",
                      style: TextStyle(
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.w500,
                        fontFamily: "YeonSung",
                      ),
                    ),
                  ),
                  Icon(
                    Icons.notifications_none_outlined,
                    color: const Color(0xFF53E88B),
                    size: width * 0.05,
                  ),
                ],
              ),

              SizedBox(height: height * 0.018),

              const BannerSlider(),

              SizedBox(height: height * 0.018),

              /// POPULAR HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular",
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w400,
                      fontFamily: "YeonSung",
                    ),
                  ),

                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, "/favorite");
                        },
                        child: Container(
                          padding: EdgeInsets.all(width * 0.018),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: width * 0.04,
                          ),
                        ),
                      ),

                      SizedBox(width: width * 0.02),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          elevation: 2,
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, "/menu");
                        },
                        child: Text(
                          "View Menu",
                          style: TextStyle(
                            color: const Color(0xFF15BE77),
                            fontSize: width * 0.03,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: height * 0.015),

              /// PRODUCT LIST
              Expanded(
                child: ListView.builder(
                  itemCount: vm.productList.length,
                  itemBuilder: (context, index) {
                    final product = vm.productList[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        );
                      },

                      child: Container(
                        margin: EdgeInsets.only(bottom: height * 0.014),
                        padding: EdgeInsets.all(width * 0.03),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            /// IMAGE
                            Container(
                              width: width * 0.16,
                              height: width * 0.16,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.grey.shade100,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.network(
                                  product.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            SizedBox(width: width * 0.03),

                            /// TITLE (FIXED LIKE MENU SCREEN STYLE)
                            Expanded(
                              child: Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontFamily: "YeonSung",
                                  fontWeight: FontWeight.w400,
                                  fontSize: width * 0.034,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            SizedBox(width: width * 0.025),

                            /// RIGHT SECTION
                            SizedBox(
                              height: height * 0.13,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      vm.toggleFavorite(product);
                                    },
                                    child: Icon(
                                      product.isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: product.isFavorite
                                          ? Colors.red
                                          : Colors.grey,
                                      size: width * 0.045,
                                    ),
                                  ),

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
                                    child: Text(
                                      "\$${product.price}",
                                      style: TextStyle(
                                        fontFamily: "Lato",
                                        fontSize: width * 0.048,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),

                                  GestureDetector(

                                    onTap: product.stock == 0
                                        ? null
                                        : () {

                                      vm.increment(product);

                                      Navigator.pushNamed(
                                        context,
                                        "/cart",
                                      );
                                    },

                                    child: Container(

                                      width: width * 0.16,
                                      height: height * 0.035,

                                      alignment: Alignment.center,

                                      decoration: BoxDecoration(

                                        gradient: LinearGradient(

                                          colors: product.stock == 0

                                              ? [
                                            Colors.grey,
                                            Colors.grey,
                                          ]

                                              : [
                                            const Color(0xFF53E88B),
                                            const Color(0xFF15BE77),
                                          ],
                                        ),

                                        borderRadius:
                                        BorderRadius.circular(3),
                                      ),

                                      child: Text(

                                        product.stock == 0
                                            ? "Out Of Stock"
                                            : "Add To Cart",

                                        style: TextStyle(

                                          fontSize: width * 0.018,

                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
