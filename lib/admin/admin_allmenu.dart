import 'package:flutter/material.dart';
import 'package:food_app/View_model/product_viewmodel.dart';
import 'package:provider/provider.dart';
import '../model_data/product_model.dart';

class AllMenuScreen extends StatefulWidget {
  const AllMenuScreen({super.key});

  @override
  State<AllMenuScreen> createState() =>
      _AllMenuScreenState();
}

class _AllMenuScreenState
    extends State<AllMenuScreen> {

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

    /// FILTERED LIST
    final filteredList =
    vm.productList.where((item) {

      return item.title
          .toLowerCase()
          .contains(
        searchText.toLowerCase(),
      );
    }).toList();

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      body: SafeArea(

        child: Padding(

          padding:
          EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.015,
          ),

          child: Column(

            children: [

              /// TOP BAR
              Row(

                children: [

                  /// BACK BUTTON
                  Container(

                    width: width * 0.1,
                    height: width * 0.1,

                    decoration: BoxDecoration(

                      shape: BoxShape.circle,

                      border: Border.all(
                        color:
                        const Color(
                            0xFFFEAD1D),
                        width: 1.5,
                      ),
                    ),

                    child: IconButton(

                      padding:
                      EdgeInsets.zero,

                      icon: Icon(
                        Icons.arrow_back,

                        color:
                        const Color(
                            0xFFFEAD1D),

                        size:
                        width * 0.05,
                      ),

                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                    ),
                  ),

                  SizedBox(
                      width:
                      width * 0.03),

                  /// TITLE
                  Expanded(

                    child: Text(

                      "All Item Menu",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(

                        fontFamily:
                        "YeonSung",

                        fontSize:
                        width * 0.05,

                        fontWeight:
                        FontWeight.w400,

                        color:
                        Colors.black,
                      ),
                    ),
                  ),

                  SizedBox(
                    width:
                    width * 0.1,
                  ),
                ],
              ),

              SizedBox(
                  height:
                  height * 0.02),

              /// SEARCH BAR
              Container(

                height:
                height * 0.065,

                decoration:
                BoxDecoration(

                  color:
                  Colors.white,

                  borderRadius:
                  BorderRadius.circular(
                      16),

                  boxShadow: const [

                    BoxShadow(
                      color:
                      Colors.black12,

                      blurRadius: 6,

                      offset:
                      Offset(0, 3),
                    ),
                  ],
                ),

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
                    "Search food item",

                    hintStyle:
                    TextStyle(

                      fontSize:
                      width * 0.035,
                    ),

                    prefixIcon: Icon(

                      Icons.search,

                      color:
                      const Color(
                          0xFF15BE77),

                      size:
                      width * 0.06,
                    ),

                    suffixIcon:
                    searchText.isNotEmpty

                        ? IconButton(

                      onPressed: () {

                        searchController
                            .clear();

                        setState(() {

                          searchText =
                          "";
                        });
                      },

                      icon:
                      const Icon(
                        Icons.close,
                      ),
                    )

                        : null,

                    border:
                    InputBorder.none,

                    contentPadding:
                    EdgeInsets.symmetric(
                      vertical:
                      height * 0.018,
                    ),
                  ),
                ),
              ),

              SizedBox(
                  height:
                  height * 0.02),

              /// LOADING
              vm.isLoading

                  ? const Expanded(

                child: Center(
                  child:
                  CircularProgressIndicator(),
                ),
              )

                  : Expanded(

                child:
                filteredList.isEmpty

                    ? Center(

                  child: Text(

                    "No Items Found",

                    style: TextStyle(

                      fontSize:
                      width * 0.04,

                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),
                )

                    : ListView.builder(

                  itemCount:
                  filteredList.length,

                  itemBuilder:
                      (context, index) {

                    final ProductModel item =
                    filteredList[index];

                    return Container(

                      margin:
                      EdgeInsets.only(
                        bottom:
                        height * 0.015,
                      ),

                      padding:
                      EdgeInsets.all(
                        width * 0.025,
                      ),

                      decoration:
                      BoxDecoration(

                        color:
                        Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                            20),

                        boxShadow: const [

                          BoxShadow(
                            color:
                            Colors.black12,

                            blurRadius: 6,

                            offset:
                            Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Row(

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
                                  15),

                              color:
                              Colors.grey
                                  .shade100,
                            ),

                            child:
                            ClipRRect(

                              borderRadius:
                              BorderRadius.circular(
                                  15),

                              child:
                              Image.network(

                                item.image,

                                fit: BoxFit
                                    .cover,
                              ),
                            ),
                          ),

                          SizedBox(
                              width:
                              width *
                                  0.035),

                          /// TITLE + PRICE
                          Expanded(

                            child:
                            Column(

                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Text(

                                  item.title,

                                  maxLines:
                                  2,

                                  overflow:
                                  TextOverflow
                                      .ellipsis,

                                  style:
                                  TextStyle(

                                    fontFamily:
                                    "YeonSung",

                                    fontWeight:
                                    FontWeight
                                        .w400,

                                    fontSize:
                                    width *
                                        0.034,
                                  ),
                                ),

                                SizedBox(
                                  height:
                                  height *
                                      0.006,
                                ),

                                if(item.stock == 0)

                                  Text(

                                    "Out Of Stock",

                                    style:
                                    TextStyle(

                                      color:
                                      Colors.red,

                                      fontWeight:
                                      FontWeight.bold,

                                      fontSize:
                                      width *
                                          0.028,
                                    ),
                                  ),

                                SizedBox(
                                  height:
                                  height *
                                      0.004,
                                ),

                                /// PRICE
                                ShaderMask(

                                  shaderCallback:
                                      (bounds) {

                                    return const LinearGradient(

                                      colors: [

                                        Color(
                                            0xFF53E88B),

                                        Color(
                                            0xFF15BE77),
                                      ],
                                    ).createShader(
                                        bounds);
                                  },

                                  child:
                                  Text(

                                    "\$${item.price}",

                                    style:
                                    TextStyle(

                                      color:
                                      Colors.white,

                                      fontSize:
                                      width *
                                          0.04,

                                      fontWeight:
                                      FontWeight.bold,

                                      fontFamily:
                                      "Lato",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// RIGHT CONTROLS
                          Column(

                            children: [

                              /// STOCK CONTROLS
                              Row(

                                children: [

                                  /// MINUS STOCK
                                  GestureDetector(

                                    onTap: () =>
                                        vm.decreaseStock(
                                          item,
                                        ),

                                    child:
                                    Container(

                                      width:
                                      width *
                                          0.07,

                                      height:
                                      width *
                                          0.07,

                                      decoration:
                                      BoxDecoration(

                                        color:
                                        const Color(
                                          0xFF53E88B,
                                        ).withOpacity(
                                          0.2,
                                        ),

                                        borderRadius:
                                        BorderRadius.circular(
                                            6),
                                      ),

                                      child:
                                      Icon(

                                        Icons
                                            .remove,

                                        size:
                                        width *
                                            0.04,

                                        color:
                                        const Color(
                                            0xFF15BE77),
                                      ),
                                    ),
                                  ),

                                  SizedBox(
                                      width:
                                      width *
                                          0.015),

                                  /// STOCK VALUE
                                  Column(

                                    children: [

                                      Text(

                                        "${item.stock}",

                                        style:
                                        TextStyle(

                                          fontSize:
                                          width *
                                              0.035,

                                          fontWeight:
                                          FontWeight
                                              .w600,
                                        ),
                                      ),

                                      Text(

                                        "Stock",

                                        style:
                                        TextStyle(

                                          fontSize:
                                          width *
                                              0.022,

                                          color:
                                          Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                      width:
                                      width *
                                          0.015),

                                  /// PLUS STOCK
                                  GestureDetector(

                                    onTap: () =>
                                        vm.increaseStock(
                                          item,
                                        ),

                                    child:
                                    Container(

                                      width:
                                      width *
                                          0.07,

                                      height:
                                      width *
                                          0.07,

                                      decoration:
                                      const BoxDecoration(

                                        gradient:
                                        LinearGradient(

                                          colors: [

                                            Color(
                                              0xFF53E88B,
                                            ),

                                            Color(
                                              0xFF15BE77,
                                            ),
                                          ],
                                        ),

                                        borderRadius:
                                        BorderRadius.all(
                                          Radius.circular(
                                              6),
                                        ),
                                      ),

                                      child:
                                      Icon(

                                        Icons.add,

                                        size:
                                        width *
                                            0.04,

                                        color:
                                        Colors
                                            .white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(
                                  height:
                                  height *
                                      0.012),

                              /// DELETE PRODUCT
                              GestureDetector(

                                onTap: () {

                                  vm.productList
                                      .remove(item);

                                  vm.notifyListeners();
                                },

                                child:
                                Container(

                                  width:
                                  width * 0.075,

                                  height:
                                  width * 0.075,

                                  decoration:
                                  const BoxDecoration(

                                    gradient:
                                    LinearGradient(

                                      colors: [

                                        Color(
                                          0xFF53E88B,
                                        ),

                                        Color(
                                          0xFF15BE77,
                                        ),
                                      ],
                                    ),

                                    borderRadius:
                                    BorderRadius.all(
                                      Radius.circular(
                                          8),
                                    ),
                                  ),

                                  child: Icon(

                                    Icons
                                        .delete_outline,

                                    size:
                                    width * 0.045,

                                    color:
                                    Colors.white,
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