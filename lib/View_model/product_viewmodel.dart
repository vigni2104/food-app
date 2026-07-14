import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../model_data/product_model.dart';

class ProductViewmodel extends ChangeNotifier {
  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  List<ProductModel> productList = [];

  bool isLoading = false;

  ProductViewmodel() {
    products();
  }

  /// GET PRODUCTS
  Future<void> products() async {

    isLoading = true;

    notifyListeners();

    final url =
    Uri.parse(
      "https://dummyjson.com/products",
    );

    final response =
    await http.get(url);

    if (response.statusCode == 200) {

      final data =
      jsonDecode(response.body);

      productList =
          (data['products'] as List)

              .map(
                (e) =>
                ProductModel.fromJson(e),
          )

              .toList();

      /// LOAD CART
      await loadCart();

      /// LOAD FAVORITES
      await loadFavorites();
    }

    isLoading = false;

    notifyListeners();
  }

  /// INCREMENT
  void increment(ProductModel product) {

    /// OUT OF STOCK
    if(product.stock == 0) {
      return;
    }

    /// LIMIT QUANTITY TO STOCK
    if(product.quantity >= product.stock) {
      return;
    }

    product.quantity++;

    saveCart();

    notifyListeners();
  }
  /// INCREASE STOCK
  void increaseStock(ProductModel product) {

    product.stock++;

    notifyListeners();
  }

  /// DECREASE STOCK
  void decreaseStock(ProductModel product) {

    if(product.stock > 0) {

      product.stock--;
    }

    notifyListeners();
  }
  /// DECREMENT
  void decrement(ProductModel product) {

    if (product.quantity > 0) {

      product.quantity--;
    }

    saveCart();

    notifyListeners();
  }

  /// REMOVE ITEM
  void removeItem(ProductModel product) {

    product.quantity = 0;

    saveCart();

    notifyListeners();
  }

  /// CART ITEMS
  List<ProductModel> get cartItems =>

      productList
          .where(
            (item) =>
        item.quantity > 0,
      )
          .toList();

  /// TOTAL PRICE
  double get totalPrice {

    return cartItems.fold(

      0,

          (sum, item) =>

      sum +
          item.price *
              item.quantity,
    );
  }

  /// CLEAR CART
  void clearCart() {

    for (var item in productList) {

      item.quantity = 0;
    }

    saveCart();

    notifyListeners();
  }

  /// SAVE CART
  Future<void> saveCart() async {

    User? user = _auth.currentUser;

    if (user == null) return;

    List<Map<String, dynamic>> cartData =

    productList
        .where((item) => item.quantity > 0)
        .map((item) => {

      "id": item.id,
      "quantity": item.quantity,

    }).toList();

    await _firestore
        .collection("users")
        .doc(user.uid)
        .set({

      "cart": cartData,

    }, SetOptions(merge: true));
  }
  /// LOAD CART
  Future<void> loadCart() async {

    User? user = _auth.currentUser;

    if (user == null) return;

    DocumentSnapshot snapshot =

    await _firestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!snapshot.exists) return;

    Map<String, dynamic> data =
    snapshot.data()
    as Map<String, dynamic>;

    List cartData =
        data["cart"] ?? [];

    for (var cartItem in cartData) {

      int id = cartItem["id"];

      int quantity =
      cartItem["quantity"];

      int index =
      productList.indexWhere(
            (item) => item.id == id,
      );

      if (index != -1) {

        productList[index]
            .quantity = quantity;
      }
    }

    notifyListeners();
  }
  /// TOGGLE FAVORITE
  void toggleFavorite(
      ProductModel product) {

    product.isFavorite =
    !product.isFavorite;

    saveFavorites();

    notifyListeners();
  }

  /// FAVORITE ITEMS
  List<ProductModel>
  get favoriteItems =>

      productList
          .where(
            (item) =>
        item.isFavorite,
      )
          .toList();

  /// SAVE FAVORITES
  Future<void> saveFavorites() async {

    User? user = _auth.currentUser;

    if (user == null) return;

    List<int> favoriteIds =

    productList
        .where(
            (item) => item.isFavorite)
        .map(
            (item) => item.id)
        .toList();

    await _firestore
        .collection("users")
        .doc(user.uid)
        .set({

      "favorites": favoriteIds,

    }, SetOptions(merge: true));
  }
  /// LOAD FAVORITES
  Future<void> loadFavorites() async {

    User? user = _auth.currentUser;

    if (user == null) return;

    DocumentSnapshot snapshot =

    await _firestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!snapshot.exists) return;

    Map<String, dynamic> data =
    snapshot.data()
    as Map<String, dynamic>;

    List favorites =
        data["favorites"] ?? [];

    for (var item in productList) {

      item.isFavorite =
          favorites.contains(item.id);
    }

    notifyListeners();
  }
}
