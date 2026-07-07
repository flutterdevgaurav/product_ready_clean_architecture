import 'package:flutter/material.dart';
import 'features/products/presentation/pages/product_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Product Catalog",

      theme: ThemeData(useMaterial3: true),

      home: const ProductPage(),
    );
  }
}
