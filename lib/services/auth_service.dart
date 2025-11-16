import 'package:flutter/foundation.dart';
import 'package:login_page/models/user_model.dart';

class AuthService extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  // Mock user database (in a real app, this would be a backend API)
  final Map<String, Map<String, dynamic>> _users = {};

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  // Login method
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(Duration(seconds: 1));

      // Check if user exists
      if (!_users.containsKey(email)) {
        _errorMessage = 'User not found. Please register first.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Check password
      final userData = _users[email]!;
      if (userData['password'] != password) {
        _errorMessage = 'Incorrect password. Please try again.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Create user object (without password)
      _currentUser = User.fromMap(userData);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'An error occurred during login. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register method
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? dateOfBirth,
    String? gender,
    String? membership,
    String? customerId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(Duration(seconds: 1));

      // Check if user already exists
      if (_users.containsKey(email)) {
        _errorMessage = 'User with this email already exists.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Create new user
      final userId = DateTime.now().millisecondsSinceEpoch.toString();
      final userData = {
        'id': userId,
        'name': name,
        'email': email,
        'password': password, // In real app, this should be hashed
        'phone': phone,
        'dateOfBirth': dateOfBirth,
        'gender': gender,
        'membership': membership,
        'customerId': customerId,
      };

      _users[email] = userData;
      _currentUser = User.fromMap(userData);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'An error occurred during registration. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout method
  void logout() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Update user profile
  Future<bool> updateProfile(User updatedUser) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(Duration(milliseconds: 500));

      if (_currentUser == null) {
        _errorMessage = 'No user logged in';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Update user in mock database
      final userData = updatedUser.toMap();
      userData['password'] = _users[_currentUser!.email]!['password'];
      _users[_currentUser!.email] = userData;

      _currentUser = updatedUser;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'An error occurred while updating profile.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Check if email exists (for validation)
  bool emailExists(String email) {
    return _users.containsKey(email);
  }
}
