import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: ListView(
        children: const [
          ListTile(title: Text("Clothes Iron"), trailing: Text("95 SAR")),
          Divider(),
          ListTile(title: Text("Vacuum Cleaners"), trailing: Text("120 SAR")),
        ],
      ),
    );
  }
}
