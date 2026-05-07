import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String price;
  final String rate;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.rate,
    required this.imageUrl,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      price: data['price'] ?? '',
      rate: data['rate'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }
}