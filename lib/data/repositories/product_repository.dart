import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'products';

  Stream<List<ProductModel>> getProducts() {
    return _firestore.collection(_collectionName).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    });
  }

  Future<void> addProduct(ProductModel product) async {
    await _firestore.collection(_collectionName).add(product.toMap());
  }

  Future<void> updateProduct(ProductModel product) async {
    await _firestore.collection(_collectionName).doc(product.id).update(product.toMap());
  }

  Future<void> deleteProduct(String productId) async {
    await _firestore.collection(_collectionName).doc(productId).delete();
  }
}
