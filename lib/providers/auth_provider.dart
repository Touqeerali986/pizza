import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../constants/app_constants.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    _loadUserFromStorage();
  }

  Future<void> _loadUserFromStorage() async {
    try {
      _isLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(AppConstants.userInfo);

      if (userJson != null) {
        // In a real app, you would parse the JSON and create User object
        // For now, we'll simulate authentication
        _isAuthenticated = true;
        _user = User(
          id: 'demo_user',
          name: 'John Doe',
          email: 'john.doe@example.com',
          phone: '+1234567890',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to load user data';
      notifyListeners();
    }
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // In a real app, you would make an API call to your backend
      // For demo purposes, we'll create a mock user
      _user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        phone: phone,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _isAuthenticated = true;
      await _saveUserToStorage();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Sign up failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // In a real app, you would validate credentials with your backend
      // For demo purposes, we'll accept any email/password
      if (email.isNotEmpty && password.isNotEmpty) {
        _user = User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: email.split('@')[0],
          email: email,
          phone: '+1234567890',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        _isAuthenticated = true;
        await _saveUserToStorage();

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Login failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> loginWithPhone({
    required String phone,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      if (phone.isNotEmpty && password.isNotEmpty) {
        _user = User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: 'User',
          email: 'user@example.com',
          phone: phone,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        _isAuthenticated = true;
        await _saveUserToStorage();

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Login failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> forgotPassword({required String email}) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // In a real app, you would send a password reset email
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to send reset email: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // In a real app, you would verify OTP and update password
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Password reset failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      if (_user != null) {
        _user = _user!.copyWith(
          name: name,
          email: email,
          phone: phone,
          updatedAt: DateTime.now(),
        );
        await _saveUserToStorage();
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Profile update failed: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      _isLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(AppConstants.userInfo);
      await prefs.remove(AppConstants.userToken);

      _user = null;
      _isAuthenticated = false;
      _errorMessage = null;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Logout failed: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> _saveUserToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // In a real app, you would save the user as JSON
      await prefs.setString(AppConstants.userInfo, 'demo_user_logged_in');
      await prefs.setString(AppConstants.userToken, 'demo_token');
    } catch (e) {
      _errorMessage = 'Failed to save user data';
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
