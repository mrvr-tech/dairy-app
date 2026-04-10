import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/models.dart';

class AuthService extends ChangeNotifier {
  final _supabase = Supabase.instance.client;
  DairyUser? _currentUser;
  bool _isLoading = true;
  String? _errorMessage;

  DairyUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  UserRole? get userRole => _currentUser?.role;
  String? get errorMessage => _errorMessage;

  AuthService() {
    _initializeAuth();
  }

  void _initializeAuth() {
    // Check if user is already logged in
    _supabase.auth.onAuthStateChange.listen((data) {
      if (data.session != null) {
        _loadUserProfile(data.session!.user.id);
      } else {
        _currentUser = null;
      }
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> _loadUserProfile(String userId) async {
    try {
      final response =
          await _supabase.from('users').select().eq('id', userId).single();

      _currentUser = DairyUser.fromJson(response);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error loading user profile: $e');
    }
    notifyListeners();
  }

  Future<bool> loginWithOTP(String mobile) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _supabase.auth.signInWithOtp(
        phone: mobile,
        shouldCreateUser: true,
      );

      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error sending OTP: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> verifyOTP(String mobile, String otp) async {
    try {
      _isLoading = true;
      notifyListeners();

      final response = await _supabase.auth.verifyOTP(
        phone: mobile,
        token: otp,
        type: OtpType.sms,
      );

      if (response.session != null) {
        // Create user profile if doesn't exist
        final userId = response.session!.user.id;
        await _supabase.from('users').upsert({
          'id': userId,
          'mobile': mobile,
          'name': mobile, // Default name
          'role': 'customer', // Default role
          'address': '',
          'is_active': true,
        });

        await _loadUserProfile(userId);
        _errorMessage = null;
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error verifying OTP: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> registerUser({
    required String name,
    required String mobile,
    required UserRole role,
    required String address,
    String? email,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final userId = _supabase.auth.currentUser!.id;

      await _supabase.from('users').update({
        'name': name,
        'role': role.toString().split('.').last,
        'address': address,
        'email': email,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', userId);

      await _loadUserProfile(userId);
      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error registering user: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
      _currentUser = null;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error logging out: $e');
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String address,
    String? email,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final userId = _supabase.auth.currentUser!.id;

      await _supabase.from('users').update({
        'name': name,
        'address': address,
        'email': email,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', userId);

      await _loadUserProfile(userId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
