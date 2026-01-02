import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:uuid/uuid.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final _storage = FlutterSecureStorage();

class Message {
  final String id;
  final String content;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.content,
    required this.timestamp,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: const Uuid().v4(),
      content: json['content'],
      timestamp: DateTime.parse(json['created_at']),
    );
  }

  // ---------------------------------
  // FETCH MESSAGES (AUTH REQUIRED)
  // ---------------------------------
  static Future<List<Message>> fetchMessages() async {
    final url = Uri.parse('http://localhost:5000/messages/get');

    // Read access token
    final token = await _storage.read(key: 'access_token');
    if (token == null) {
      throw Exception('Not authenticated');
    }

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // ✅ SAFELY handle both possible API responses
      final List<dynamic> rawMessages =
          decoded is List ? decoded : decoded['messages'];

      return rawMessages
          .map((json) => Message.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    if (response.statusCode == 401) {
      throw Exception('Unauthorized');
    }

    throw Exception('Failed to load messages');
  }
}
