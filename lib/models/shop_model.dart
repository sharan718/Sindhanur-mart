import 'package:cloud_firestore/cloud_firestore.dart';

class ShopModel {
  final String shopId;
  final String shopName;
  final String ownerId;
  final String ownerName;
  final String category;
  final String location;
  final String image;
  final String phone;
  final String description;
  final double rating;
  final int totalOrders;
  final bool isActive;
  final DateTime createdAt;

  ShopModel({
    required this.shopId,
    required this.shopName,
    required this.ownerId,
    this.ownerName = '',
    required this.category,
    this.location = '',
    this.image = '',
    this.phone = '',
    this.description = '',
    this.rating = 0.0,
    this.totalOrders = 0,
    this.isActive = true,
    required this.createdAt,
  });

  factory ShopModel.fromMap(Map<String, dynamic> map) {
    return ShopModel(
      shopId: map['shopId'] as String? ?? '',
      shopName: map['shopName'] as String? ?? '',
      ownerId: map['ownerId'] as String? ?? '',
      ownerName: map['ownerName'] as String? ?? '',
      category: map['category'] as String? ?? '',
      location: map['location'] as String? ?? '',
      image: map['image'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      description: map['description'] as String? ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      totalOrders: map['totalOrders'] as int? ?? 0,
      isActive: map['isActive'] as bool? ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shopId': shopId,
      'shopName': shopName,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'category': category,
      'location': location,
      'image': image,
      'phone': phone,
      'description': description,
      'rating': rating,
      'totalOrders': totalOrders,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  ShopModel copyWith({
    String? shopId,
    String? shopName,
    String? ownerId,
    String? ownerName,
    String? category,
    String? location,
    String? image,
    String? phone,
    String? description,
    double? rating,
    int? totalOrders,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return ShopModel(
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      category: category ?? this.category,
      location: location ?? this.location,
      image: image ?? this.image,
      phone: phone ?? this.phone,
      description: description ?? this.description,
      rating: rating ?? this.rating,
      totalOrders: totalOrders ?? this.totalOrders,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
