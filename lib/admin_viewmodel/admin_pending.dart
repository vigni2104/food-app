import 'package:flutter/material.dart';
import 'package:food_app/admin_model/admin_modeldata.dart';
import 'package:food_app/admin_viewmodel/admin_orderitems.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AdminPendingModel extends ChangeNotifier {

  /// DASHBOARD VALUES
  int pendingOrders = 0;

  int completedOrders = 0;

  double totalEarning = 0;

  /// PENDING ORDER LIST
  final List<OrderItem> pendingOrdersList = [];

  /// LOAD DASHBOARD
  Future<void> loadDashboardData() async {

    final prefs =
    await SharedPreferences.getInstance();

    pendingOrders =
        prefs.getInt("userPendingOrders") ?? 0;

    completedOrders =
        prefs.getInt("adminCompletedOrders") ?? 0;

    totalEarning =
        completedOrders * 100;

    notifyListeners();
  }

  /// ADD PENDING ORDERS
  void addPendingOrders(
      List cartItems,
      ) {

    for (var item in cartItems) {

      pendingOrdersList.add(

        OrderItem(

          title: item.title,

          image: item.image,

          price:
          item.price.toDouble(),

          quantity:
          item.quantity,
        ),
      );
    }

    pendingOrders =
        pendingOrdersList.length;

    notifyListeners();
  }

  /// DISPATCH ORDER
  Future<void> completeOrder(
      int index,
      BuildContext context,
      ) async {

    if (pendingOrdersList.isNotEmpty) {

      final item =
      pendingOrdersList[index];

      /// ORDER VIEWMODEL
      final orderVM =
      Provider.of<OrderViewModel>(

        context,

        listen: false,
      );

      /// ADD TO DISPATCH SCREEN
      orderVM.addOrder(

        OrderModel(

          customerName:
          item.title,

          payment:
          item.price *
              item.quantity,

          image:
          item.image,

          quantity:
          item.quantity,
        ),
      );

      /// TOTAL EARNING
      totalEarning +=
          item.price *
              item.quantity;

      /// REMOVE FROM PENDING
      pendingOrdersList.removeAt(index);

      pendingOrders--;

      completedOrders++;

      notifyListeners();
    }

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setInt(
      "userPendingOrders",
      pendingOrders,
    );

    await prefs.setInt(
      "adminCompletedOrders",
      completedOrders,
    );
  }
}
