import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/Home/home.dart';
import 'package:shopping_cart/Pages/ShoppingModel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => ShoppingModel(), child: MyApp()),
  );
}

