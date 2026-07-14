import 'package:flutter/material.dart';
import 'package:food_app/admin_model/admin_modeldata.dart';


class OrderViewModel extends ChangeNotifier {

  List<OrderModel> orders = [];

  /// ADD ORDER
  void addOrder(OrderModel order) {

    orders.add(order);

    notifyListeners();
  }

  /// TOGGLE RECEIVED
  void toggleReceived(int index) {

    orders[index].isReceived =
    !orders[index].isReceived;

    notifyListeners();
  }
}
