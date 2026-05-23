import 'package:flutter/material.dart';
import 'package:sindhanur_mart/models/cart_model.dart';
import 'package:sindhanur_mart/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  String? _shopId;
  String? _shopName;

  List<CartItem> get items => List.unmodifiable(_items);
  String? get shopId => _shopId;
  String? get shopName => _shopName;
  int get itemCount => _items.length;
  bool get isEmpty => _items.isEmpty;

  double get totalAmount {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  int get totalQuantity {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  bool isInCart(String productId) {
    return _items.any((item) => item.product.productId == productId);
  }

  int getQuantity(String productId) {
    final item = _items.where((i) => i.product.productId == productId);
    return item.isEmpty ? 0 : item.first.quantity;
  }

  void addToCart(ProductModel product, {String? shopId, String? shopName}) {
    if (_shopId != null && _shopId != product.shopId) {
      _items.clear();
    }

    _shopId = product.shopId;
    _shopName = shopName ?? _shopName;

    final existingIndex =
        _items.indexWhere((item) => item.product.productId == product.productId);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.product.productId == productId);
    if (_items.isEmpty) {
      _shopId = null;
      _shopName = null;
    }
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    final index =
        _items.indexWhere((item) => item.product.productId == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        removeFromCart(productId);
      } else {
        _items[index].quantity = quantity;
        notifyListeners();
      }
    }
  }

  void incrementQuantity(String productId) {
    final index =
        _items.indexWhere((item) => item.product.productId == productId);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String productId) {
    final index =
        _items.indexWhere((item) => item.product.productId == productId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
        notifyListeners();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    _items.clear();
    _shopId = null;
    _shopName = null;
    notifyListeners();
  }
}
