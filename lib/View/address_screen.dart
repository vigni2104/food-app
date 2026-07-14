import 'package:flutter/material.dart';
import 'package:food_app/View/success_screen.dart';
import 'package:food_app/View_model/address_viewmodel.dart';
import 'package:food_app/admin_viewmodel/admin_pending.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../View_model/product_viewmodel.dart';

class AddressScreen extends StatefulWidget {
  final double totalAmount;

  const AddressScreen({
    super.key,
    required this.totalAmount,
  });

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  late double finalAmount;
  double discount = 0;


  @override
  void initState() {
    super.initState();
    finalAmount = widget.totalAmount;
  }
  void showCouponDialog() {

    final couponController =
    TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(

          title: const Text(
            "Apply Coupon",
          ),

          content: TextField(
            controller: couponController,

            decoration: const InputDecoration(
              hintText: "Enter Coupon Code",
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {

                String code =
                couponController.text
                    .trim()
                    .toUpperCase();

                setState(() {

                  if (code == "SAVE50") {
                    discount = 50;
                  }
                  else if (code == "SAVE100") {
                    discount = 100;
                  }
                  else {
                    discount = 0;
                  }

                  finalAmount =
                      widget.totalAmount -
                          discount;

                  if (finalAmount < 0) {
                    finalAmount = 0;
                  }
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(
                    content: Text(
                      discount > 0
                          ? "Coupon Applied Successfully"
                          : "Invalid Coupon",
                    ),
                  ),
                );
              },

              child: const Text(
                "Apply",
              ),
            ),
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AddressViewmodel>(context);

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.008,
          ),

          child: Column(
            children: [

              /// BACK BUTTON
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    color: const Color(0xFFFEAD1D),
                    size: width * 0.055,
                  ),
                ),
              ),

              SizedBox(height: height * 0.004),

              /// TITLE
              Text(
                "Edit",
                style: TextStyle(
                  fontFamily: "YeonSung",
                  fontSize: width * 0.07,
                  color: const Color(0xFF53E88B),
                ),
              ),

              SizedBox(height: height * 0.015),

              /// FORM AREA
              Expanded(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.start,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    buildTextField(
                      context: context,
                      title: "Name",
                      controller: vm.nameController,
                    ),

                    SizedBox(height: height * 0.012),

                    buildTextField(
                      context: context,
                      title: "Address",
                      controller:
                      vm.addressController,
                      maxLines: 4,
                      height: 140,
                    ),

                    SizedBox(height: height * 0.012),

                    buildTextField(
                      context: context,
                      title: "Phone",
                      controller: vm.phoneController,
                      keyboardType:
                      TextInputType.phone,
                    ),

                    SizedBox(height: height * 0.015),

                    /// PAYMENT BOX
                    Container(
                      height: height * 0.085,
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFFDFDFD),
                        borderRadius:
                        BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.black12,
                        ),
                      ),

                      child: Row(
                        children: [

                          Expanded(
                            child: Text(
                              "Payment Method",
                              overflow:
                              TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily:
                                "YeonSung",
                                fontSize:
                                width * 0.04,
                              ),
                            ),
                          ),

                          Image.network(
                            "https://cdn-icons-png.flaticon.com/512/2489/2489756.png",
                            height: height * 0.05,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.012),

                    /// TOTAL AMOUNT
                    GestureDetector(
                      onTap: showCouponDialog,

                      child: Container(
                        height: 75,

                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xFFFDFDFD),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.black12,
                          ),
                        ),

                        child: Row(
                          children: [

                            Expanded(
                              child: Text(
                                "Total Amount",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: "YeonSung",
                                  fontSize: width * 0.04,
                                ),
                              ),
                            ),

                            Flexible(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,

                                children: [

                                  if (discount > 0)
                                    Text(
                                      "₹${widget.totalAmount.toStringAsFixed(0)}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: width * 0.03,
                                        color: Colors.grey,
                                        decoration:
                                        TextDecoration.lineThrough,
                                      ),
                                    ),

                                  Text(
                                    "₹${finalAmount.toStringAsFixed(0)}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily: "Lato",
                                      fontSize: width * 0.045,
                                      color: const Color(0xFF53E88B),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),                  ],
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: height * 0.065,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(18),
                    ),
                    elevation: 6,
                  ),

                  onPressed: () async {

                    vm.validateFields(context);

                    final productVM =
                    Provider.of<ProductViewmodel>(
                      context,
                      listen: false,
                    );

                    final adminVM =
                    Provider.of<AdminPendingModel>(
                      context,
                      listen: false,
                    );

                    adminVM.addPendingOrders(
                      productVM.cartItems,
                    );

                    final prefs =
                    await SharedPreferences
                        .getInstance();

                    await prefs.setInt(
                      "userPendingOrders",
                      adminVM.pendingOrders,
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const OrderSuccessScreen(),
                      ),
                    );
                  },

                  child: Text(
                    "Place My Order",
                    style: TextStyle(
                      fontFamily: "YeonSung",
                      fontSize: width * 0.045,
                      color:
                      const Color(0xFF53E88B),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required BuildContext context,
    required String title,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType =
        TextInputType.text,
    double height = 80,
  }) {

    final width =
        MediaQuery.of(context).size.width;

    return Container(

      height: height,

      width: double.infinity,

      padding: EdgeInsets.symmetric(
        horizontal: width * 0.05,
      ),

      decoration: BoxDecoration(

        color: const Color(0xFFFDFDFD),

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color: Colors.black12,
        ),
      ),

      child: Row(

        crossAxisAlignment:
        maxLines > 1
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,

        children: [

          /// LEFT TITLE
          Padding(

            padding: EdgeInsets.only(
              top: maxLines > 1 ? 18 : 0,
            ),

            child: SizedBox(

              width: width * 0.22,

              child: Text(

                title,

                style: TextStyle(
                  fontFamily: "YeonSung",

                  fontSize:
                  width * 0.038,

                  color: Colors.black,
                ),
              ),
            ),
          ),

          /// RIGHT SIDE TEXTFIELD
          Expanded(

            child: Padding(

              padding: EdgeInsets.only(
                top: maxLines > 1 ? 18 : 0,
              ),

              child: TextField(

                controller: controller,

                maxLines: maxLines,

                keyboardType: keyboardType,

                cursorHeight: width * 0.045,

                style: TextStyle(

                  fontFamily: "Lato",

                  fontWeight: FontWeight.w400,

                  fontSize: width * 0.036,

                  letterSpacing: 0.5,

                  height: 1.2,

                  color: Colors.black87,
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

