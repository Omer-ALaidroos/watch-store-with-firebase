
import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_styles.dart';

class TitlePriceWidget extends StatelessWidget {
  final String title;
  final String price;
  const TitlePriceWidget({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(title,
              style: AppStyles.black18BoldStyle.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.grey)),
          const Spacer(),
          Text(price,
              style: AppStyles.black15BoldStyle
                  .copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class TotalPriceWidget extends StatelessWidget {
  final String title;
  final String price;
  const TotalPriceWidget({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(title,
              style: AppStyles.black15BoldStyle
                  .copyWith(fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(price,
              style: AppStyles.black18BoldStyle.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.grey)),
        ],
      ),
    );
  }
}
