import 'package:flutter/material.dart';
import 'package:home_store/models/product.dart';
import 'package:home_store/screens/product_details.dart';

class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      padding: const EdgeInsets.all(20),
      itemBuilder: (context, index) {
        return ListTile(
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(image: AssetImage(products[index].img)),
            ),
          ),
          title: Text(
            products[index].name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text("Price: ${products[index].price} SAR"),
          trailing: const Icon(Icons.arrow_forward),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetails(
                  name: products[index].name,
                  price: products[index].price,
                  img: products[index].img,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
