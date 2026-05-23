# Sindhanur Mart

A multi-role local shopping and delivery platform for Sindhanur city, built with Flutter and Firebase.

## Features

### User App
- Browse products and shops by category
- Add to cart and place orders (COD)
- Track order history and status
- Manage profile and delivery address

### Admin App (Shopkeeper)
- Dashboard with stats overview
- Manage products (add, edit, delete)
- Accept/reject orders and update status
- Track earnings

### Delivery Dashboard
- View assigned deliveries
- Update delivery status
- Mark orders as delivered

### Owner App (Super Admin)
- View all users, shops, and orders
- Platform analytics overview
- Manage accounts across the platform

## Tech Stack

- **Frontend:** Flutter / Dart
- **Backend:** Firebase (Auth, Firestore, Storage, Messaging)
- **State Management:** Provider
- **Architecture:** Feature-based folder structure

## Project Structure

```
lib/
 ├── main.dart
 ├── core/
 │    ├── constants/       # App-wide constants
 │    ├── theme/           # Theme & colors
 │    ├── services/        # Firebase services (Auth, Firestore)
 │    └── utils/           # Helpers, validators
 │
 ├── models/               # Data models (User, Shop, Product, Order, Cart)
 │
 ├── screens/
 │    ├── auth/            # Splash, Login, OTP, Role Redirect
 │    ├── user/            # Home, Shops, Cart, Orders, Profile
 │    ├── admin/           # Dashboard, Products, Orders
 │    ├── delivery/        # Delivery Dashboard
 │    └── owner/           # Owner Dashboard, All Users/Shops/Orders
 │
 ├── widgets/              # Reusable widgets (ProductCard, ShopCard, OrderCard, etc.)
 │
 └── providers/            # State management (Auth, Cart, Order, Shop)
```

## Authentication Flow

1. User enters phone number
2. Firebase sends OTP via SMS
3. User verifies OTP
4. Role fetched from Firestore
5. Redirect based on role:
   - `user` → User Home
   - `admin` → Admin Dashboard
   - `delivery` → Delivery Dashboard
   - `owner` → Owner Dashboard

## Firebase Collections

| Collection | Description |
|-----------|-------------|
| `users` | User profiles with role-based access |
| `shops` | Shop details and metadata |
| `products` | Product catalog per shop |
| `orders` | Order records with status tracking |

## Getting Started

### Prerequisites
- Flutter SDK (3.12+)
- Firebase project configured
- Android Studio / VS Code

### Setup

1. Clone the repository:
```bash
git clone https://github.com/sharan718/sindhanur-mart.git
cd sindhanur-mart
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable **Phone Authentication**
   - Create Firestore database
   - Download `google-services.json` (Android) → place in `android/app/`
   - Download `GoogleService-Info.plist` (iOS) → place in `ios/Runner/`
   - Run `flutterfire configure` (recommended)

4. Run the app:
```bash
flutter run
```

## Theme

| Color | Hex | Usage |
|-------|-----|-------|
| Primary (Green) | `#4CAF50` | Main brand color |
| Secondary (White) | `#FFFFFF` | Surfaces |
| Accent (Orange) | `#FF9800` | CTAs, FABs |

## Development Phases

### Phase 1 (Current)
- [x] Firebase setup & authentication
- [x] Role-based routing
- [x] User home screen & product listing
- [x] Cart system & order placement
- [x] Admin product management
- [x] Admin order management
- [x] Delivery dashboard
- [x] Owner super-admin panel

### Phase 2 (Planned)
- [ ] Payment integration (Razorpay)
- [ ] Push notifications (FCM)
- [ ] Live delivery tracking (Google Maps)
- [ ] Search functionality

### Phase 3 (Future)
- [ ] AI product recommendations
- [ ] Coupons & referral system
- [ ] Wallet system
- [ ] Multi-vendor support
- [ ] Subscription plans for shops

## License

This project is proprietary software for Sindhanur Mart.
