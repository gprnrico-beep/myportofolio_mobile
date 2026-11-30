
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client})
      : _client = client ?? http.Client();

  // Mengambil daftar proyek
  Future<List<Project>> getProjects({String? token}) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/projects/');

    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Token $token';
    }

    final response = await _client.get(url, headers: headers);

    if (response.statusCode == 200) {
      final dynamic decoded = jsonDecode(response.body);

      late final List<dynamic> data;

      if (decoded is List) {
        data = decoded;
      } else if (decoded is Map) {
        final projects = decoded['value'] ?? decoded['results'];

        if (projects is! List) {
          throw Exception('Format daftar proyek tidak valid.');
        }

        data = projects;
      } else {
        throw Exception('Format respons API tidak dikenali.');
      }

      return data.map((item) {
        if (item is! Map) {
          throw Exception('Data proyek tidak valid.');
        }

        return Project.fromJson(
          Map<String, dynamic>.from(item),
        );
      }).toList();
    }

    throw Exception(
      'Gagal mengambil proyek. Status code: ${response.statusCode}',
    );
  }

  // Menambahkan proyek
  Future<void> createProject({
    required String token,
    required String title,
    required String category,
    required String description,
  }) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/projects/');

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token $token',
      },
      body: jsonEncode({
        'title': title,
        'category': category,
        'description': description,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception(
        'Gagal menambahkan proyek. '
        'Status: ${response.statusCode}. '
        'Detail: ${response.body}',
      );
    }
  }

  // Login
  Future<String> login(String username, String password) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/auth/login/');

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token'] as String;
    }

    throw Exception(
      'Login gagal. Periksa username dan password. '
      'Status code: ${response.statusCode}',
    );
  }

  // Logout
  Future<void> logout(String token) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/auth/logout/');

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Logout gagal. Status code: ${response.statusCode}',
      );
    }
  }

  void dispose() {
    _client.close();
  }
}
