import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  final String name;
  final String price;
  final String img;

  const ProductDetails({
    super.key,
    required this.name,
    required this.price,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(img, width: 250, height: 250, fit: BoxFit.fill),
            const SizedBox(height: 20),
            Text(name, style: const TextStyle(fontSize: 22)),
            Text("Price: $price SAR", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: const Text("Add to Cart")),
          ],
        ),
      ),
    );
  }
}
