import 'package:flutter/material.dart';
import 'package:sindhanur_mart/core/services/firestore_service.dart';
import 'package:sindhanur_mart/models/order_model.dart';

class OrderProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  final List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  Stream<List<OrderModel>> getUserOrders(String userId) {
    return _firestoreService.getOrdersByUser(userId);
  }

  Stream<List<OrderModel>> getShopOrders(String shopId) {
    return _firestoreService.getOrdersByShop(shopId);
  }

  Stream<List<OrderModel>> getDeliveryOrders(String deliveryBoyId) {
    return _firestoreService.getOrdersByDeliveryBoy(deliveryBoyId);
  }

  Stream<List<OrderModel>> getAllOrders() {
    return _firestoreService.getAllOrders();
  }

  Future<void> createOrder(OrderModel order) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.createOrder(order);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _firestoreService.updateOrderStatus(orderId, status);
  }

  Future<void> assignDeliveryBoy(
      String orderId, String deliveryBoyId, String deliveryBoyName) async {
    await _firestoreService.assignDeliveryBoy(
        orderId, deliveryBoyId, deliveryBoyName);
  }
}
