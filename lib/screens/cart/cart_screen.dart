import 'package:flutter/material.dart';
import 'package:watchstore/core/widgets/primay_button_widget.dart';
import 'package:watchstore/core/widgets/spacing_widgets.dart';
import 'package:watchstore/screens/cart/widget/cart_item_widget.dart';
import 'package:watchstore/screens/home_screen/widgets/title_price_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Container(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              CartItemWidget(),
              CartItemWidget(),
              CartItemWidget(),
              const SizedBox(height: 20),
              TitlePriceWidget(title: "Sub Total", price: "1190 \$"),
              TitlePriceWidget(title: "VAT (16 %)", price: "1190 \$"),
              TitlePriceWidget(title: "Shipping Fees", price: "1190 \$"),
              const SizedBox(height: 20),
              Divider(),
              const SizedBox(height: 20),
              TotalPriceWidget(title: "Total", price: "1190 \$"),
              const SizedBox(height: 20),
              PrimayButtonWidget(
                buttonText: "Go To Checkout",
                trailingIcon: Icon(
                  Icons.payment,
                  color: Colors.white,
                  size: 16,
                ),
                onPress: () {},
              ),
              const HeightSpace(20),
            ],
          ),
        ),
      ),
    );
  }
}
