import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:watchstore/screens/home_screen/model/product.dart';

class HomeService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts() {
    return _firestore.collection('Products').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
    });
  }

}