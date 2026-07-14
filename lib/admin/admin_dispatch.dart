import 'package:flutter/material.dart';
import 'package:food_app/admin_viewmodel/admin_orderitems.dart';
import 'package:provider/provider.dart';

class OrderDispatchScreen extends StatefulWidget {
  const OrderDispatchScreen({super.key});

  @override
  State<OrderDispatchScreen> createState() =>
      _OrderDispatchScreenState();
}

class _OrderDispatchScreenState
    extends State<OrderDispatchScreen> {

  @override
  Widget build(BuildContext context) {

    final vm =
    Provider.of<OrderViewModel>(context);

    final width =
        MediaQuery.of(context).size.width;

    final height =
        MediaQuery.of(context).size.height;

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      body: SafeArea(

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.015,
          ),

          child: Column(

            children: [

              /// HEADER
              Row(

                children: [

                  Container(

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(12),

                      boxShadow: const [

                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                        ),
                      ],
                    ),

                    child: IconButton(

                      icon: Icon(
                        Icons.arrow_back,
                        size: width * 0.055,
                      ),

                      onPressed: () {

                        Navigator.pop(context);
                      },
                    ),
                  ),

                  Expanded(

                    child: Center(

                      child: Text(

                        "Out For Delivery",

                        style: TextStyle(

                          fontFamily: "YeonSung",

                          fontSize:
                          width * 0.052,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.12),
                ],
              ),

              SizedBox(height: height * 0.02),

              /// LIST
              Expanded(

                child: vm.orders.isEmpty

                    ? Center(

                  child: Text(

                    "No Orders Yet",

                    style: TextStyle(

                      fontFamily: "YeonSung",

                      fontSize:
                      width * 0.042,
                    ),
                  ),
                )

                    : ListView.builder(

                  itemCount:
                  vm.orders.length,

                  itemBuilder:
                      (context, index) {

                    final order =
                    vm.orders[index];

                    final isDelivered =
                        order.isReceived;

                    return Container(

                      margin: EdgeInsets.only(
                        bottom:
                        height * 0.015,
                      ),

                      padding: EdgeInsets.all(
                          width * 0.03),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(20),

                        boxShadow: const [

                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 5,
                          ),
                        ],
                      ),

                      child: Row(

                        children: [

                          /// IMAGE
                          ClipRRect(

                            borderRadius:
                            BorderRadius.circular(14),

                            child: Image.network(

                              order.image,

                              width:
                              width * 0.16,

                              height:
                              width * 0.16,

                              fit: BoxFit.cover,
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
                              CrossAxisAlignment.start,

                              children: [

                                Text(

                                  order.customerName,

                                  maxLines: 1,

                                  overflow:
                                  TextOverflow.ellipsis,

                                  style: TextStyle(

                                    fontFamily:
                                    "YeonSung",

                                    fontSize:
                                    width * 0.04,
                                  ),
                                ),

                                SizedBox(
                                  height:
                                  height * 0.005,
                                ),

                                Text(

                                  "Qty : ${order.quantity}",

                                  style: TextStyle(

                                    color:
                                    Colors.grey,

                                    fontSize:
                                    width * 0.032,
                                  ),
                                ),

                                SizedBox(
                                  height:
                                  height * 0.004,
                                ),

                                Text(

                                  "₹ ${order.payment.toStringAsFixed(0)}",

                                  style: TextStyle(

                                    color:
                                    const Color(0xFF53E88B),

                                    fontWeight:
                                    FontWeight.bold,

                                    fontSize:
                                    width * 0.04,
                                  ),
                                ),

                                SizedBox(
                                  height:
                                  height * 0.005,
                                ),

                                Text(

                                  isDelivered

                                      ? "Delivered"

                                      : "Not Delivered",

                                  style: TextStyle(

                                    color:
                                    isDelivered

                                        ? const Color(0xFF53E88B)

                                        : Colors.red,

                                    fontWeight:
                                    FontWeight.w500,

                                    fontSize:
                                    width * 0.033,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// STATUS BUTTON
                          GestureDetector(

                            onTap: () {

                              vm.toggleReceived(index);
                            },

                            child: AnimatedContainer(

                              duration:
                              const Duration(
                                  milliseconds: 300),

                              width:
                              width * 0.12,

                              height:
                              width * 0.12,

                              decoration: BoxDecoration(

                                shape:
                                BoxShape.circle,

                                color:
                                isDelivered

                                    ? const Color(0xFF53E88B)

                                    : Colors.red,
                              ),

                              child: Icon(

                                isDelivered

                                    ? Icons.check

                                    : Icons.delivery_dining,

                                color: Colors.white,

                                size:
                                width * 0.06,
                              ),
                            ),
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