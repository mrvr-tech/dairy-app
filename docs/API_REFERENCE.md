# 🥛 Milk Dairy App - API Reference

## Overview
All API operations are performed through Supabase SDK (PostgreSQL backend with real-time capabilities).

## Base Configuration
```dart
final supabase = Supabase.instance.client;
```

---

## Authentication API

### Login with OTP
```dart
await supabase.auth.signInWithOtp(
  phone: '+919876543210',
  shouldCreateUser: true,
);
```

### Verify OTP
```dart
final response = await supabase.auth.verifyOTP(
  phone: '+919876543210',
  token: '123456',
  type: OtpType.sms,
);
```

### Logout
```dart
await supabase.auth.signOut();
```

### Get Current User
```dart
final user = supabase.auth.currentUser;
```

---

## Users API

### Create User Profile
```dart
await supabase.from('users').insert({
  'id': userId,
  'name': 'John Doe',
  'mobile': '+919876543210',
  'role': 'farmer',
  'address': '123 Main St',
  'email': 'john@example.com',
});
```

### Get User Profile
```dart
final user = await supabase
    .from('users')
    .select()
    .eq('id', userId)
    .single();
```

### Update User Profile
```dart
await supabase
    .from('users')
    .update({
      'name': 'Updated Name',
      'address': 'New Address',
    })
    .eq('id', userId);
```

### Get All Users by Role
```dart
final users = await supabase
    .from('users')
    .select()
    .eq('role', 'farmer')
    .eq('is_active', true);
```

---

## Milk Collection API

### Add Milk Collection
```dart
await supabase
    .from('milk_collection')
    .insert({
      'farmer_id': farmerId,
      'quantity_litre': 25.5,
      'fat_percent': 4.2,
      'snf_percent': 8.5,
      'rate': 54.5,
      'amount': 1389.75,
      'date': DateTime.now().toIso8601String(),
    });
```

### Get Milk Collections (By Date Range)
```dart
final collections = await supabase
    .from('milk_collection')
    .select()
    .eq('farmer_id', farmerId)
    .gte('date', startDate.toIso8601String())
    .lte('date', endDate.toIso8601String())
    .order('date', ascending: false);
```

### Get Today's Milk Total
```dart
final today = DateTime.now();
final startOfDay = DateTime(today.year, today.month, today.day);
final endOfDay = startOfDay.add(Duration(days: 1));

final result = await supabase
    .from('milk_collection')
    .select('quantity_litre')
    .gte('date', startOfDay.toIso8601String())
    .lt('date', endOfDay.toIso8601String());

double total = 0;
for (var item in result) {
  total += item['quantity_litre'];
}
```

### Update Milk Collection
```dart
await supabase
    .from('milk_collection')
    .update({
      'quantity_litre': 26.0,
      'amount': 1417.0,
    })
    .eq('id', collectionId);
```

### Delete Milk Collection
```dart
await supabase
    .from('milk_collection')
    .delete()
    .eq('id', collectionId);
```

---

## Customers API

### Create Customer
```dart
await supabase
    .from('customers')
    .insert({
      'name': 'Raj Kumar',
      'mobile': '+919876543220',
      'address': '456 Oak Ave',
      'plan': 'daily',
      'quantity': 1.5,
    });
```

### Get All Customers
```dart
final customers = await supabase
    .from('customers')
    .select()
    .eq('is_active', true);
```

### Get Specific Customer
```dart
final customer = await supabase
    .from('customers')
    .select()
    .eq('id', customerId)
    .single();
```

### Update Customer
```dart
await supabase
    .from('customers')
    .update({
      'plan': 'alternate',
      'is_paused': false,
    })
    .eq('id', customerId);
```

### Pause Customer Subscription
```dart
await supabase
    .from('customers')
    .update({'is_paused': true})
    .eq('id', customerId);
```

---

## Orders API

### Create Order
```dart
await supabase
    .from('orders')
    .insert({
      'customer_id': customerId,
      'quantity': 1.5,
      'date': DateTime.now().toIso8601String(),
      'status': 'pending',
    });
```

