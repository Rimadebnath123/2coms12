import 'package:flutter/material.dart';

class UserProfile {
  final String name;
  final String role;
  final String department;
  final int points;
  final String avatarUrl;

  UserProfile({
    required this.name,
    required this.role,
    required this.department,
    required this.points,
    required this.avatarUrl,
  });
}

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  UserProfile? _currentUser;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  UserProfile? get currentUser => _currentUser;

  // Simulate default profile as Sarah Jenkins from DESIGN.md/code.html
  final UserProfile _defaultProfile = UserProfile(
    name: 'Sarah Jenkins',
    role: 'Head of Design',
    department: 'Product Department',
    points: 1250,
    avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=200',
  );

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate network latency
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.length >= 6) {
      _isAuthenticated = true;
      _currentUser = _defaultProfile;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> signup(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate network latency
    await Future.delayed(const Duration(seconds: 1));

    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      _isAuthenticated = true;
      _currentUser = UserProfile(
        name: name,
        role: 'Team Member',
        department: 'Engineering',
        points: 100, // starting points
        avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&q=80&w=200',
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _currentUser = null;
    notifyListeners();
  }
}
