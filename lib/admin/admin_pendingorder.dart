import 'package:flutter/material.dart';
import 'package:food_app/admin_viewmodel/admin_pending.dart';
import 'package:provider/provider.dart';

class AdminPendingOrdersScreen
    extends StatefulWidget {

  const AdminPendingOrdersScreen({
    super.key,
  });

  @override
  State<AdminPendingOrdersScreen>
  createState() =>
      _AdminPendingOrdersScreenState();
}

class _AdminPendingOrdersScreenState
    extends State<AdminPendingOrdersScreen> {

  @override
  void initState() {

    super.initState();

    Future.microtask(() {

      Provider.of<AdminPendingModel>(

        context,

        listen: false,

      ).loadDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {

    final vm =
    Provider.of<AdminPendingModel>(context);

    final width =
        MediaQuery.of(context).size.width;

    final height =
        MediaQuery.of(context).size.height;

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      appBar: AppBar(

        backgroundColor:
        const Color(0xFFF5F5F5),

        elevation: 0,

        centerTitle: true,

        title: Text(

          "Pending Orders",

          style: TextStyle(

            fontFamily: "YeonSung",

            fontSize:
            width * 0.052,

            color: Colors.black,
          ),
        ),
      ),

      body: vm.pendingOrdersList.isEmpty

          ? Center(

        child: Text(

          "No Pending Orders",

          style: TextStyle(

            fontFamily: "YeonSung",

            fontSize:
            width * 0.04,
          ),
        ),
      )

          : ListView.builder(

        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.015,
        ),

        itemCount:
        vm.pendingOrdersList.length,

        itemBuilder:
            (context, index) {

          final order =
          vm.pendingOrdersList[index];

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

                        order.title,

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

                        "₹ ${(order.price * order.quantity).toStringAsFixed(0)}",

                        style: TextStyle(

                          color:
                          const Color(0xFF53E88B),

                          fontWeight:
                          FontWeight.bold,

                          fontSize:
                          width * 0.04,
                        ),
                      ),
                    ],
                  ),
                ),

                /// DISPATCH BUTTON
                GestureDetector(

                  onTap: () async {

                    await vm.completeOrder(
                      index,
                      context,
                    );
                  },

                  child: Container(

                    padding:
                    EdgeInsets.symmetric(

                      horizontal:
                      width * 0.04,

                      vertical:
                      height * 0.012,
                    ),

                    decoration: BoxDecoration(

                      gradient:
                      const LinearGradient(

                        colors: [

                          Color(0xFF53E88B),

                          Color(0xFF15BE77),
                        ],
                      ),

                      borderRadius:
                      BorderRadius.circular(
                          10),
                    ),

                    child: Text(

                      "Dispatch",

                      style: TextStyle(

                        color: Colors.white,

                        fontFamily:
                        "YeonSung",

                        fontSize:
                        width * 0.032,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
