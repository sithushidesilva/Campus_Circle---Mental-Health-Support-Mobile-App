import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  bool _isLoggedIn = false;
  String? _token;
  String? _refreshToken;
  Map<String, dynamic>? _user;

  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;
  String? get refreshToken => _refreshToken;
  Map<String, dynamic>? get user => _user;

  // Initialize the auth state
  Future<void> init() async {
    _token = await _storage.read(key: 'auth_token');
    _refreshToken = await _storage.read(key: 'refresh_token');
    final userStr = await _storage.read(key: 'user_data');
    if (userStr != null) {
      _user = Map<String, dynamic>.from(
        Map.castFrom(await jsonDecode(userStr))
      );
    }
    _isLoggedIn = _token != null;
    notifyListeners();
  }

  // Save authentication data after successful login/registration
  Future<void> saveAuthData({
    required String token,
    required Map<String, dynamic> user,
    String? refreshToken,
  }) async {
    await _storage.write(key: 'auth_token', value: token);
    await _storage.write(key: 'user_data', value: jsonEncode(user));
    if (refreshToken != null) {
      await _storage.write(key: 'refresh_token', value: refreshToken);
    }
    
    _token = token;
    _refreshToken = refreshToken;
    _user = user;
    _isLoggedIn = true;
    notifyListeners();
  }

  // Update user data
  Future<void> updateUser(Map<String, dynamic> user) async {
    await _storage.write(key: 'user_data', value: jsonEncode(user));
    _user = user;
    notifyListeners();
  }

  // Clear authentication data on logout
  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    await _storage.delete(key: 'refresh_token');
    await _storage.delete(key: 'user_data');
    
    _token = null;
    _refreshToken = null;
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}