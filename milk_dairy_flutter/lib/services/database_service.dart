import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/models.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  final _supabase = Supabase.instance.client;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  // ===== MILK COLLECTION METHODS =====

  Future<List<MilkCollection>> getMilkCollectionsByFarmer(
    String farmerId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final response = await _supabase
          .from('milk_collection')
          .select()
          .eq('farmer_id', farmerId)
          .gte('date', startDate.toIso8601String())
          .lte('date', endDate.toIso8601String())
          .order('date', ascending: false);

      return (response as List)
          .map((item) => MilkCollection.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Error fetching milk collections: $e');
      rethrow;
    }
  }

  Future<MilkCollection?> addMilkCollection({
    required String farmerId,
    required double quantityLitre,
    required double fatPercent,
    required double snfPercent,
    required double rate,
    required double amount,
    required DateTime date,
  }) async {
    try {
      final response = await _supabase
          .from('milk_collection')
          .insert({
        'farmer_id': farmerId,
        'quantity_litre': quantityLitre,
        'fat_percent': fatPercent,
        'snf_percent': snfPercent,
        'rate': rate,
        'amount': amount,
        'date': date.toIso8601String(),
        'created_at': DateTime.now().toIso8601String(),
      }).select();

      if (response.isNotEmpty) {
        return MilkCollection.fromJson(response[0]);
      }
      return null;
    } catch (e) {
      debugPrint('Error adding milk collection: $e');
      rethrow;
    }
  }

  Future<double> getTodaysMilkTotal() async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final response = await _supabase
          .from('milk_collection')
          .select('quantity_litre')
          .gte('date', startOfDay.toIso8601String())
          .lt('date', endOfDay.toIso8601String());

      double total = 0;
      for (var item in response) {
        total += (item['quantity_litre'] as num).toDouble();
      }
      return total;
    } catch (e) {
      debugPrint('Error getting todays milk total: $e');
      return 0;
    }
  }

  // ===== CUSTOMER METHODS =====

  Future<List<Customer>> getAllCustomers() async {
    try {
      final response = await _supabase
          .from('customers')
          .select()
          .eq('is_active', true);

      return (response as List)
          .map((item) => Customer.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Error fetching customers: $e');
      rethrow;
    }
  }

  Future<Customer?> addCustomer({
    required String name,
    required String mobile,
    required String address,
    required SubscriptionPlan plan,
    required double quantity,
  }) async {
    try {
      final response = await _supabase
          .from('customers')
          .insert({
        'name': name,
        'mobile': mobile,
        'address': address,
        'plan': plan.toString().split('.').last,
        'quantity': quantity,
        'is_paused': false,
        'created_at': DateTime.now().toIso8601String(),
      }).select();

      if (response.isNotEmpty) {
        return Customer.fromJson(response[0]);
      }
      return null;
    } catch (e) {
      debugPrint('Error adding customer: $e');
      rethrow;
    }
  }

  // ===== ORDERS METHODS =====

  Future<List<Order>> getOrdersByCustomer(String customerId) async {
    try {
      final response = await _supabase
          .from('orders')
          .select()
          .eq('customer_id', customerId)
          .order('date', ascending: false);

      return (response as List)
          .map((item) => Order.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Error fetching orders: $e');
      rethrow;
    }
  }

  Future<Order?> createOrder({
    required String customerId,
    required double quantity,
    required DateTime date,
  }) async {
    try {
      final response = await _supabase
          .from('orders')
          .insert({
        'customer_id': customerId,
        'quantity': quantity,
        'date': date.toIso8601String(),
        'status': 'pending',
        'created_at': DateTime.now().toIso8601String(),
      }).select();

      if (response.isNotEmpty) {
        return Order.fromJson(response[0]);
      }
      return null;
    } catch (e) {
      debugPrint('Error creating order: $e');
      rethrow;
    }
  }

  // ===== PAYMENT METHODS =====

  Future<List<Payment>> getPaymentsByUser(String userId) async {
    try {
      final response = await _supabase
          .from('payments')
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false);

      return (response as List)
          .map((item) => Payment.fromJson(item))
          .toList();
    } catch (e) {
      debugPrint('Error fetching payments: $e');
      rethrow;
    }
  }

  Future<Payment?> addPayment({
    required String userId,
    required double amount,
    required PaymentType type,
    required PaymentMethod method,
    String? description,
  }) async {
    try {
      final response = await _supabase
          .from('payments')
          .insert({
        'user_id': userId,
        'amount': amount,
        'type': type.toString().split('.').last,
        'method': method.toString().split('.').last,
        'description': description,
        'date': DateTime.now().toIso8601String(),
        'created_at': DateTime.now().toIso8601String(),
      }).select();

      if (response.isNotEmpty) {
        return Payment.fromJson(response[0]);
      }
      return null;
    } catch (e) {
      debugPrint('Error adding payment: $e');
      rethrow;
    }
  }

  // ===== DASHBOARD STATS =====

  Future<DashboardStats> getDashboardStats() async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      // Get today's milk total
      final milkResponse = await _supabase
          .from('milk_collection')
          .select('quantity_litre, amount')
          .gte('date', startOfDay.toIso8601String())
          .lt('date', endOfDay.toIso8601String());

      double totalMilk = 0;
      double totalIncome = 0;

      for (var item in milkResponse) {
        totalMilk += (item['quantity_litre'] as num).toDouble();
        totalIncome += (item['amount'] as num).toDouble();
      }

      // Get pending payments
      final paymentResponse = await _supabase
          .from('payments')
          .select('amount')
          .eq('type', 'debit');

      double pendingPayments = 0;
      for (var item in paymentResponse) {
        pendingPayments += (item['amount'] as num).toDouble();
      }

      // Get active counts
      final farmersCount = await _supabase
          .from('users')
          .select('id', const FetchOptions(count: CountOption.exact))
          .eq('role', 'farmer')
          .eq('is_active', true);

      final customersCount = await _supabase
          .from('customers')
          .select('id', const FetchOptions(count: CountOption.exact))
          .eq('is_active', true);

      return DashboardStats(
        totalMilkToday: totalMilk,
        totalIncome: totalIncome,
        pendingPayments: pendingPayments,
        activeFarmers: farmersCount.count ?? 0,
        activeCustomers: customersCount.count ?? 0,
      );
    } catch (e) {
      debugPrint('Error fetching dashboard stats: $e');
      rethrow;
    }
  }
}
