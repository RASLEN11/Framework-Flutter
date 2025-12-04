// lib/Widgets/globals.dart
final String baseUrl = "http://10.104.36.228/dictators_rp/";

// Global user variable to persist login state
User? currentUser;

// User roles
class UserRole {
  static const String member = 'Member';
  static const String admin = 'Admin';
}

// User model
class User {
  final int id;
  final String username;
  final String email;
  final String role;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      role: json['role'],
    );
  }

  bool get isAdmin => role == UserRole.admin;
}

// Store routes
class AppRoutes {
  static const String home = '/home';
  static const String app = '/app';
  static const String store = '/store';
  static const String account = '/account';
  static const String adminStoreManagement = '/admin_store_management';
}
