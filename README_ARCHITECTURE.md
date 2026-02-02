# RentOS - Rental Management Platform

A production-ready Flutter mobile application for rental management with payments, deposits, maintenance, and tenant verification.

## 🏗️ Architecture

**Framework:** Flutter with GetX

**Pattern:** MVC (Model-View-Controller)

- **Models:** Plain Dart classes holding data
- **Views:** Stateless Flutter UI widgets using `Obx()` for reactive updates
- **Controllers:** `GetxController` classes with business logic and observable state

## 🎨 Design Philosophy

- **Fintech-style UI** - Clean, calm, trustworthy banking app feel
- **Material 3** - Modern Material Design 3 components
- **Light mode only** - Professional and clear
- **No flashy animations** - Focus on clarity and usability

## 📁 Project Structure

```
lib/
├── core/
│   ├── theme/
│   │   ├── app_colors.dart          # Color palette
│   │   └── app_theme.dart           # Material 3 theme
│   ├── widgets/
│   │   ├── info_card.dart           # Reusable card widget
│   │   ├── status_badge.dart        # Status badge widget
│   │   └── primary_button.dart      # Primary button widget
│   └── bindings/
│       └── app_bindings.dart        # Initial dependency injection
│
├── features/
│   ├── splash/
│   │   ├── splash_view.dart
│   │   └── splash_controller.dart
│   │
│   ├── auth/
│   │   ├── model/
│   │   │   └── user_model.dart
│   │   ├── view/
│   │   │   ├── login_view.dart
│   │   │   └── otp_view.dart
│   │   └── controller/
│   │       └── auth_controller.dart
│   │
│   └── tenant/
│       ├── home/
│       │   ├── model/
│       │   │   ├── rent_model.dart
│       │   │   └── deposit_model.dart
│       │   ├── view/
│       │   │   └── home_view.dart
│       │   └── controller/
│       │       └── home_controller.dart
│       │
│       ├── payments/
│       │   ├── model/
│       │   │   └── payment_model.dart
│       │   ├── view/
│       │   │   ├── payments_view.dart
│       │   │   └── pay_rent_view.dart
│       │   └── controller/
│       │       └── payments_controller.dart
│       │
│       ├── property/
│       │   ├── model/
│       │   │   └── property_model.dart
│       │   ├── view/
│       │   │   └── property_view.dart
│       │   └── controller/
│       │       └── property_controller.dart
│       │
│       ├── maintenance/
│       │   ├── model/
│       │   │   └── maintenance_model.dart
│       │   ├── view/
│       │   │   └── maintenance_view.dart
│       │   └── controller/
│       │       └── maintenance_controller.dart
│       │
│       ├── profile/
│       │   ├── model/
│       │   │   └── profile_model.dart
│       │   ├── view/
│       │   │   └── profile_view.dart
│       │   └── controller/
│       │       └── profile_controller.dart
│       │
│       └── main_app/
│           ├── view/
│           │   └── main_app_view.dart
│           └── controller/
│               └── main_app_controller.dart
│
├── routes/
│   ├── app_routes.dart              # Route constants
│   └── app_pages.dart               # GetX page configuration
│
└── main.dart                        # App entry point
```

## ✨ Features

### 🏠 Home
- Current rent status (Paid/Due)
- Security deposit information (Safe in Escrow)
- Quick actions: Pay Rent, Raise Maintenance

### 💳 Payments
- Month-wise rent payment history
- Payment status badges
- Transaction IDs
- Download receipts

### 🏢 Property
- Property details (name, address, room type)
- Lease information (start/end dates)
- Amenities list
- Move-in photos access

### 🔧 Maintenance
- View all maintenance tickets
- Ticket status (Open/Resolved)
- Raise new maintenance requests
- Category and priority tags

### 👤 Profile
- User information
- KYC verification status
- Rent Passport score (credit-like scoring)
- Settings and logout

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.8.0 or higher
- Dart 3.0 or higher

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd rentos
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📱 App Flow

```
Splash (2s) → Login (Phone) → OTP Verification → Main App
                                                      ↓
                                          ┌──────────┴──────────┐
                                          ↓                     ↓
                                    Bottom Navigation
                                          │
                    ┌─────────────┬───────┼───────┬───────────┬──────────┐
                    ↓             ↓       ↓       ↓           ↓          ↓
                  Home       Payments  Property  Support   Profile
                    │             │
                    ├→ Pay Rent   └→ Pay Rent (same screen)
                    └→ Raise Issue
```

## 🎨 Theme Colors

| Color | Hex | Usage |
|-------|-----|-------|
| Primary | `#1E40AF` | Buttons, links, highlights |
| Background | `#F9FAFB` | App background |
| Success | `#10B981` | Paid status, verified |
| Warning | `#F59E0B` | Pending status |
| Error | `#EF4444` | Due status, errors |

## 🧪 Testing

### Dummy Data
The app currently uses dummy data for all features. Here's how to test:

#### Login
- Enter any 10-digit phone number
- Click Continue
- Enter any OTP (4+ digits)
- You'll be logged in as "John Doe"

#### Pay Rent
- Navigate to Home → Pay Rent
- Click Pay button
- Payment will be processed (simulated 2s delay)
- Payment history will update

#### Raise Maintenance
- Navigate to Support tab
- Click "Raise New Request"
- Fill in title, description, category
- Submit

## 🔌 Backend Integration (Ready for FastAPI)

All controllers are structured to easily integrate with a REST API. Example:

```dart
// Current (Dummy)
Future<void> loadHomeData() async {
  isLoading.value = true;
  await Future.delayed(const Duration(milliseconds: 500));
  currentRent.value = RentModel(...); // Dummy data
  isLoading.value = false;
}

// With API (Future)
Future<void> loadHomeData() async {
  isLoading.value = true;
  try {
    final response = await apiService.get('/tenant/rent/current');
    currentRent.value = RentModel.fromJson(response.data);
  } catch (e) {
    Get.snackbar('Error', 'Failed to load data');
  }
  isLoading.value = false;
}
```

## 📦 Dependencies

```yaml
dependencies:
  get: ^4.6.6              # State management, navigation, DI
  pinput: ^5.0.0          # OTP input field
```

## 🔒 MVC Architecture Rules

### ✅ DO
- Keep models plain (data only)
- Use Obx() in views for reactivity
- Put all logic in controllers
- Use Get.find() for controller access
- Use Rx variables for observable state

### ❌ DON'T
- Put logic in UI
- Use setState
- Access API from views
- Use StatefulWidget (unless absolutely necessary)

## 🎯 Next Steps

To make this production-ready:

1. **API Integration**
   - Create API service layer
   - Connect all controllers to FastAPI backend
   - Add error handling

2. **Authentication**
   - Implement real OTP via SMS
   - Add token-based auth
   - Store auth state securely

3. **Payment Gateway**
   - Integrate Razorpay/Stripe
   - Add payment confirmation
   - Receipt generation

4. **File Upload**
   - Maintenance ticket photos
   - Move-in photos upload
   - Document upload for KYC

5. **Notifications**
   - Push notifications for rent due
   - Maintenance status updates
   - Payment confirmations

## 📄 License

This project is proprietary and confidential.

## 👥 Contributors

Built by Senior Flutter Architect using strict MVC + GetX architecture.
