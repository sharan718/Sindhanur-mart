import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String productId;
  final String shopId;
  final String name;
  final double price;
  final double? discountPrice;
  final int stock;
  final String image;
  final String description;
  final String category;
  final String unit;
  final bool isAvailable;
  final DateTime createdAt;

  ProductModel({
    required this.productId,
    required this.shopId,
    required this.name,
    required this.price,
    this.discountPrice,
    required this.stock,
    this.image = '',
    this.description = '',
    this.category = '',
    this.unit = 'piece',
    this.isAvailable = true,
    required this.createdAt,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      productId: map['productId'] as String? ?? '',
      shopId: map['shopId'] as String? ?? '',
      name: map['name'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (map['discountPrice'] as num?)?.toDouble(),
      stock: map['stock'] as int? ?? 0,
      image: map['image'] as String? ?? '',
      description: map['description'] as String? ?? '',
      category: map['category'] as String? ?? '',
      unit: map['unit'] as String? ?? 'piece',
      isAvailable: map['isAvailable'] as bool? ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'shopId': shopId,
      'name': name,
      'price': price,
      'discountPrice': discountPrice,
      'stock': stock,
      'image': image,
      'description': description,
      'category': category,
      'unit': unit,
      'isAvailable': isAvailable,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  double get effectivePrice => discountPrice ?? price;

  bool get hasDiscount => discountPrice != null && discountPrice! < price;

  double get discountPercentage {
    if (!hasDiscount) return 0;
    return ((price - discountPrice!) / price * 100);
  }

  ProductModel copyWith({
    String? productId,
    String? shopId,
    String? name,
    double? price,
    double? discountPrice,
    int? stock,
    String? image,
    String? description,
    String? category,
    String? unit,
    bool? isAvailable,
    DateTime? createdAt,
  }) {
    return ProductModel(
      productId: productId ?? this.productId,
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      stock: stock ?? this.stock,
      image: image ?? this.image,
      description: description ?? this.description,
      category: category ?? this.category,
      unit: unit ?? this.unit,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
