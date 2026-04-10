// Database Models for Milk Dairy App

class DairyUser {
  final String id;
  final String name;
  final String mobile;
  final String? email;
  final UserRole role;
  final String address;
  final DateTime createdAt;
  final bool isActive;

  DairyUser({
    required this.id,
    required this.name,
    required this.mobile,
    this.email,
    required this.role,
    required this.address,
    required this.createdAt,
    this.isActive = true,
  });

  factory DairyUser.fromJson(Map<String, dynamic> json) {
    return DairyUser(
      id: json['id'],
      name: json['name'],
      mobile: json['mobile'],
      email: json['email'],
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
      ),
      address: json['address'],
      createdAt: DateTime.parse(json['created_at']),
      isActive: json['is_active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'email': email,
      'role': role.toString().split('.').last,
      'address': address,
      'created_at': createdAt.toIso8601String(),
      'is_active': isActive,
    };
  }
}

enum UserRole { farmer, customer, admin }

class MilkCollection {
  final String id;
  final String farmerId;
  final double quantityLitre;
  final double fatPercent;
  final double snfPercent;
  final double rate;
  final double amount;
  final DateTime date;
  final DateTime createdAt;

  MilkCollection({
    required this.id,
    required this.farmerId,
    required this.quantityLitre,
    required this.fatPercent,
    required this.snfPercent,
    required this.rate,
    required this.amount,
    required this.date,
    required this.createdAt,
  });

  factory MilkCollection.fromJson(Map<String, dynamic> json) {
    return MilkCollection(
      id: json['id'],
      farmerId: json['farmer_id'],
      quantityLitre: (json['quantity_litre'] as num).toDouble(),
      fatPercent: (json['fat_percent'] as num).toDouble(),
      snfPercent: (json['snf_percent'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'farmer_id': farmerId,
      'quantity_litre': quantityLitre,
      'fat_percent': fatPercent,
      'snf_percent': snfPercent,
      'rate': rate,
      'amount': amount,
      'date': date.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class Customer {
  final String id;
  final String name;
  final String mobile;
  final String address;
  final SubscriptionPlan plan;
  final double quantity;
  final bool isPaused;
  final DateTime createdAt;

  Customer({
    required this.id,
    required this.name,
    required this.mobile,
    required this.address,
    required this.plan,
    required this.quantity,
    this.isPaused = false,
    required this.createdAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      name: json['name'],
      mobile: json['mobile'],
      address: json['address'],
      plan: SubscriptionPlan.values.firstWhere(
        (e) => e.toString().split('.').last == json['plan'],
      ),
      quantity: (json['quantity'] as num).toDouble(),
      isPaused: json['is_paused'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'address': address,
      'plan': plan.toString().split('.').last,
      'quantity': quantity,
      'is_paused': isPaused,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

enum SubscriptionPlan { daily, alternate, monthly }

class Order {
  final String id;
  final String customerId;
  final double quantity;
  final DateTime date;
  final OrderStatus status;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.customerId,
    required this.quantity,
    required this.date,
    required this.status,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      customerId: json['customer_id'],
      quantity: (json['quantity'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_id': customerId,
      'quantity': quantity,
      'date': date.toIso8601String(),
      'status': status.toString().split('.').last,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

enum OrderStatus { pending, confirmed, delivered, cancelled }

class Payment {
  final String id;
  final String userId;
  final double amount;
  final PaymentType type;
  final PaymentMethod method;
  final String? description;
  final DateTime date;
  final DateTime createdAt;

  Payment({
    required this.id,
    required this.userId,
    required this.amount,
    required this.type,
    required this.method,
    this.description,
    required this.date,
    required this.createdAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      userId: json['user_id'],
      amount: (json['amount'] as num).toDouble(),
      type: PaymentType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
      ),
      method: PaymentMethod.values.firstWhere(
        (e) => e.toString().split('.').last == json['method'],
      ),
      description: json['description'],
      date: DateTime.parse(json['date']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'amount': amount,
      'type': type.toString().split('.').last,
      'method': method.toString().split('.').last,
      'description': description,
      'date': date.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}

enum PaymentType { credit, debit }

enum PaymentMethod { cash, upi, online }

class DashboardStats {
  final double totalMilkToday;
  final double totalIncome;
  final double pendingPayments;
  final int activeFarmers;
  final int activeCustomers;

  DashboardStats({
    required this.totalMilkToday,
    required this.totalIncome,
    required this.pendingPayments,
    required this.activeFarmers,
    required this.activeCustomers,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalMilkToday: (json['total_milk_today'] as num).toDouble(),
      totalIncome: (json['total_income'] as num).toDouble(),
      pendingPayments: (json['pending_payments'] as num).toDouble(),
      activeFarmers: json['active_farmers'] ?? 0,
      activeCustomers: json['active_customers'] ?? 0,
    );
  }
}
