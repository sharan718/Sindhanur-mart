import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sindhanur_mart/core/constants/app_constants.dart';
import 'package:sindhanur_mart/providers/auth_provider.dart';
import 'package:sindhanur_mart/screens/auth/login_screen.dart';
import 'package:sindhanur_mart/screens/user/user_home_screen.dart';
import 'package:sindhanur_mart/screens/admin/admin_dashboard.dart';
import 'package:sindhanur_mart/screens/delivery/delivery_dashboard.dart';
import 'package:sindhanur_mart/screens/owner/owner_dashboard.dart';

class RoleRedirect extends StatelessWidget {
  const RoleRedirect({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (!authProvider.isAuthenticated || authProvider.currentUser == null) {
          return const LoginScreen();
        }

        final role = authProvider.currentUser!.role;

        switch (role) {
          case AppConstants.roleUser:
            return const UserHomeScreen();
          case AppConstants.roleAdmin:
            return const AdminDashboard();
          case AppConstants.roleDelivery:
            return const DeliveryDashboard();
          case AppConstants.roleOwner:
            return const OwnerDashboard();
          default:
            return const UserHomeScreen();
        }
      },
    );
  }
}
