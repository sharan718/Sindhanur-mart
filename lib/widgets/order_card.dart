import 'package:flutter/material.dart';
import 'package:sindhanur_mart/core/constants/app_constants.dart';
import 'package:sindhanur_mart/core/theme/app_theme.dart';
import 'package:sindhanur_mart/core/utils/helpers.dart';
import 'package:sindhanur_mart/models/order_model.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final bool isAdmin;
  final void Function(String status)? onStatusChange;

  const OrderCard({
    super.key,
    required this.order,
    this.isAdmin = false,
    this.onStatusChange,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order.orderId.substring(order.orderId.length > 6 ? order.orderId.length - 6 : 0)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Helpers.getOrderStatusColor(order.status)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    Helpers.getOrderStatusText(order.status),
                    style: TextStyle(
                      color: Helpers.getOrderStatusColor(order.status),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (order.shopName.isNotEmpty)
              Row(
                children: [
                  const Icon(Icons.store,
                      size: 16, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    order.shopName,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            ...order.products.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${item.productName} x${item.quantity}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      Text(
                        Helpers.formatPrice(item.totalPrice),
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                )),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Helpers.formatDate(order.createdAt),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
                Text(
                  Helpers.formatPrice(order.grandTotal),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            if (isAdmin &&
                onStatusChange != null &&
                order.status != AppConstants.orderDelivered &&
                order.status != AppConstants.orderCancelled &&
                order.status != AppConstants.orderRejected) ...[
              const SizedBox(height: 12),
              Row(
                children: _buildAdminActions(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAdminActions() {
    final actions = <Widget>[];

    if (order.status == AppConstants.orderPending) {
      actions.add(
        Expanded(
          child: ElevatedButton(
            onPressed: () => onStatusChange?.call(AppConstants.orderAccepted),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 8),
            ),
            child: const Text('Accept', style: TextStyle(fontSize: 13)),
          ),
        ),
      );
      actions.add(const SizedBox(width: 8));
      actions.add(
        Expanded(
          child: OutlinedButton(
            onPressed: () => onStatusChange?.call(AppConstants.orderRejected),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 8),
            ),
            child: const Text('Reject', style: TextStyle(fontSize: 13)),
          ),
        ),
      );
    } else if (order.status == AppConstants.orderAccepted) {
      actions.add(
        Expanded(
          child: ElevatedButton(
            onPressed: () => onStatusChange?.call(AppConstants.orderPreparing),
            child: const Text('Start Preparing'),
          ),
        ),
      );
    } else if (order.status == AppConstants.orderPreparing) {
      actions.add(
        Expanded(
          child: ElevatedButton(
            onPressed: () =>
                onStatusChange?.call(AppConstants.orderOutForDelivery),
            child: const Text('Out for Delivery'),
          ),
        ),
      );
    }

    return actions;
  }
}
