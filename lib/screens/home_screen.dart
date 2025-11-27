import 'package:flutter/material.dart';
import 'package:home_store/screens/products_list_screen.dart';
import 'cart_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'package:home_store/models/product.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<Product> products = const [
    Product(
      name: "Dish Brush with an Interchangeable Head, Replacement Brush Head",
      price: "120",
      img: "images/Bürstenhaus Redecker.jpg",
    ),
    Product(
      name: "Cleaning Block WC, without a handle",
      price: "45",
      img: "images/cleaning-block-wc-brez-rocaja-429642-en.jpg",
    ),
    Product(
      name: "Eco Absorbent Cloths, 2 Piece",
      price: "95",
      img: "images/sodasan-eco-absorbent-cloths-283787-en.jpg",
    ),
    Product(
      name: "Scrubbing Brush",
      price: "30",
      img: "images/buerstenhaus-redecker-scrubbing-brush-1-kos-191665-en.jpg",
    ),
    Product(
      name: "Eco Sponge Cloth",
      price: "15",
      img: "images/uni-sapon-eco-sponge-cloth-1-st-430903-en.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Store"), centerTitle: true),

      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 100,
              child: const DrawerHeader(
                child: Text("Mohhey aldain", style: TextStyle(fontSize: 19)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Cart"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
          ],
        ),
      ),

      body: IndexedStack(
        index: currentIndex,
        children: [
          ProductsListScreen(products: products),
          SearchScreen(products),
          ProfileScreen(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "My Account",
          ),
        ],
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
