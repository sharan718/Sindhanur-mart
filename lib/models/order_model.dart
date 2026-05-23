import 'package:cloud_firestore/cloud_firestore.dart';

class OrderItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final String image;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.image = '',
  });

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      productId: map['productId'] as String? ?? '',
      productName: map['productName'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      quantity: map['quantity'] as int? ?? 1,
      image: map['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'image': image,
    };
  }

  double get totalPrice => price * quantity;
}

class OrderModel {
  final String orderId;
  final String userId;
  final String userName;
  final String userPhone;
  final String shopId;
  final String shopName;
  final List<OrderItem> products;
  final double totalAmount;
  final double deliveryCharge;
  final String status;
  final String paymentMethod;
  final String deliveryAddress;
  final String deliveryBoyId;
  final String deliveryBoyName;
  final String note;
  final DateTime createdAt;
  final DateTime? updatedAt;

  OrderModel({
    required this.orderId,
    required this.userId,
    this.userName = '',
    this.userPhone = '',
    required this.shopId,
    this.shopName = '',
    required this.products,
    required this.totalAmount,
    this.deliveryCharge = 0.0,
    this.status = 'pending',
    this.paymentMethod = 'COD',
    this.deliveryAddress = '',
    this.deliveryBoyId = '',
    this.deliveryBoyName = '',
    this.note = '',
    required this.createdAt,
    this.updatedAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['orderId'] as String? ?? '',
      userId: map['userId'] as String? ?? '',
      userName: map['userName'] as String? ?? '',
      userPhone: map['userPhone'] as String? ?? '',
      shopId: map['shopId'] as String? ?? '',
      shopName: map['shopName'] as String? ?? '',
      products: (map['products'] as List<dynamic>?)
              ?.map((e) => OrderItem.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalAmount: (map['totalAmount'] as num?)?.toDouble() ?? 0.0,
      deliveryCharge: (map['deliveryCharge'] as num?)?.toDouble() ?? 0.0,
      status: map['status'] as String? ?? 'pending',
      paymentMethod: map['paymentMethod'] as String? ?? 'COD',
      deliveryAddress: map['deliveryAddress'] as String? ?? '',
      deliveryBoyId: map['deliveryBoyId'] as String? ?? '',
      deliveryBoyName: map['deliveryBoyName'] as String? ?? '',
      note: map['note'] as String? ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'userName': userName,
      'userPhone': userPhone,
      'shopId': shopId,
      'shopName': shopName,
      'products': products.map((e) => e.toMap()).toList(),
      'totalAmount': totalAmount,
      'deliveryCharge': deliveryCharge,
      'status': status,
      'paymentMethod': paymentMethod,
      'deliveryAddress': deliveryAddress,
      'deliveryBoyId': deliveryBoyId,
      'deliveryBoyName': deliveryBoyName,
      'note': note,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt':
          updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  double get grandTotal => totalAmount + deliveryCharge;

  OrderModel copyWith({
    String? orderId,
    String? userId,
    String? userName,
    String? userPhone,
    String? shopId,
    String? shopName,
    List<OrderItem>? products,
    double? totalAmount,
    double? deliveryCharge,
    String? status,
    String? paymentMethod,
    String? deliveryAddress,
    String? deliveryBoyId,
    String? deliveryBoyName,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userPhone: userPhone ?? this.userPhone,
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
      products: products ?? this.products,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryBoyId: deliveryBoyId ?? this.deliveryBoyId,
      deliveryBoyName: deliveryBoyName ?? this.deliveryBoyName,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