### Get Customer Orders
```dart
final orders = await supabase
    .from('orders')
    .select()
    .eq('customer_id', customerId)
    .order('date', ascending: false);
```

### Update Order Status
```dart
await supabase
    .from('orders')
    .update({'status': 'delivered'})
    .eq('id', orderId);
```

### Get Pending Orders (Admin)
```dart
final pendingOrders = await supabase
    .from('orders')
    .select()
    .eq('status', 'pending')
    .order('date', ascending: true);
```

---

## Payments API

### Add Payment
```dart
await supabase
    .from('payments')
    .insert({
      'user_id': userId,
      'amount': 5000.00,
      'type': 'credit',
      'method': 'cash',
      'description': 'Payment for milk collection',
      'date': DateTime.now().toIso8601String(),
    });
```

### Get User Payments
```dart
final payments = await supabase
    .from('payments')
    .select()
    .eq('user_id', userId)
    .order('date', ascending: false);
```

### Get Payments by Type
```dart
final credits = await supabase
    .from('payments')
    .select()
    .eq('user_id', userId)
    .eq('type', 'credit');
```

### Get Payments by Date Range
```dart
final payments = await supabase
    .from('payments')
    .select()
    .eq('user_id', userId)
    .gte('date', startDate.toIso8601String())
    .lte('date', endDate.toIso8601String())
    .order('date', ascending: false);
```

### Get Total Pending Payments (Admin)
```dart
final result = await supabase
    .from('payments')
    .select('amount')
    .eq('type', 'debit');

double totalPending = 0;
for (var item in result) {
  totalPending += item['amount'];
}
```

---

## Admin Dashboard API

### Get Dashboard Statistics
```dart
final stats = await supabase
    .from('dashboard_stats')
    .select()
    .single();

// Returns:
// - total_milk_today
// - total_income
// - active_farmers
// - active_customers
// - pending_payments
```

### Get Farmer Report (Date Range)
```dart
final farmers = await supabase
    .from('users')
    .select()
    .eq('role', 'farmer')
    .eq('is_active', true);

for (var farmer in farmers) {
  final collections = await supabase
      .from('milk_collection')
      .select()
      .eq('farmer_id', farmer['id'])
      .gte('date', startDate.toIso8601String())
      .lte('date', endDate.toIso8601String());
}
```

### Get Income Report
```dart
final collections = await supabase
    .from('milk_collection')
    .select('amount, date')
    .gte('date', startDate.toIso8601String())
    .lte('date', endDate.toIso8601String())
    .order('date', ascending: false);

double totalIncome = 0;
for (var item in collections) {
  totalIncome += item['amount'];
}
```

---

## Real-Time Listeners (Optional)

### Listen to Milk Collection Changes
```dart
supabase
    .from('milk_collection')
    .stream(primaryKey: ['id'])
    .listen((List<Map<String, dynamic>> data) {
      print('Updated milk collections: $data');
    });
```

### Listen to Payment Changes
```dart
supabase
    .from('payments')
    .on(RealtimeListenTypes.all, ({'eventType', 'new', 'old'}) {
      print('Payment updated: $new');
    })
    .subscribe();
```

---

## Error Handling Pattern

```dart
try {
  final response = await supabase
      .from('users')
      .select()
      .eq('id', userId)
      .single();
} on PostgrestException catch (e) {
  debugPrint('Postgrest error: ${e.message}');
  // Handle Postgres errors
} catch (e) {
  debugPrint('Unexpected error: $e');
  // Handle other errors
}
```

---

## Best Practices

1. **Always use `.select()`** to limit columns retrieved
2. **Use `.single()`** when expecting one row
3. **Use `.order()` and `.limit()`** for pagination
4. **Implement proper error handling** for all API calls
5. **Use real-time listeners** for live data updates
6. **Cache frequently accessed data** in local storage
7. **Validate inputs** before sending to API
8. **Use appropriate query operators**: `eq`, `gte`, `lte`, `like`, `in`, `is`

---

**Last Updated**: April 2026
**Version**: 1.0.0
