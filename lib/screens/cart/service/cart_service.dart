import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watchstore/screens/cart/service/cart_item.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference get _cartCollection {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");
    return _firestore.collection('users').doc(user.uid).collection('cart');
  }

  // Stream to listen to cart changes in real-time
  Stream<List<CartItem>> getCartItems() {
    return _cartCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => CartItem.fromFirestore(doc)).toList();
    });
  }

  Future<void> addToCart(String title, String price, String? imageUrl) async {
    try {
      final existingItems = await _cartCollection.where('title', isEqualTo: title).get();

      if (existingItems.docs.isNotEmpty) {
        await _cartCollection.doc(existingItems.docs.first.id).update({
          'quantity': FieldValue.increment(1),
        });
      } else {
        await _cartCollection.add({
          'title': title,
          'price': price,
          'quantity': 1,
          'addedAt': FieldValue.serverTimestamp(),
          'imageUrl': imageUrl,
        });
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> decrementQuantity(String id, int currentQuantity) async {
    try {
      if (currentQuantity <= 1) {
        await removeFromCart(id);
      } else {
        await _cartCollection.doc(id).update({
          'quantity': FieldValue.increment(-1),
        });
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFromCart(String id) async {
    await _cartCollection.doc(id).delete();
  }

  Future<void> placeOrder(List<CartItem> items) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception("User not logged in");

      double total = 0;
      for (var item in items) {
        final priceValue = double.tryParse(item.price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
        total += priceValue * item.quantity;
      }

      await _firestore.collection('orders').add({
        'userId': user.uid,
        'products': items.map((e) => {
          'title': e.title,
          'price': e.price,
          'quantity': e.quantity,
        }).toList(),
        'totalPrice': total,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      final batch = _firestore.batch();
      final cartDocs = await _cartCollection.get();
      for (var doc in cartDocs.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      rethrow;
    }
  }

}