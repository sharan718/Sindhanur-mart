import 'package:flutter/material.dart';
import 'package:sindhanur_mart/core/theme/app_theme.dart';
import 'package:sindhanur_mart/core/services/firestore_service.dart';
import 'package:sindhanur_mart/models/shop_model.dart';

class AllShopsScreen extends StatelessWidget {
  const AllShopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('All Shops')),
      body: StreamBuilder<List<ShopModel>>(
        stream: firestoreService.getShops(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No shops registered',
                  style: TextStyle(color: AppTheme.textSecondary)),
            );
          }

          final shops = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: shops.length,
            itemBuilder: (context, index) {
              final shop = shops[index];
              return Card(
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: shop.image.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(shop.image,
                                fit: BoxFit.cover),
                          )
                        : const Icon(Icons.store,
                            color: AppTheme.primaryColor),
                  ),
                  title: Text(shop.shopName,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(shop.category),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star,
                              size: 16,
                              color: shop.rating > 0
                                  ? Colors.amber
                                  : Colors.grey),
                          const SizedBox(width: 2),
                          Text(shop.rating.toStringAsFixed(1)),
                        ],
                      ),
                      Text(
                        shop.isActive ? 'Active' : 'Inactive',
                        style: TextStyle(
                          color: shop.isActive ? Colors.green : Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
