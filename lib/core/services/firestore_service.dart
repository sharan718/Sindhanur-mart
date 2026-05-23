import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sindhanur_mart/core/constants/app_constants.dart';
import 'package:sindhanur_mart/models/product_model.dart';
import 'package:sindhanur_mart/models/shop_model.dart';
import 'package:sindhanur_mart/models/order_model.dart';
import 'package:sindhanur_mart/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // --- Shops ---
  Stream<List<ShopModel>> getShops() {
    return _firestore
        .collection(AppConstants.shopsCollection)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ShopModel.fromMap(doc.data())).toList());
  }

  Future<ShopModel?> getShopById(String shopId) async {
    final doc = await _firestore
        .collection(AppConstants.shopsCollection)
        .doc(shopId)
        .get();
    if (doc.exists && doc.data() != null) {
      return ShopModel.fromMap(doc.data()!);
    }
    return null;
  }

  Stream<List<ShopModel>> getShopsByCategory(String category) {
    return _firestore
        .collection(AppConstants.shopsCollection)
        .where('category', isEqualTo: category)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ShopModel.fromMap(doc.data())).toList());
  }

  Future<void> createShop(ShopModel shop) async {
    await _firestore
        .collection(AppConstants.shopsCollection)
        .doc(shop.shopId)
        .set(shop.toMap());
  }

  Future<void> updateShop(String shopId, Map<String, dynamic> data) async {
    await _firestore
        .collection(AppConstants.shopsCollection)
        .doc(shopId)
        .update(data);
  }

  // --- Products ---
  Stream<List<ProductModel>> getProductsByShop(String shopId) {
    return _firestore
        .collection(AppConstants.productsCollection)
        .where('shopId', isEqualTo: shopId)
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<ProductModel>> getAllProducts() {
    return _firestore
        .collection(AppConstants.productsCollection)
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> addProduct(ProductModel product) async {
    await _firestore
        .collection(AppConstants.productsCollection)
        .doc(product.productId)
        .set(product.toMap());
  }

  Future<void> updateProduct(
      String productId, Map<String, dynamic> data) async {
    await _firestore
        .collection(AppConstants.productsCollection)
        .doc(productId)
        .update(data);
  }

  Future<void> deleteProduct(String productId) async {
    await _firestore
        .collection(AppConstants.productsCollection)
        .doc(productId)
        .delete();
  }

  // --- Orders ---
  Future<void> createOrder(OrderModel order) async {
    await _firestore
        .collection(AppConstants.ordersCollection)
        .doc(order.orderId)
        .set(order.toMap());
  }

  Stream<List<OrderModel>> getOrdersByUser(String userId) {
    return _firestore
        .collection(AppConstants.ordersCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<OrderModel>> getOrdersByShop(String shopId) {
    return _firestore
        .collection(AppConstants.ordersCollection)
        .where('shopId', isEqualTo: shopId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<OrderModel>> getOrdersByDeliveryBoy(String deliveryBoyId) {
    return _firestore
        .collection(AppConstants.ordersCollection)
        .where('deliveryBoyId', isEqualTo: deliveryBoyId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<OrderModel>> getAllOrders() {
    return _firestore
        .collection(AppConstants.ordersCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _firestore
        .collection(AppConstants.ordersCollection)
        .doc(orderId)
        .update({
      'status': status,
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> assignDeliveryBoy(
      String orderId, String deliveryBoyId, String deliveryBoyName) async {
    await _firestore
        .collection(AppConstants.ordersCollection)
        .doc(orderId)
        .update({
      'deliveryBoyId': deliveryBoyId,
      'deliveryBoyName': deliveryBoyName,
      'status': AppConstants.orderOutForDelivery,
      'updatedAt': Timestamp.now(),
    });
  }

  // --- Users (Owner) ---
  Stream<List<UserModel>> getAllUsers() {
    return _firestore
        .collection(AppConstants.usersCollection)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserModel.fromMap(doc.data()))
            .toList());
  }

  Stream<List<UserModel>> getUsersByRole(String role) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .where('role', isEqualTo: role)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserModel.fromMap(doc.data()))
            .toList());
  }
}
