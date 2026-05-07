import 'package:cloud_firestore/cloud_firestore.dart';

class CartItem {
  final String id;
  final String title;
  final String price;
  final int quantity;
  final String? imageUrl;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,  this.imageUrl,
  });

  factory CartItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CartItem(
      id: doc.id,
      title: data['title'] ?? '',
      price: data['price'] ?? '',
      quantity: data['quantity'] ?? 1,
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'price': price,
      'quantity': quantity,
    };
  }
}