import 'package:flutter/material.dart';
import 'package:shopping_cart/Pages/Catalog.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 140, 209, 87)),
      ),
      home: Catalog(),
    );
  }
}