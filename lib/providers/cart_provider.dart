// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:smk_product_app/models/cart.dart';
import 'package:smk_product_app/providers/product_provider.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, Cart> _items = {};
  final Map<String, Cart> _productMap = {};

  List<Cart> get items => _items.values.toList();

  int get totalqty => _items.values.fold(0, (sum, item) => sum + item.quantity);

  int totalPrice(ProductProvider productProvider) {
    print("Calculating total price..."); //
    return _items.values.fold(0, (sum, cartItem) {
      //
      final product = productProvider.getById(cartItem.productId);
      print("gampanggggggggggggggggggggggggggggggggggggggggggggg");

      ///
      if (product == null) return sum; //
      return sum + (product.price * cartItem.quantity); //
    });
  }

  void addItem(String productId) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingCart) => Cart(
          productId: existingCart.productId,
          quantity: existingCart.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        productId,
        () => Cart(productId: productId, quantity: 1),
      );
    }
    notifyListeners();
  }

  void removefromcart(String productId) {
    if (_items.containsKey(productId)) {
      _items.remove(productId);
      notifyListeners();
    }
  }

  void updateQuantity(String productId, int newQuantity) {
    if (_items.containsKey(productId)) {
      if (newQuantity <= 0) {
        _items.remove(productId);
      } else {
        _items.update(
          productId,
          (existingCart) =>
              Cart(productId: existingCart.productId, quantity: newQuantity),
        );
      }
      notifyListeners();
    }
  }

  void clearcart() {
    _items.clear();
    notifyListeners();
  }
}
