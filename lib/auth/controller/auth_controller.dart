import 'package:flutter_secure_storage/flutter_secure_storage.dart';
final controllerStorage = FlutterSecureStorage();

//CHECK AUTHENTICATION STATUS
Future<bool> isAuthenticated() async {
  String? token = await controllerStorage.read(key: 'access_token');
  print("Retrieved token: $token");
  return token != null;
}