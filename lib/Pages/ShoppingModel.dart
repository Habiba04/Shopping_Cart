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

  //catalog
  List<Product> catalog = [
    Product(title: 'Apple Juice', price: 3.99),
    Product(title: 'Whole Wheat Bread', price: 2.49),
    Product(title: 'Organic Orange Juice', price: 4.99),
    Product(title: 'Milk', price: 4.99),
    Product(title: 'Eggs', price: 2.99),
    Product(title: 'Body Wash', price: 4.99),
    Product(title: 'Fresh Ground Coffee', price: 5.99),
    Product(title: 'Trash Bags', price: 1.99),
    Product(title: 'Lays Potato Chips', price: 2.79),
    Product(title: 'Frozen Chicken', price: 7.99),
  ];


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
