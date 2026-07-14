import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../View_model/product_viewmodel.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewmodel>(context);

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.018,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// BACK BUTTON
              Container(
                width: width * 0.055,
                height: width * 0.055,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFEAD1D),
                    width: 1.5,
                  ),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    color: const Color(0xFFFEAD1D),
                    size: width * 0.045,
                  ),
                ),
              ),

              SizedBox(height: height * 0.018),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      "Explore Your Favorite Food",
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w500,
                        fontFamily: "YeonSung",
                      ),
                    ),
                  ),

                  Icon(
                    Icons.notifications_none,
                    color: const Color(0xFF15BE77),
                    size: width * 0.05,
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              /// MENU TITLE + FAVORITE ICON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Menu",
                    style: TextStyle(
                      fontFamily: "YeonSung",
                      fontSize: width * 0.043,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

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
                          )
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

              SizedBox(height: height * 0.018),

              /// PRODUCT LIST
              Expanded(
                child: ListView.builder(
                  itemCount: vm.productList.length,
                  itemBuilder: (context, index) {
                    final product = vm.productList[index];

                    return Container(
                      margin: EdgeInsets.only(bottom: height * 0.014),
                      padding: EdgeInsets.all(width * 0.025),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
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

                          SizedBox(width: width * 0.035),

                          /// TITLE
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
                              ),
                            ),
                          ),

                          SizedBox(width: width * 0.02),

                          /// RIGHT SIDE (HOME-STYLE HEART)
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,

                            children: [

                              /// HEART ICON (LIKE HOME SCREEN)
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

                              SizedBox(height: height * 0.012),

                              /// PRICE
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
                                    fontWeight: FontWeight.w400,
                                    fontSize: width * 0.048,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              SizedBox(height: height * 0.012),

                              /// ADD TO CART
                              SizedBox(

                                width:
                                width *
                                    0.16,

                                height:
                                height *
                                    0.035,

                                child:GestureDetector(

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
