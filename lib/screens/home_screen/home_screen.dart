
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/core/widgets/custom_text_field.dart';
import 'package:watchstore/screens/auth/login_screen.dart';
import 'package:watchstore/screens/home_screen/widgets/product_item_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  // Convert to StatefulWidget to use initState for data fetching
  const HomeScreen({super.key}) : super();

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _fetchProductsAndPrint();
  }

  Future<void> _fetchProductsAndPrint() async {
    try {
      print("Attempting to fetch products from Firestore...");
      // Get a reference to the 'Products' collection
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('Products').get();

      print("Products fetched successfully!");
      // Iterate through the documents and print their data
      for (var doc in querySnapshot.docs) {
        print("Product ID: ${doc.id}, Data: ${doc.data()}");
      }
    } catch (e) {
      print("Error fetching products: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),
          SizedBox(
            width: 335,
            child: Text(
              "Discover",
              style: AppStyles.primaryHeadLinesStyle,
            ),
          ),
         

          const SizedBox(height: 16),
       
          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              children: [
                ProductItemWidget(
                  title: "Shoes",
                  price: "1190 \$",
                  rate: 4.5,
                  onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  onAddToCart: () {
                    print("Add Shoes to cart");
                  },
                ),
                ProductItemWidget(
                  title: "Watch",
                  price: "2500 \$",
                  rate: 4.0,
                ),
                ProductItemWidget(
                  title: "Headphones",
                  price: "800 \$",
                  rate: 3.8,
                ),
                ProductItemWidget(
                  title: "Backpack",
                  price: "500 \$",
                  rate: 4.2,
                ),
                ProductItemWidget(
                  title: "Sunglasses",
                  price: "300 \$",
                  rate: 4.7,
                ),
                ProductItemWidget(
                  title: "Keyboard",
                  price: "1500 \$",
                  rate: 4.1,
                ),
                ProductItemWidget(
                  title: "Mouse",
                  price: "700 \$",
                  rate: 3.9,
                ),
                ProductItemWidget(
                  title: "Monitor",
                  price: "3000 \$",
                  rate: 4.6,
                ),
                ProductItemWidget(
                  title: "Webcam",
                  price: "400 \$",
                  rate: 3.5,
                ),
                ProductItemWidget(title: "Speaker", price: "1200 \$", rate: 4.3),
              ],
            ),
          )
        ],
      ),
    );
  }
}
