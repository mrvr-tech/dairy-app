# 🥛 Milk Dairy App - Developer Setup Guide

## Prerequisites

- **Flutter SDK**: Version 3.16.0 or higher
- **Android Studio** or **Xcode** (for mobile development)
- **Node.js**: Version 16+ (for Admin Panel)
- **Supabase Account**: Create at https://supabase.com
- **VS Code** or any Dart-compatible IDE

## Phase 1 Setup (Current)

### Step 1: Flutter App Setup

#### 1.1 Clone or Create Flutter Project
```bash
# If creating from scratch
flutter create milk_dairy_flutter
cd milk_dairy_flutter
```

#### 1.2 Install Dependencies
```bash
flutter pub get
```

#### 1.3 Configure Supabase
1. Create a project at https://supabase.com
2. Go to Settings → API
3. Copy your:
   - Project URL
   - Anon (Public) Key

#### 1.4 Create `.env` file
Create `.env` file in `milk_dairy_flutter/` root:
```
SUPABASE_URL=your_project_url
SUPABASE_ANON_KEY=your_anon_key
```

#### 1.5 Run the App
```bash
# iOS
flutter run -d iPhone

# Android
flutter run -d android

# Web (for testing)
flutter run -d web
```

### Step 2: Supabase Backend Setup

#### 2.1 Create Database Tables
1. Go to Supabase Dashboard
2. Navigate to SQL Editor
3. Create a new query
4. Copy the entire content from `supabase/migrations/001_initial_schema.sql`
5. Execute the query

#### 2.2 Enable Authentication
1. Go to Authentication → Providers
2. Enable Phone Auth (OTP)
3. Configure SMS provider (Twilio or other)

#### 2.3 Set Up Storage (Optional)
1. Go to Storage
2. Create buckets for:
   - `user_profiles` (for profile pictures)
   - `documents` (for bills/reports)

### Step 3: Admin Panel Setup (Optional for Phase 1)

```bash
cd admin_panel
npm install
npm run dev
```

Visit `http://localhost:5173` to access the admin panel.

## Development Workflow

### 1. Create a Feature Branch
```bash
git checkout -b feature/farmer-milk-entry
```

### 2. Create Screen
```bash
# Create in lib/screens/{feature}/
# Example: lib/screens/farmer/milk_entry_screen.dart
```

### 3. Create Model
```bash
# Update lib/models/models.dart
# Or create separate model file
```

### 4. Create Service
```bash
# Update lib/services/database_service.dart
# Or create separate service file
```

### 5. Test Locally
```bash
flutter run
```

### 6. Commit and Push
```bash
git add .
git commit -m "feat: add farmer milk entry screen"
git push origin feature/farmer-milk-entry
```

## Project Structure Reference

```
milk-dairy/
├── milk_dairy_flutter/
│   ├── lib/
│   │   ├── main.dart                 # Entry point
│   │   ├── models/
│   │   │   └── models.dart          # All data models
│   │   ├── services/
│   │   │   ├── auth_service.dart    # Authentication
│   │   │   └── database_service.dart # DB operations
│   │   ├── screens/
│   │   │   ├── auth/
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── register_screen.dart
│   │   │   ├── farmer/
│   │   │   │   ├── farmer_dashboard.dart
│   │   │   │   └── milk_entry_screen.dart
│   │   │   ├── customer/
│   │   │   │   ├── customer_dashboard.dart
│   │   │   │   └── order_screen.dart
│   │   │   └── admin/
│   │   │       ├── admin_dashboard.dart
│   │   │       ├── farmer_management.dart
│   │   │       └── reports_screen.dart
│   │   ├── widgets/
│   │   │   ├── custom_card.dart
│   │   │   ├── custom_button.dart
│   │   │   └── custom_dialog.dart
│   │   └── utils/
│   │       ├── theme.dart
│   │       └── constants.dart
│   ├── pubspec.yaml
│   └── .env
├── supabase/
│   ├── migrations/
│   │   └── 001_initial_schema.sql
│   └── .env.example
├── admin_panel/
│   ├── src/
│   │   ├── pages/
│   │   ├── components/
│   │   ├── App.jsx
│   │   └── main.jsx
│   └── package.json
└── docs/
```

