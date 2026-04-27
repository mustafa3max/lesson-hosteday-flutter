import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApi {
  static const _storage = FlutterSecureStorage();

  static Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse("https://max.hosteday.com/api/auth/register"),
      headers: {'Accept': 'application/json'},
      body: {'name': name, 'email': email, 'password': password},
    );
    final body = jsonDecode(res.body);

    if (res.statusCode != 200 && res.statusCode != 201) {
      throw Exception(body['message']);
    }

    final token = body['data']['token'];
    await _storage.write(key: 'token', value: token);
  }

  static Future<void> login({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse("https://max.hosteday.com/api/auth/login"),
      headers: {'Accept': 'application/json'},
      body: {'email': email, 'password': password},
    );
    final body = jsonDecode(res.body);

    if (res.statusCode != 200 && res.statusCode != 201) {
      throw Exception(body['message']);
    }

    final token = body['data']['token'];
    await _storage.write(key: 'token', value: token);
  }
}
