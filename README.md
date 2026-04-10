# 🥛 Milk Dairy App - Professional Edition

A comprehensive dairy management system automating milk collection, distribution, billing, and payment processes for farmers, customers, and administrators.

## ✨ Features

### 👨‍🌾 Farmer Module
- Daily milk submission with Fat/SNF entry
- Automatic rate calculation based on quality
- Payment history tracking
- Mobile-first friendly interface

### 🧑‍🤝‍🧑 Customer Module
- Order daily/alternate day milk
- Monthly subscription plans
- Delivery tracking
- Bill & payment history
- Pause/Resume option

### 👨‍💼 Admin Panel
- Farmer management
- Customer management
- Real-time milk collection dashboard
- Automated billing system
- Daily/Monthly reports
- Payment tracking

## 🛠️ Tech Stack

| Component | Technology |
|-----------|-----------|
| Mobile App | Flutter |
| Backend | Supabase + PostgreSQL |
| Admin Panel | React.js |
| State Management | Provider |
| Database | PostgreSQL |

## 📱 Project Structure

```
milk-dairy/
├── milk_dairy_flutter/
│   ├── lib/
│   │   ├── screens/
│   │   │   ├── auth/
│   │   │   ├── farmer/
│   │   │   ├── customer/
│   │   │   └── admin/
│   │   ├── models/
│   │   ├── services/
│   │   ├── widgets/
│   │   └── utils/
│   └── pubspec.yaml
├── supabase/
│   ├── migrations/
│   └── config/
├── admin_panel/
│   └── src/
└── docs/
```

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (Latest)
- Supabase Account
- Node.js 16+ (for Admin Panel)

### Installation

#### 1. Flutter App
```bash
cd milk_dairy_flutter
flutter pub get
flutter run
```

#### 2. Supabase Backend
```bash
# Create project at supabase.com
# Run migrations in SQL editor
# Copy credentials to .env file
```

#### 3. Admin Panel
```bash
cd admin_panel
npm install
npm start
```

## 📊 Database Schema

### Users Table
```sql
- id (UUID, PK)
- name (String)
- mobile (String, Unique)
- email (String)
- role (farmer/customer/admin)
- address (String)
- created_at (Timestamp)
```

### Milk_Collection Table
```sql
- id (UUID, PK)
- farmer_id (FK)
- quantity_litre (Float)
- fat_percent (Float)
- snf_percent (Float)
- rate (Float)
- amount (Float)
- date (Date)
```

### Customers Table
```sql
- id (UUID, PK)
- name (String)
- plan (daily/alternate/monthly)
- quantity (Float)
- address (String)
- status (active/paused)
```

### Orders Table
```sql
- id (UUID, PK)
- customer_id (FK)
- quantity (Float)
- date (Date)
- status (pending/delivered)
```

### Payments Table
```sql
- id (UUID, PK)
- user_id (FK)
- amount (Float)
- type (credit/debit)
- method (cash/upi/online)
- date (Date)
```

## 🎨 Design System

### Colors
- **Primary**: #2E7D32 (Green)
- **Background**: #FFFFFF (White)
- **Accent**: #81C784 (Light Green)
- **Text**: #212121 (Dark Grey)

### Typography
- **Heading**: Poppins Bold
- **Body**: Roboto Regular

## 💻 Development Guidelines

### State Management
- Use Provider for simple state
- Use BLoC for complex flows
- Implement offline-first architecture

### API Integration
- All API calls through Supabase SDK
- Implement retry logic
- Use real-time listeners for updates

### Localization
- Support English, Marathi, Hindi
- Use intl package

### Testing
- Unit tests for models & services
- Widget tests for UI components
- Integration tests for flows

## 📈 Development Roadmap

### Phase 1 (Weeks 1-4) ✅
- [x] Project setup
- [ ] Authentication (OTP)
- [ ] Farmer milk entry
- [ ] Dashboard

### Phase 2 (Weeks 5-8)
- [ ] Payment system
- [ ] Customer orders
- [ ] Reports

### Phase 3 (Weeks 9-12)
- [ ] Admin panel
- [ ] Notifications
- [ ] AI predictions

## 🔐 Security

- Phone OTP authentication
- Row-level security policies
- Encrypted sensitive data
- Rate limiting on APIs

## 📞 Support

For issues or questions, create an issue in the repository.

## 📄 License

MIT License - See LICENSE file for details

---

**Version**: 1.0.0  
**Last Updated**: April 2026
