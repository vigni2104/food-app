import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../View_model/product_viewmodel.dart';
import 'foodmenudetail_screen.dart';

class FavoriteScreen extends StatelessWidget {

  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final vm =
    Provider.of<ProductViewmodel>(context);

    final favorites =
        vm.favoriteItems;

    final size =
        MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Scaffold(

      backgroundColor:
      const Color(0xFFF7F7F7),

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        centerTitle: true,

        title: Text(

          "Favorite Items",

          style: TextStyle(

            fontFamily: "YeonSung",

            fontSize: width * 0.05,

            color: Colors.black,
          ),
        ),
      ),

      body: favorites.isEmpty

          ? Center(

        child: Text(

          "No Favorite Items",

          style: TextStyle(

            fontFamily: "YeonSung",

            fontSize: width * 0.045,
          ),
        ),
      )

          : Padding(

        padding:
        EdgeInsets.symmetric(
          horizontal: width * 0.045,
        ),

        child: ListView.builder(

          itemCount:
          favorites.length,

          itemBuilder:
              (context, index) {

            final product =
            favorites[index];

            return GestureDetector(

              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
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
                  height * 0.014,
                ),

                padding:
                EdgeInsets.all(
                    width * 0.03),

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

                      width:
                      width * 0.16,

                      height:
                      width * 0.16,

                      decoration:
                      BoxDecoration(

                        borderRadius:
                        BorderRadius.circular(
                            14),

                        color:
                        Colors.grey
                            .shade100,
                      ),

                      child:
                      ClipRRect(

                        borderRadius:
                        BorderRadius.circular(
                            14),

                        child:
                        Image.network(

                          product.image,

                          fit:
                          BoxFit.cover,
                        ),
                      ),
                    ),

                    SizedBox(
                      width:
                      width * 0.03,
                    ),

                    /// CENTER TITLE
                    Expanded(

                      child: Center(

                        child: Text(

                          product.title,

                          textAlign:
                          TextAlign.center,

                          maxLines: 2,

                          overflow:
                          TextOverflow
                              .ellipsis,

                          style:
                          TextStyle(

                            fontFamily:
                            "YeonSung",

                            fontWeight:
                            FontWeight.w400,

                            fontSize:
                            width * 0.033,

                            color:
                            Colors.black,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      width:
                      width * 0.025,
                    ),

                    /// RIGHT SECTION
                    SizedBox(

                      height:
                      height * 0.10,

                      child: Column(

                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                        crossAxisAlignment:
                        CrossAxisAlignment.end,

                        children: [

                          /// PRICE
                          ShaderMask(

                            shaderCallback:
                                (bounds) {

                              return const LinearGradient(

                                begin:
                                Alignment.topCenter,

                                end:
                                Alignment.bottomCenter,

                                colors: [

                                  Color(0xFF53E88B),

                                  Color(0xFF15BE77),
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
                                FontWeight.w400,

                                fontSize:
                                width * 0.048,

                                color:
                                Colors.white,
                              ),
                            ),
                          ),

                          /// ADD TO CART
                          SizedBox(

                            width:
                            width * 0.16,

                            height:
                            height * 0.035,

                            child:
                            GestureDetector(

                              onTap: () {

                                vm.increment(
                                    product);

                                Navigator.pushNamed(
                                  context,
                                  "/cart",
                                );
                              },

                              child:
                              Container(

                                alignment:
                                Alignment.center,

                                decoration:
                                BoxDecoration(

                                  gradient:
                                  const LinearGradient(

                                    colors: [

                                      Color(0xFF53E88B),

                                      Color(0xFF15BE77),
                                    ],
                                  ),

                                  borderRadius:
                                  BorderRadius.circular(
                                      3),
                                ),

                                child: Text(

                                  "Add To Cart",

                                  style:
                                  TextStyle(

                                    fontFamily:
                                    "Lato",

                                    fontWeight:
                                    FontWeight.w400,

                                    fontSize:
                                    width * 0.018,

                                    color:
                                    Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}