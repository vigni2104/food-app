import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../View_model/product_viewmodel.dart';
import 'foodmenudetail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {

  int currentIndex = 2;

  final TextEditingController
  searchController =
  TextEditingController();

  String searchText = "";

  @override
  Widget build(BuildContext context) {

    final vm =
    Provider.of<ProductViewmodel>(context);

    final size =
        MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    /// FILTERED PRODUCTS
    final filteredProducts =
    vm.productList.where((product) {

      return product.title
          .toLowerCase()
          .contains(
        searchText.toLowerCase(),
      );
    }).toList();

    return Scaffold(

      backgroundColor:
      const Color(0xFFF7F7F7),

      bottomNavigationBar:
      BottomNavigationBar(

        currentIndex: currentIndex,

        type:
        BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        elevation: 8,

        selectedItemColor:
        Colors.black,

        unselectedItemColor:
        Colors.black,

        selectedFontSize:
        width * 0.022,

        unselectedFontSize: 0,

        showSelectedLabels: true,

        showUnselectedLabels: false,

        iconSize: width * 0.05,

        onTap: (index) {

          setState(() {
            currentIndex = index;
          });

          if (index == 0) {
            Navigator.pushNamed(
                context,
                "/home");
          }

          if (index == 1) {
            Navigator.pushNamed(
                context,
                "/cart");
          }

          if (index == 2) {
            Navigator.pushNamed(
                context,
                "/search");
          }

          if (index == 3) {
            Navigator.pushNamed(
                context,
                "/history");
          }

          if (index == 4) {
            Navigator.pushNamed(
                context,
                "/profile");
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon:
            Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(
                Icons.shopping_cart_outlined),
            activeIcon:
            Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.search_outlined),
            activeIcon:
            Icon(Icons.search),
            label: "Search",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.list_outlined),
            activeIcon: Icon(Icons.list),
            label: "History",
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.person_outline),
            activeIcon:
            Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),

      body: vm.isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : SafeArea(

        child: Padding(

          padding:
          EdgeInsets.symmetric(
            horizontal:
            width * 0.05,
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              SizedBox(
                  height:
                  height * 0.018),

              /// TITLE
              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

                children: [

                  Expanded(

                    child: Text(
                      "Explore Your Favorite Food",

                      style:
                      TextStyle(
                        fontSize:
                        width * 0.045,

                        fontWeight:
                        FontWeight.w500,

                        fontFamily:
                        "YeonSung",
                      ),
                    ),
                  ),

                  Icon(
                    Icons
                        .notifications_none_outlined,

                    color:
                    const Color(
                        0xFF53E88B),

                    size:
                    width * 0.05,
                  ),
                ],
              ),

              SizedBox(
                  height:
                  height * 0.018),

              /// SEARCH BOX
              Container(

                height:
                height * 0.062,

                padding:
                EdgeInsets.symmetric(
                  horizontal:
                  width * 0.04,
                ),

                decoration:
                BoxDecoration(

                  color:
                  const Color(
                      0xFFEFF5EF),

                  borderRadius:
                  BorderRadius.circular(
                      16),
                ),

                child: Row(

                  children: [

                    Icon(
                      Icons.search,

                      size:
                      width * 0.055,
                    ),

                    SizedBox(
                        width:
                        width * 0.03),

                    Expanded(

                      child: TextField(

                        controller:
                        searchController,

                        onChanged: (value) {

                          setState(() {

                            searchText =
                                value;
                          });
                        },

                        decoration:
                        InputDecoration(

                          hintText:
                          "What do you want to order?",

                          hintStyle:
                          TextStyle(
                            color:
                            Colors.grey,

                            fontSize:
                            width *
                                0.034,
                          ),

                          border:
                          InputBorder.none,

                          suffixIcon:
                          searchText
                              .isNotEmpty

                              ? IconButton(

                            onPressed:
                                () {

                              searchController
                                  .clear();

                              setState(() {

                                searchText =
                                "";
                              });
                            },

                            icon:
                            const Icon(
                              Icons
                                  .close,
                            ),
                          )

                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                  height:
                  height * 0.018),

              /// MENU + FAVORITE ICON
              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

                children: [

                  Text(
                    "Menu",

                    style: TextStyle(
                      fontFamily:
                      "YeonSung",

                      fontSize:
                      width * 0.043,
                    ),
                  ),

                  GestureDetector(

                    onTap: () {

                      Navigator.pushNamed(
                        context,
                        "/favorite",
                      );
                    },

                    child: Container(

                      padding:
                      EdgeInsets.all(
                          width * 0.018),

                      decoration:
                      BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                            8),

                        boxShadow: const [

                          BoxShadow(
                            color:
                            Colors.black12,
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
                ],
              ),

              SizedBox(
                  height:
                  height * 0.018),

              /// PRODUCT LIST
              Expanded(

                child:
                filteredProducts.isEmpty

                    ? const Center(

                  child: Text(
                    "No Food Found",

                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),
                )

                    : ListView.builder(

                  itemCount:
                  filteredProducts
                      .length,

                  itemBuilder:
                      (context, index) {

                    final product =
                    filteredProducts[
                    index];

                    return GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(
                            builder:
                                (_) =>
                                ProductDetailScreen(
                                  product:
                                  product,
                                ),
                          ),
                        );
                      },

                      child:
                      Container(

                        margin:
                        EdgeInsets.only(
                          bottom:
                          height *
                              0.014,
                        ),

                        padding:
                        EdgeInsets.all(
                            width *
                                0.025),

                        decoration:
                        BoxDecoration(

                          color:
                          Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),

                        child: Row(

                          crossAxisAlignment:
                          CrossAxisAlignment.center,

                          children: [

                            /// IMAGE
                            Container(
                              width: width * 0.15,
                              height: width * 0.15,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.grey.shade100,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  product.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(
                                width:
                                width *
                                    0.035),

                            /// TITLE
                            Expanded(
                              child: Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontFamily: "YeonSung",
                                  fontSize: width * 0.034,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            SizedBox(
                                width:
                                width *
                                    0.025),

                            /// RIGHT SIDE
                            Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.end,

                              mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,

                              children: [

                                /// FAVORITE ICON
                                GestureDetector(

                                  onTap: () {

                                    vm.toggleFavorite(
                                        product);
                                  },

                                  child: Icon(

                                    product.isFavorite

                                        ? Icons.favorite

                                        : Icons.favorite_border,

                                    color:
                                    product.isFavorite

                                        ? Colors.red

                                        : Colors.grey,

                                    size:
                                    width * 0.045,
                                  ),
                                ),

                                SizedBox(
                                  height:
                                  height * 0.012,
                                ),

                                /// PRICE
                                ShaderMask(

                                  shaderCallback:
                                      (bounds) {

                                    return const LinearGradient(

                                      begin:
                                      Alignment
                                          .topCenter,

                                      end:
                                      Alignment
                                          .bottomCenter,

                                      colors: [

                                        Color(
                                            0xFF53E88B),

                                        Color(
                                            0xFF15BE77),
                                      ],
                                    ).createShader(
                                        bounds);
                                  },

                                  child: Text(

                                    "\$${product.price}",

                                    style:
                                    TextStyle(

                                      fontFamily:
                                      "Lato",

                                      fontWeight:
                                      FontWeight
                                          .w400,

                                      fontSize:
                                      width *
                                          0.048,

                                      color:
                                      Colors
                                          .white,
                                    ),
                                  ),
                                ),

                                SizedBox(
                                    height:
                                    height *
                                        0.012),

                                /// ADD TO CART
                                SizedBox(

                                  width:
                                  width *
                                      0.16,

                                  height:
                                  height *
                                      0.035,

                                  child:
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
                                  ),
                                ),
                              ],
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
