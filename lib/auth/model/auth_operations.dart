import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

final operationsStorage = FlutterSecureStorage();

// LOGIN WITH USERNAME
Future<bool> loginWithUsername(String username) async {
  final url = Uri.parse('http://localhost:5000/auth/login');

  var uuid = Uuid();
  String randomUUID = uuid.v4();
  print('Generated UUID v4: $randomUUID');

  try {
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username.toLowerCase(),
        "device_id": randomUUID,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      // Successful login
      await operationsStorage.write(
        key: 'access_token',
        value: data['access_token'],
      );
      return true;
    } else if (response.statusCode == 400 || response.statusCode == 403) {
      // API returned an error, like username taken or account locked
      throw Exception(data['error'] ?? 'Login failed');
    } else {
      throw Exception('Login failed with status ${response.statusCode}');
    }
  } catch (e) {
    rethrow;
  }
}

// LOGOUT
Future<void> logout() async {
  await operationsStorage.delete(key: 'access_token');
}
