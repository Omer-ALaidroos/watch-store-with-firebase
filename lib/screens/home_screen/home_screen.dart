import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/screens/cart/cart_screen.dart';
import 'package:watchstore/screens/home_screen/model/product.dart';
import 'package:watchstore/screens/home_screen/service/home_Service.dart';
import 'package:watchstore/screens/home_screen/widgets/product_item_widget.dart';
import 'package:watchstore/screens/cart/service/cart_service.dart';

class HomeScreen extends StatefulWidget {
  // Convert to StatefulWidget to use initState for data fetching
  const HomeScreen({super.key});

  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CartService _cartService = CartService();
  final HomeService _homeService = HomeService();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Discover",
                style: AppStyles.primaryHeadLinesStyle,
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
                icon: Icon(Icons.shopping_cart_outlined, color: AppColors.primaryColor),
              ),
            ],
          ),
        
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<List<Product>>(
              stream: _homeService.getProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }
                final products = snapshot.data ?? [];
                if (products.isEmpty) {
                  return const Center(child: Text("No products found"));
                }
                return GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductItemWidget(
                      title: product.name,
                      price: product.price,
                      rate: product.rate,
                      imageUrl: product.imageUrl,
                      onAddToCart: () async {
                        try {
                          await _cartService.addToCart(
                              product.name, product.price, product.imageUrl);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text("${product.name} added to cart!")),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error: $e")),
                            );
                          }
                        }
                      },
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
