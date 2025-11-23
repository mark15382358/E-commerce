import 'package:e_commerce/screens/widgets/custom_app_bar.dart';
import 'package:e_commerce/screens/widgets/product_card.dart';
import 'package:e_commerce/screens/widgets/skelton_product_card.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatefulWidget {
  final List<dynamic> products;
  const HomePage({super.key, required this.products});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<dynamic> categories = [
    "All",
    "Men's clothing",
    "Women's clothing",
    "Electronics",
    "Jewelery",
  ];
  String selectedCategory = "All";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "E-commerce App"),
      body: Column(
        children: [
          SizedBox(height: 15),
          Skeletonizer(
            enabled: widget.products.isEmpty,
            child: SizedBox(
              height: 50,
              child: ListView.builder(
                itemCount: categories.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = categories[index];
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: selectedCategory == categories[index]
                            ? Colors.deepPurple
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.deepPurple),
                      ),
                      child: Text(
                        "${categories[index]}",
                        style: TextStyle(
                          color: selectedCategory == categories[index]
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // هنا ندي المساحة المتبقية للقائمة باستخدام Expanded
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: widget.products.isEmpty
                  ? Skeletonizer(
                      enabled: true,
                      child: ListView.builder(
                        // هنا ممكن نستخدم shrinkWrap لو عايز لكن Expanded أفضل
                        itemCount: 5,
                        itemBuilder: (BuildContext context, int index) {
                          return SkeltonProductCard();
                        },
                      ),
                    )
                  : ListView.builder(
                      itemCount: widget.products.length,
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {},
                          child: ProductCard(product: widget.products[index]),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
