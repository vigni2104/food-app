import 'package:flutter/material.dart';
import 'package:food_app/View/address_screen.dart';
import 'package:provider/provider.dart';

import '../View_model/product_viewmodel.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() =>
      _CartScreenState();
}

class _CartScreenState
    extends State<CartScreen> {

  int currentIndex = 1;

  @override
  Widget build(BuildContext context) {

    final size =
        MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    final vm =
    Provider.of<ProductViewmodel>(
      context,
    );

    final cart = vm.cartItems;

    return Scaffold(

      backgroundColor:
      const Color(0xFFF7F7F7),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: width * 0.045,
          ),

          child: Column(
            children: [

              SizedBox(
                height: height * 0.018,
              ),

              /// HEADER
              Row(
                children: [

                  Expanded(
                    child: Text(

                      "Explore Your Favorite Food",

                      maxLines: 1,

                      overflow:
                      TextOverflow.ellipsis,

                      style: TextStyle(

                        fontSize:
                        (width * 0.045)
                            .clamp(18.0, 24.0),

                        fontFamily:
                        "YeonSung",

                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  ),

                  Icon(

                    Icons
                        .notifications_none_outlined,

                    color:
                    const Color(0xFF53E88B),

                    size:
                    (width * 0.065)
                        .clamp(22.0, 30.0),
                  ),
                ],
              ),

              SizedBox(
                height: height * 0.018,
              ),

              /// CART TITLE
              Text(

                "Cart",

                style: TextStyle(

                  fontSize:
                  (width * 0.05)
                      .clamp(20.0, 28.0),

                  fontFamily:
                  "YeonSung",

                  fontWeight:
                  FontWeight.w400,
                ),
              ),

              SizedBox(
                height: height * 0.015,
              ),

              /// CART LIST
              Expanded(

                child: cart.isEmpty

                    ? Center(

                  child: Text(

                    "Cart is Empty",

                    style: TextStyle(

                      fontSize:
                      (width * 0.04)
                          .clamp(14.0, 18.0),

                      fontFamily:
                      "YeonSung",
                    ),
                  ),
                )

                    : ListView.builder(

                  itemCount: cart.length,

                  itemBuilder:
                      (context, index) {

                    final item =
                    cart[index];

                    return Dismissible(

                      key: Key(
                        item.title + index.toString(),
                      ),

                      direction:
                      DismissDirection
                          .endToStart,

                      background: Container(

                        margin: EdgeInsets.only(
                          bottom:
                          height * 0.015,
                        ),

                        padding:
                        EdgeInsets.symmetric(
                          horizontal:
                          width * 0.05,
                        ),

                        alignment:
                        Alignment.centerRight,

                        decoration:
                        BoxDecoration(

                          color: Colors.red,

                          borderRadius:
                          BorderRadius.circular(
                              16),
                        ),

                        child: Icon(

                          Icons.delete,

                          color: Colors.white,

                          size:
                          width * 0.08,
                        ),
                      ),

                      onDismissed:
                          (direction) {

                        vm.removeItem(item);

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(

                          SnackBar(
                            content: Text(
                              "${item.title} removed",
                            ),
                          ),
                        );
                      },

                      child: Container(

                        margin: EdgeInsets.only(
                          bottom:
                          height * 0.015,
                        ),

                        padding: EdgeInsets.all(
                          width * 0.025,
                        ),

                        decoration:
                        BoxDecoration(

                          color: Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                              16),

                          boxShadow: const [

                            BoxShadow(
                              color:
                              Colors.black12,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Row(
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
                                  item.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            SizedBox(
                              width:
                              width * 0.03,
                            ),

                            /// DETAILS
                            Expanded(

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                                children: [

                                  Text(

                                    item.title,

                                    maxLines: 2,

                                    overflow:
                                    TextOverflow
                                        .ellipsis,

                                    style:
                                    TextStyle(

                                      fontSize:
                                      (width *
                                          0.036)
                                          .clamp(
                                          13.0,
                                          17.0),

                                      fontWeight:
                                      FontWeight
                                          .w400,

                                      fontFamily:
                                      "YeonSung",
                                    ),
                                  ),

                                  SizedBox(
                                    height:
                                    height *
                                        0.006,
                                  ),

                                  Text(

                                    "\$ ${(item.price * item.quantity).toStringAsFixed(2)}",

                                    style:
                                    TextStyle(

                                      color: const Color(
                                          0xFF53E88B),

                                      fontSize:
                                      (width *
                                          0.035)
                                          .clamp(
                                          13.0,
                                          16.0),

                                      fontWeight:
                                      FontWeight
                                          .w600,

                                      fontFamily:
                                      "Lato",
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(
                              width:
                              width * 0.01,
                            ),

                            /// QUANTITY CONTROLS
                            Row(
                              children: [

                                quantityButton(

                                  icon:
                                  Icons.remove,

                                  width: width,

                                  onTap: () {
                                    vm.decrement(
                                        item);
                                  },
                                ),

                                Padding(

                                  padding:
                                  EdgeInsets.symmetric(
                                    horizontal:
                                    width *
                                        0.015,
                                  ),

                                  child: Text(

                                    "${item.quantity}",

                                    style:
                                    TextStyle(

                                      fontSize:
                                      (width *
                                          0.04)
                                          .clamp(
                                          14.0,
                                          18.0),

                                      fontWeight:
                                      FontWeight
                                          .w600,
                                    ),
                                  ),
                                ),

                                quantityButton(

                                  icon: Icons.add,

                                  width: width,

                                  onTap: () {
                                    vm.increment(
                                        item);
                                  },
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

              /// PROCEED BUTTON
              Container(

                margin: EdgeInsets.only(
                  bottom: height * 0.012,
                  top: height * 0.008,
                ),

                width: double.infinity,

                height:
                (height * 0.068)
                    .clamp(45.0, 55.0),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(16),

                  boxShadow: const [

                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                    ),
                  ],
                ),

                child: TextButton(

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) =>
                            AddressScreen(
                              totalAmount:
                              vm.totalPrice,
                            ),
                      ),
                    );
                  },

                  child: Text(

                    "Proceed",

                    style: TextStyle(

                      color:
                      const Color(0xFF53E88B),

                      fontSize:
                      (width * 0.04)
                          .clamp(14.0, 18.0),

                      fontWeight:
                      FontWeight.w600,

                      fontFamily:
                      "Lato",
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
      BottomNavigationBar(

        currentIndex: currentIndex,

        type:
        BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        elevation: 8,

        selectedItemColor: Colors.black,

        unselectedItemColor:
        Colors.black,

        selectedFontSize:
        (width * 0.028)
            .clamp(10.0, 13.0),

        unselectedFontSize: 0,

        showSelectedLabels: true,

        showUnselectedLabels: false,

        iconSize:
        (width * 0.06)
            .clamp(22.0, 28.0),

        onTap: (index) {

          setState(() {
            currentIndex = index;
          });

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
              "/delivery",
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
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.shopping_cart_outlined),
            activeIcon:
            Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.fire_truck_outlined),
            activeIcon:
            Icon(Icons.fire_truck),
            label: "Delivery",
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
    );
  }

  Widget quantityButton({

    required IconData icon,

    required double width,

    required VoidCallback onTap,

  }) {

    final size =
    (width * 0.07)
        .clamp(26.0, 32.0);

    return InkWell(

      onTap: onTap,

      borderRadius:
      BorderRadius.circular(6),

      child: Container(

        width: size,
        height: size,

        decoration: BoxDecoration(

          color:
          const Color(0xFF53E88B),

          borderRadius:
          BorderRadius.circular(6),
        ),

        child: Icon(

          icon,

          color: Colors.white,

          size: size * 0.55,
        ),
      ),
    );
  }
}
