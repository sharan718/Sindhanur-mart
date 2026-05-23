import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sindhanur_mart/core/theme/app_theme.dart';
import 'package:sindhanur_mart/models/shop_model.dart';
import 'package:sindhanur_mart/providers/shop_provider.dart';
import 'package:sindhanur_mart/screens/user/shop_detail_screen.dart';
import 'package:sindhanur_mart/widgets/shop_card.dart';

class ShopListScreen extends StatelessWidget {
  final String? category;

  const ShopListScreen({super.key, this.category});

  @override
  Widget build(BuildContext context) {
    final shopProvider = context.read<ShopProvider>();
    final stream = category != null
        ? shopProvider.getShopsByCategory(category!)
        : shopProvider.getShops();

    return Scaffold(
      appBar: category != null
          ? AppBar(title: Text(category!))
          : null,
      body: StreamBuilder<List<ShopModel>>(
        stream: stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.store_outlined,
                      size: 64, color: AppTheme.textSecondary),
                  const SizedBox(height: 16),
                  Text(
                    category != null
                        ? 'No shops in $category'
                        : 'No shops available',
                    style: const TextStyle(
                        fontSize: 16, color: AppTheme.textSecondary),
                  ),
                ],
              ),
            );
          }

          final shops = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: shops.length,
            itemBuilder: (context, index) {
              return ShopCard(
                shop: shops[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ShopDetailScreen(shop: shops[index]),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
