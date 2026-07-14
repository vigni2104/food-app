import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model_data/product_model.dart';
import '../View_model/product_viewmodel.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final vm = Provider.of<ProductViewmodel>(context);

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          p.title,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            fontFamily: "YeonSung",
            fontSize: width * 0.05,
            color: Colors.black,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: Column(
            children: [

              /// IMAGE (TAKES FLEX SPACE)
              Expanded(
                flex: 4,
                child: Container(
                  margin: EdgeInsets.only(top: height * 0.015),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                      )
                    ],
                  ),

                  child: Stack(
                    children: [

                      /// IMAGE
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Image.network(
                            p.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      /// FAVORITE
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => vm.toggleFavorite(p),
                          child: Container(
                            padding: EdgeInsets.all(width * 0.02),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 5,
                                )
                              ],
                            ),
                            child: Icon(
                              p.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: p.isFavorite
                                  ? Colors.red
                                  : Colors.grey,
                              size: width * 0.06,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: height * 0.015),

              /// DETAILS SECTION
              Expanded(
                flex: 5,
                child: Container(
                  padding: EdgeInsets.all(width * 0.04),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// TITLE
                      Text(
                        p.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: "YeonSung",
                          fontSize: width * 0.055,
                        ),
                      ),

                      SizedBox(height: height * 0.01),

                      /// BRAND + RATING
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Brand: ${p.brand}",
                            style: TextStyle(
                              fontFamily: "YeonSung",
                              fontSize: width * 0.038,
                              color: Colors.black54,
                            ),
                          ),
                          Text(
                            "⭐ ${p.rating}",
                            style: TextStyle(
                              fontFamily: "YeonSung",
                              fontSize: width * 0.038,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.012),

                      /// DESCRIPTION (LIMITED HEIGHT)
                      Expanded(
                        child: Text(
                          p.description,
                          overflow: TextOverflow.fade,
                          style: TextStyle(
                            fontFamily: "Lato",
                            fontSize: width * 0.034,
                            height: 1.4,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.01),

                      /// PRICE
                      Center(
                        child: Text(
                          "₹ ${p.price}",
                          style: TextStyle(
                            fontFamily: "YeonSung",
                            fontSize: width * 0.06,
                            color: const Color(0xFF53E88B),
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.01),

                      /// BUTTON (COMPACT)
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: width * 0.6,
                          height: height * 0.055,
                          child: GestureDetector(
                            onTap: () {
                              vm.increment(p);
                              Navigator.pushNamed(context, "/cart");
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF53E88B),
                                    Color(0xFF15BE77),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(0, 3),
                                  )
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  "Add To Cart",
                                  style: TextStyle(
                                    fontFamily: "YeonSung",
                                    color: Colors.white,
                                    fontSize: width * 0.04,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}