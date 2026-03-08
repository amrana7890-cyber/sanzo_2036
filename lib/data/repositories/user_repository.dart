import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'users';

  Future<UserModel?> getUser(String uid) async {
    DocumentSnapshot doc = await _firestore.collection(_collectionName).doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    } else {
      return null;
    }
  }

  Future<void> addUser(UserModel user) async {
    await _firestore.collection(_collectionName).doc(user.uid).set(user.toMap());
  }

  Future<void> updateUser(UserModel user) async {
    await _firestore.collection(_collectionName).doc(user.uid).update(user.toMap());
  }

  Future<void> deleteUser(String uid) async {
    await _firestore.collection(_collectionName).doc(uid).delete();
  }
}
