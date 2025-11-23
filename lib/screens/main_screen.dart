import 'package:e_commerce/screens/pages/home_page.dart';
import 'package:e_commerce/services/services.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  List<dynamic> products = [];
  void initState() {
    super.initState();
    fetchPrducts();
  }

  void fetchPrducts() async {
    EcommerceServices services = EcommerceServices();
    products = await services.fetchProducts();
    print(products);
    setState(() {
      products;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepPurple,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "User List"),
        ],
        onTap: (index) {
          selectedIndex = index;
        },
      ),
      body: PageView(
        children: [
          HomePage(products: products),
          Text("1111"),
          Text("123541"),
        ],
      ),
    );
  }
}
