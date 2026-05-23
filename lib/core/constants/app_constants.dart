class AppConstants {
  AppConstants._();

  static const String appName = 'Sindhanur Mart';
  static const String appTagline = 'Your Local Shopping Partner';

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String shopsCollection = 'shops';
  static const String productsCollection = 'products';
  static const String ordersCollection = 'orders';
  static const String categoriesCollection = 'categories';

  // User Roles
  static const String roleUser = 'user';
  static const String roleAdmin = 'admin';
  static const String roleDelivery = 'delivery';
  static const String roleOwner = 'owner';

  // Order Statuses
  static const String orderPending = 'pending';
  static const String orderAccepted = 'accepted';
  static const String orderPreparing = 'preparing';
  static const String orderOutForDelivery = 'out_for_delivery';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';
  static const String orderRejected = 'rejected';

  // Payment Methods
  static const String paymentCOD = 'COD';
  static const String paymentOnline = 'Online';

  // Splash delay
  static const int splashDurationSeconds = 3;
}
