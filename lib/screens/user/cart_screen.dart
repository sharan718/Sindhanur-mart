import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sindhanur_mart/core/constants/app_constants.dart';
import 'package:sindhanur_mart/core/theme/app_theme.dart';
import 'package:sindhanur_mart/core/utils/helpers.dart';
import 'package:sindhanur_mart/models/order_model.dart';
import 'package:sindhanur_mart/providers/auth_provider.dart';
import 'package:sindhanur_mart/providers/cart_provider.dart';
import 'package:sindhanur_mart/providers/order_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, _) {
              if (cart.isEmpty) return const SizedBox.shrink();
              return TextButton(
                onPressed: () {
                  cart.clearCart();
                  Navigator.pop(context);
                },
                child: const Text('Clear',
                    style: TextStyle(color: Colors.white)),
              );
            },
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          if (cart.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 80, color: AppTheme.textSecondary),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style:
                        TextStyle(fontSize: 18, color: AppTheme.textSecondary),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add items from shops to get started',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              if (cart.shopName != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  color: AppTheme.primaryLight,
                  child: Row(
                    children: [
                      const Icon(Icons.store,
                          size: 20, color: AppTheme.primaryDark),
                      const SizedBox(width: 8),
                      Text(
                        cart.shopName!,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: item.product.image.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        item.product.image,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : const Icon(Icons.inventory_2,
                                      color: AppTheme.primaryColor),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.product.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    Helpers.formatPrice(
                                        item.product.effectivePrice),
                                    style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () => cart.decrementQuantity(
                                      item.product.productId),
                                  icon: const Icon(Icons.remove_circle_outline),
                                  iconSize: 28,
                                  color: AppTheme.primaryColor,
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => cart.incrementQuantity(
                                      item.product.productId),
                                  icon: const Icon(Icons.add_circle),
                                  iconSize: 28,
                                  color: AppTheme.primaryColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            Helpers.formatPrice(cart.totalAmount),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => _placeOrder(context),
                          child: const Text('Place Order'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _placeOrder(BuildContext context) async {
    final cart = context.read<CartProvider>();
    final auth = context.read<AuthProvider>();
    final orderProvider = context.read<OrderProvider>();

    if (auth.currentUser == null) return;

    final order = OrderModel(
      orderId: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: auth.currentUser!.uid,
      userName: auth.currentUser!.name,
      userPhone: auth.currentUser!.phone,
      shopId: cart.shopId ?? '',
      shopName: cart.shopName ?? '',
      products: cart.items
          .map((item) => OrderItem(
                productId: item.product.productId,
                productName: item.product.name,
                price: item.product.effectivePrice,
                quantity: item.quantity,
                image: item.product.image,
              ))
          .toList(),
      totalAmount: cart.totalAmount,
      status: AppConstants.orderPending,
      paymentMethod: AppConstants.paymentCOD,
      deliveryAddress: auth.currentUser!.address,
      createdAt: DateTime.now(),
    );

    await orderProvider.createOrder(order);
    cart.clearCart();

    if (!context.mounted) return;
    Helpers.showSnackBar(context, 'Order placed successfully!');
    Navigator.pop(context);
  }
}
