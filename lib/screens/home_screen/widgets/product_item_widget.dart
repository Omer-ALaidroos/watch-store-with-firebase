
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';

class ProductItemWidget extends StatelessWidget {
  final String title;
  final String price;
  final String rate;
  final String? imageUrl;
  final Function()? onTap;
  final Function()? onAddToCart;
  const ProductItemWidget({
    super.key,
    required this.title,
    required this.price,
    this.imageUrl,
    required this.rate ,
    this.onTap,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: (imageUrl != null && imageUrl!.isNotEmpty) ? imageUrl! : "https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1999&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[200], child: const Center(child: CircularProgressIndicator(strokeWidth: 2))),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppStyles.black15BoldStyle.copyWith(fontSize: 15),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  rate,
                  style: AppStyles.grey12MediumStyle.copyWith(fontSize: 12),
                ),
              
              ],
            ),
           
            const SizedBox(height: 4),
            Row(
              children: [
                Text(price,
                    style: AppStyles.grey12MediumStyle
                        .copyWith(fontSize: 12)),
                const Spacer(),
                SizedBox(
                  width: 35, // Explicitly set size for the button area
                  height: 18,
                  child: IconButton(
                    padding: EdgeInsets.zero, // Remove default padding
                    iconSize: 16, // Size of the icon itself
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: onAddToCart ?? () {
                     
                       ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("$title added to cart")),
                      );
                    },
                  ),
                )        
              ],
            ),
          ],
        ),
      ),
    );
  }
}
