import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  bool _isLoggedIn = false;
  String? _token;
  Map<String, dynamic>? _user;

  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;
  Map<String, dynamic>? get user => _user;

  // Initialize the auth state
  Future<void> init() async {
    _token = await _storage.read(key: 'auth_token');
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
  }) async {
    await _storage.write(key: 'auth_token', value: token);
    await _storage.write(key: 'user_data', value: jsonEncode(user));
    
    _token = token;
    _user = user;
    _isLoggedIn = true;
    notifyListeners();
  }

  // Clear authentication data on logout
  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    await _storage.delete(key: 'user_data');
    
    _token = null;
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}