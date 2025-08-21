import 'package:flutter/material.dart';

class Product {
  String title;
  double price;
  Product({required this.title, required this.price});
}

class ShoppingModel extends ChangeNotifier {
  List<Product> cart = [];
  List<Product> wishlist = [];
  double totalPrice = 0.0;

  


  //cart
  void addToCart(Product product) {
    cart.add(product);
    totalPrice += product.price;
    notifyListeners();
  }

  void removeFromCart(Product product) {
    cart.remove(product);
    totalPrice -= product.price;
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    totalPrice = 0.0;
    notifyListeners();
  }

  //wishlist
  void addToWishlist(Product product) {
    wishlist.add(product);
    notifyListeners();
  }

  void removeFromWishlist(Product product) {
    wishlist.remove(product);
    notifyListeners();
  }

  void clearWishlist() {
    wishlist.clear();
    notifyListeners();
  }
}
