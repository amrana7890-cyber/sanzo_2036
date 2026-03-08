import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';

class OrderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'orders';

  Stream<List<OrderModel>> getOrders() {
    return _firestore.collection(_collectionName).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => OrderModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    });
  }

  Future<void> addOrder(OrderModel order) async {
    await _firestore.collection(_collectionName).add(order.toMap());
  }

  Future<void> updateOrder(OrderModel order) async {
    await _firestore.collection(_collectionName).doc(order.id).update(order.toMap());
  }

  Future<void> deleteOrder(String orderId) async {
    await _firestore.collection(_collectionName).doc(orderId).delete();
  }
}
