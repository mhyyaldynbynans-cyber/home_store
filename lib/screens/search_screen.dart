import 'package:flutter/material.dart';
import 'package:home_store/models/product.dart';
import 'package:home_store/screens/products_list_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen(this.products, {super.key});
  final List<Product> products;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController controller = TextEditingController();
  List<Product> results = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Enter product name",
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                results = widget.products
                    .where((item) => item.name.contains(value))
                    .toList();
              });
            },
          ),
        ),
        Expanded(child: ProductsListScreen(products: results)),
      ],
    );
  }
}
