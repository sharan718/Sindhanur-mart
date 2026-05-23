import 'package:flutter/material.dart';
import 'package:sindhanur_mart/core/services/firestore_service.dart';
import 'package:sindhanur_mart/models/shop_model.dart';
import 'package:sindhanur_mart/models/product_model.dart';

class ShopProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  Stream<List<ShopModel>> getShops() {
    return _firestoreService.getShops();
  }

  Stream<List<ShopModel>> getShopsByCategory(String category) {
    return _firestoreService.getShopsByCategory(category);
  }

  Future<ShopModel?> getShopById(String shopId) {
    return _firestoreService.getShopById(shopId);
  }

  Stream<List<ProductModel>> getProductsByShop(String shopId) {
    return _firestoreService.getProductsByShop(shopId);
  }

  Stream<List<ProductModel>> getAllProducts() {
    return _firestoreService.getAllProducts();
  }

  Future<void> addProduct(ProductModel product) async {
    await _firestoreService.addProduct(product);
  }

  Future<void> updateProduct(
      String productId, Map<String, dynamic> data) async {
    await _firestoreService.updateProduct(productId, data);
  }

  Future<void> deleteProduct(String productId) async {
    await _firestoreService.deleteProduct(productId);
  }

  Future<void> createShop(ShopModel shop) async {
    await _firestoreService.createShop(shop);
  }

  Future<void> updateShop(String shopId, Map<String, dynamic> data) async {
    await _firestoreService.updateShop(shopId, data);
  }
}
