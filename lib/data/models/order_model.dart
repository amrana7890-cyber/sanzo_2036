import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<String> productIds;
  final double totalAmount;
  final Timestamp orderDate;
  final String status;

  OrderModel({
    required this.id,
    required this.userId,
    required this.productIds,
    required this.totalAmount,
    required this.orderDate,
    this.status = 'pending',
  });

  factory OrderModel.fromMap(Map<String, dynamic> data) {
    return OrderModel(
      id: data['id'] ?? '',
      userId: data['userId'] ?? '',
      productIds: List<String>.from(data['productIds'] ?? []),
      totalAmount: (data['totalAmount'] ?? 0.0).toDouble(),
      orderDate: data['orderDate'] ?? Timestamp.now(),
      status: data['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'productIds': productIds,
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'status': status,
    };
  }
}
