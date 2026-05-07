import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/screens/cart/service/cart_item.dart';
import 'package:watchstore/screens/cart/service/cart_service.dart';
import 'package:watchstore/screens/cart/widget/cart_item_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartService cartService = CartService();

    return StreamBuilder<List<CartItem>>(
      stream: cartService.getCartItems(),
      builder: (context, snapshot) {
        final items = snapshot.data ?? [];

        // Calculate total price dynamically
        double total = 0;
        for (var item in items) {
          final priceValue = double.tryParse(
                  item.price.replaceAll(RegExp(r'[^0-9.]'), '')) ??
              0.0;
          total += priceValue * item.quantity;
        }

        return Scaffold(
          appBar: AppBar(
            title: Text("My Cart", style: AppStyles.primaryHeadLinesStyle),
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            foregroundColor: AppColors.blackColor,
          ),
          body: snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : items.isEmpty
                  ? const Center(child: Text("Your cart is empty"))
                  : ListView.builder(
                      padding: const EdgeInsets.all(24),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return CartItemWidget(
                          item: item,
                          onIncrement: () =>
                              cartService.addToCart(item.title, item.price, item.imageUrl),
                          onDecrement: () => cartService.decrementQuantity(
                              item.id, item.quantity),
                          onDelete: () => cartService.removeFromCart(item.id),
                        );
                      },
                    ),
          bottomNavigationBar: items.isEmpty
              ? null
              : Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total", style: AppStyles.black16w500Style),
                          Text("${total.toStringAsFixed(2)} \$",
                              style: AppStyles.primaryHeadLinesStyle),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: () async {
                          try {
                            await cartService.placeOrder(items);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Order placed successfully!")),
                              );
                              
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text("Failed to place order: $e")),
                              );
                            }
                          }
                        },
                        child: const Text("Checkout",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}