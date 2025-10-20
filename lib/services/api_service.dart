import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:async';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

import 'dart:io' show Platform;

class ApiService {
  // Base URL configuration
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    }
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';  // Android emulator localhost
    }
    return 'http://localhost:3000';    // iOS simulator or desktop
  }
  
  // HTTP client for reuse
  final http.Client _client = http.Client();
  
  // Check if server is available
  Future<bool> checkServerConnection() async {
    try {
      final response = await _client.get(Uri.parse(baseUrl));
      return response.statusCode == 200;
    } catch (e) {
      developer.log('Server connection check failed: $e', name: 'ApiService');
      return false;
    }
  }

  void _logApiCall(String endpoint, {
    required String method,
    Map<String, dynamic>? requestBody,
    Map<String, dynamic>? responseData,
    String? error,
    int? statusCode,
  }) {
    final logMessage = {
      'timestamp': DateTime.now().toIso8601String(),
      'endpoint': endpoint,
      'method': method,
      'requestBody': requestBody,
      'statusCode': statusCode,
      'response': responseData,
      'error': error,
    };

    if (kDebugMode) {
      print('\n=== API Call Log ===');
      print('Timestamp: ${logMessage['timestamp']}');
      print('Endpoint: $method ${logMessage['endpoint']}');
      print('Request Body: ${logMessage['requestBody']}');
      print('Status Code: ${logMessage['statusCode']}');
      print('Response: ${logMessage['response']}');
      if (error != null) {
        print('Error: $error');
      }
      print('==================\n');
    }

    // Log to dart developer console for more detailed debugging
    developer.log(
      'API Call',
      name: 'ApiService',
      error: error,
      time: DateTime.now(),
      zone: Zone.current,
      sequenceNumber: DateTime.now().microsecondsSinceEpoch,
    );
  }

  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
    String? university,
    String? gender,
  }) async {
    const endpoint = '/api/v1/auth/register'; // Updated endpoint path
    final requestBody = {
      'name': name,
      'email': email,
      'password': password,
      if (university != null && university.isNotEmpty) 'university': university,
      if (gender != null && gender.isNotEmpty) 'gender': gender,
    };

    try {
      // First check if server is available
      if (!await checkServerConnection()) {
        throw Exception('Cannot connect to server. Please check if the server is running.');
      }

      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
      );

      final uri = Uri.parse('$baseUrl$endpoint');
      developer.log('Making request to: $uri', name: 'ApiService');
      
      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      developer.log(
        'Response received: Status=${response.statusCode}, Body=${response.body}',
        name: 'ApiService'
      );

      // Handle different HTTP status codes
      switch (response.statusCode) {
        case 404:
          throw Exception('API endpoint not found. Please check the server configuration.');
        case 500:
          throw Exception('Internal server error. Please try again later.');
        case 502:
        case 503:
        case 504:
          throw Exception('Server is currently unavailable. Please try again later.');
      }

      // Check if response is HTML instead of JSON
      if (response.body.trim().startsWith('<!DOCTYPE html>')) {
        developer.log(
          'Received HTML response instead of JSON. Full response: ${response.body}',
          name: 'ApiService'
        );
        throw Exception(
          'Invalid server response. Please check if you are connecting to the correct server.'
        );
      }

      Map<String, dynamic> data;
      try {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        throw Exception(
          'Invalid JSON response from server. Raw response: ${response.body.substring(0, min(100, response.body.length))}...'
        );
      }
      
      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
        responseData: data,
        statusCode: response.statusCode,
      );
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Registration failed (Status: ${response.statusCode})';
        _logApiCall(
          endpoint,
          method: 'POST',
          requestBody: requestBody,
          responseData: data,
          statusCode: response.statusCode,
          error: errorMessage,
        );
        throw Exception(errorMessage);
      }
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to register user: $e';
      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
        error: errorMessage,
      );
      
      developer.log(
        'Registration Error',
        name: 'ApiService',
        error: e,
        stackTrace: stackTrace,
      );
      
      throw Exception(errorMessage);
    }
  }

  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    const endpoint = '/api/v1/auth/login';
    final requestBody = {
      'email': email,
      'password': password,
    };

    try {
      // First check if server is available
      if (!await checkServerConnection()) {
        throw Exception('Cannot connect to server. Please check if the server is running.');
      }

      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
      );

      final uri = Uri.parse('$baseUrl$endpoint');
      developer.log('Making login request to: $uri', name: 'ApiService');
      
      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      developer.log(
        'Login response received: Status=${response.statusCode}, Body=${response.body}',
        name: 'ApiService'
      );

      // Handle different HTTP status codes
      switch (response.statusCode) {
        case 404:
          throw Exception('API endpoint not found. Please check the server configuration.');
        case 500:
          throw Exception('Internal server error. Please try again later.');
        case 502:
        case 503:
        case 504:
          throw Exception('Server is currently unavailable. Please try again later.');
      }

      // Check if response is HTML instead of JSON
      if (response.body.trim().startsWith('<!DOCTYPE html>')) {
        developer.log(
          'Received HTML response instead of JSON. Full response: ${response.body}',
          name: 'ApiService'
        );
        throw Exception(
          'Invalid server response. Please check if you are connecting to the correct server.'
        );
      }

      Map<String, dynamic> data;
      try {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        throw Exception(
          'Invalid JSON response from server. Raw response: ${response.body.substring(0, min(100, response.body.length))}...'
        );
      }
      
      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
        responseData: data,
        statusCode: response.statusCode,
      );
      
      if (response.statusCode == 200) {
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Login failed (Status: ${response.statusCode})';
        _logApiCall(
          endpoint,
          method: 'POST',
          requestBody: requestBody,
          responseData: data,
          statusCode: response.statusCode,
          error: errorMessage,
        );
        throw Exception(errorMessage);
      }
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to login: $e';
      _logApiCall(
        endpoint,
        method: 'POST',
        requestBody: requestBody,
        error: errorMessage,
      );
      
      developer.log(
        'Login Error',
        name: 'ApiService',
        error: e,
        stackTrace: stackTrace,
      );
      
      throw Exception(errorMessage);
    }
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    const endpoint = '/api/v1/auth/profile';

    try {
      _logApiCall(
        endpoint,
        method: 'GET',
      );

      final uri = Uri.parse('$baseUrl$endpoint');
      developer.log('Making get profile request to: $uri', name: 'ApiService');
      
      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      developer.log(
        'Profile response received: Status=${response.statusCode}, Body=${response.body}',
        name: 'ApiService'
      );

      Map<String, dynamic> data;
      try {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        throw Exception('Invalid JSON response from server');
      }
      
      _logApiCall(
        endpoint,
        method: 'GET',
        responseData: data,
        statusCode: response.statusCode,
      );
      
      if (response.statusCode == 200) {
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Failed to get profile';
        throw Exception(errorMessage);
      }
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to get profile: $e';
      _logApiCall(
        endpoint,
        method: 'GET',
        error: errorMessage,
      );
      
      developer.log(
        'Get Profile Error',
        name: 'ApiService',
        error: e,
        stackTrace: stackTrace,
      );
      
      throw Exception(errorMessage);
    }
  }

  Future<Map<String, dynamic>> updateProfile({
    required String token,
    String? name,
    String? email,
    String? bio,
    String? university,
    String? gender,
  }) async {
    const endpoint = '/api/v1/auth/profile';
    final requestBody = <String, dynamic>{};
    
    if (name != null) requestBody['name'] = name;
    if (email != null) requestBody['email'] = email;
    if (bio != null) requestBody['bio'] = bio;
    if (university != null) requestBody['university'] = university;
    if (gender != null) requestBody['gender'] = gender;

    try {
      _logApiCall(
        endpoint,
        method: 'PUT',
        requestBody: requestBody,
      );

      final uri = Uri.parse('$baseUrl$endpoint');
      developer.log('Making update profile request to: $uri', name: 'ApiService');
      
      final response = await _client.put(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      developer.log(
        'Update profile response received: Status=${response.statusCode}, Body=${response.body}',
        name: 'ApiService'
      );

      Map<String, dynamic> data;
      try {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        throw Exception('Invalid JSON response from server');
      }
      
      _logApiCall(
        endpoint,
        method: 'PUT',
        requestBody: requestBody,
        responseData: data,
        statusCode: response.statusCode,
      );
      
      if (response.statusCode == 200) {
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Failed to update profile';
        throw Exception(errorMessage);
      }
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to update profile: $e';
      _logApiCall(
        endpoint,
        method: 'PUT',
        requestBody: requestBody,
        error: errorMessage,
      );
      
      developer.log(
        'Update Profile Error',
        name: 'ApiService',
        error: e,
        stackTrace: stackTrace,
      );
      
      throw Exception(errorMessage);
    }
  }
}