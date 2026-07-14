import 'package:flutter/material.dart';

class OrderModel {

  final String customerName;

  final double payment;

  final String image;

  final int quantity;

  bool isReceived;

  OrderModel({

    required this.customerName,

    required this.payment,

    required this.image,

    required this.quantity,

    this.isReceived = false,
  });
}

class OrderItem {

  final String title;

  final String image;

  final double price;

  final int quantity;

  OrderItem({

    required this.title,

    required this.image,

    required this.price,

    required this.quantity,
  });
}