## API Integration Guide

### Authentication
```dart
// Login with OTP
final authService = AuthService();
await authService.loginWithOTP('+919876543210');

// Verify OTP
await authService.verifyOTP('+919876543210', '123456');
```

### Database Operations
```dart
// Get user's milk collections
final dbService = DatabaseService();
final collections = await dbService.getMilkCollectionsByFarmer(
  farmerId: userId,
  startDate: DateTime(2024, 1, 1),
  endDate: DateTime(2024, 1, 31),
);

// Add milk collection
await dbService.addMilkCollection(
  farmerId: userId,
  quantityLitre: 25.5,
  fatPercent: 4.2,
  snfPercent: 8.5,
  rate: 52.0,
  amount: 1326.0,
  date: DateTime.now(),
);
```

## Rate Calculation Formula

```
Formula: Amount = Quantity × Rate

Rate Calculation:
Base Rate = 50 (for standard FAT)
Additional = (FAT% - 3.5) × 5 + (SNF% - 8) × 2

Example:
- Quantity: 25 litre
- FAT: 4.2%
- SNF: 8.5%

Rate = 50 + (4.2 - 3.5) × 5 + (8.5 - 8) × 2
     = 50 + 3.5 + 1
     = 54.5

Amount = 25 × 54.5 = 1362.5 ₹
```

## Testing Locally

### Test Data
- **Farmer User**: +919876543210
- **Customer User**: +919876543211
- **Admin User**: +919876543212

### Common Test Scenarios
1. **Milk Entry**: Submit daily milk with various FAT/SNF values
2. **Payment Tracking**: Check debit/credit transactions
3. **Dashboard Stats**: Verify totals calculation
4. **Role-based Access**: Test different screens per role

## Troubleshooting

### Issue: Supabase Connection Error
```
Solution:
1. Verify .env variables
2. Check internet connectivity
3. Check Supabase project status
```

### Issue: OTP Not Received
```
Solution:
1. Check phone number format: +91XXXXXXXXXX
2. Verify SMS provider is configured
3. Check Supabase logs
```

### Issue: Widget Not Building
```
Solution:
1. Run: flutter clean
2. Run: flutter pub get
3. Run: flutter run
```

## Deployment Checklist (Phase 3)

- [ ] Remove debug prints
- [ ] Update version in pubspec.yaml
- [ ] Complete localization (Marathi/Hindi)
- [ ] Test on physical devices
- [ ] Run flutter analyze
- [ ] Create release builds
- [ ] Sign APK/IPA
- [ ] Upload to Play Store/App Store

## Useful Commands

```bash
# Flutter Commands
flutter pub get              # Get dependencies
flutter clean                # Clean build
flutter run                  # Run app
flutter build apk            # Build Android APK
flutter build ios            # Build iOS
flutter doctor               # Check environment
flutter analyze              # Analyze code
flutter pub upgrade          # Update dependencies

# Supabase CLI (if installed)
supabase migration new <name>    # Create new migration
supabase db pull                  # Pull remote schema
supabase db push                  # Push local changes
```

## Resources

- **Flutter Docs**: https://docs.flutter.dev
- **Supabase Docs**: https://supabase.com/docs
- **Dart Docs**: https://dart.dev/guides
- **Provider Package**: https://pub.dev/packages/provider
- **Supabase Flutter**: https://pub.dev/packages/supabase_flutter

## Support

For issues or questions:
1. Check this guide
2. See Troubleshooting section
3. Check Supabase documentation
4. Create GitHub issue in repository

---

**Last Updated**: April 2026
**Version**: 1.0.0
