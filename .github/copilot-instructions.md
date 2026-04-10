# Milk Dairy App - Development Guide

## Project Overview
A complete professional dairy management system with three user roles: Farmers, Customers, and Admin. Features milk collection tracking, automated billing, payment management, and comprehensive reporting.

## Tech Stack
- **Frontend**: Flutter (iOS/Android)
- **Backend**: Supabase (PostgreSQL + Real-time SDK)
- **Admin Panel**: React.js
- **Database**: PostgreSQL

## Development Phases

### Phase 1 (Current) ✅
- [ ] Authentication system (Farmer/Customer/Admin)
- [ ] Milk collection entry
- [ ] Basic dashboard
- [ ] User profiles

### Phase 2
- [ ] Payment system
- [ ] Customer subscription orders
- [ ] Reports generation

### Phase 3
- [ ] Admin web panel
- [ ] Push notifications
- [ ] Advanced analytics

## Project Structure
```
milk-dairy/
├── milk_dairy_flutter/          # Flutter mobile app
│   ├── lib/
│   │   ├── screens/             # UI screens
│   │   ├── models/              # Data models
│   │   ├── services/            # Business logic
│   │   ├── widgets/             # Reusable widgets
│   │   └── utils/               # Utilities & constants
│   └── pubspec.yaml
├── supabase/                     # Backend setup
│   ├── migrations/              # SQL migrations
│   └── config/
├── admin_panel/                 # React admin dashboard
└── docs/                        # Documentation
```

## Getting Started

### Flutter Setup
1. Install Flutter SDK from https://flutter.dev
2. Navigate to `milk_dairy_flutter` folder
3. Run: `flutter pub get`
4. Configure Supabase credentials in `.env`
5. Run: `flutter run`

### Supabase Setup
1. Create Supabase project at https://supabase.com
2. Run migrations from `supabase/migrations`
3. Enable authentication (Phone OTP)
4. Update Supabase URL and key in Flutter app

### Database Tables
- Users (Farmers, Customers, Admins)
- Milk_Collection (daily entries)
- Customers (subscription management)
- Orders (customer orders)
- Payments (payment history)

## Development Guidelines
- Use Provider for state management
- Follow BLoC pattern for complex logic
- Implement offline-first architecture
- Use green (#2E7D32) as primary color
- Support Marathi/Hindi language

## Key Features
🥛 Milk Collection - Farmer can log daily milk with FAT/SNF
💰 Auto Billing - Amount calculated based on FAT percentage
📊 Dashboard - Real-time stats for Admin
💳 Payments - Credit/Debit tracking
📅 Subscriptions - Customer milk delivery plans

