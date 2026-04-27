import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:test_hosteday/models/user_response.dart';

class UserApi {
  static const _storage = FlutterSecureStorage();

  static Future<UserResponse> getUser(String token) async {
    final res = await http.get(
      Uri.parse("https://max.hosteday.com/api/user"),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (res.statusCode != 200) {
      throw Exception('Request failed');
    }

    return UserResponse.fromJson(jsonDecode(res.body));
  }

  static Future<void> logout() async {
    final token = await _storage.read(key: 'token');

    final res = await http.post(
      Uri.parse("https://max.hosteday.com/api/logout"),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (res.statusCode != 200) {
      throw Exception(jsonDecode(res.body)['message']);
    }

    await _storage.delete(key: 'token');
  }
}
