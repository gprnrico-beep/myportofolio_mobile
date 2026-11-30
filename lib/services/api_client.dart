
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({
    required this.statusCode,
    required this.message,
  });

  @override
  String toString() => message;
}

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client})
      : _client = client ?? http.Client();

  // Mengambil pesan error dari respons backend.
  String _getErrorMessage(http.Response response) {
    try {
      final data = jsonDecode(response.body);

      if (data is Map) {
        if (data['detail'] != null) {
          return data['detail'].toString();
        }

        return data.entries
            .map((entry) => '${entry.key}: ${entry.value}')
            .join('\n');
      }
    } catch (_) {
      // Gunakan pesan default jika respons bukan JSON.
    }

    return 'Terjadi kesalahan. Status code: ${response.statusCode}';
  }

  // Memeriksa status respons HTTP.
  void _checkResponse(
    http.Response response, {
    required List<int> allowedStatusCodes,
  }) {
    if (!allowedStatusCodes.contains(response.statusCode)) {
      throw ApiException(
        statusCode: response.statusCode,
        message: _getErrorMessage(response),
      );
    }
  }

  // Mengubah respons JSON daftar menjadi List.
  List<dynamic> _parseListResponse(
    http.Response response,
    String resourceName,
  ) {
    final dynamic decoded = jsonDecode(response.body);

    if (decoded is List) {
      return decoded;
    }

    if (decoded is Map) {
      final results = decoded['value'] ?? decoded['results'];

      if (results is List) {
        return results;
      }
    }

    throw FormatException(
      'Format daftar $resourceName tidak valid.',
    );
  }

  // Mengambil daftar proyek.
  Future<List<Project>> getProjects({String? token}) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/projects/');

    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Token $token',
    };

    final response = await _client.get(url, headers: headers);

    _checkResponse(response, allowedStatusCodes: [200]);

    final data = _parseListResponse(response, 'proyek');

    return data.map((item) {
      return Project.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }

  // Menambahkan proyek.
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

    _checkResponse(response, allowedStatusCodes: [201]);
  }

  // Mengambil daftar pengalaman.
  Future<List<Experience>> getExperiences({String? token}) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/experience/');

    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Token $token',
    };

    final response = await _client.get(url, headers: headers);

    _checkResponse(response, allowedStatusCodes: [200]);

    final data = _parseListResponse(response, 'pengalaman');

    return data.map((item) {
      return Experience.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }

  // Mengambil detail satu pengalaman.
  Future<Experience> getExperienceDetail(
    String id, {
    String? token,
  }) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/experience/$id/');

    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Token $token',
    };

    final response = await _client.get(url, headers: headers);

    _checkResponse(response, allowedStatusCodes: [200]);

    final data = jsonDecode(response.body);

    return Experience.fromJson(
      Map<String, dynamic>.from(data as Map),
    );
  }

  // Menambahkan pengalaman.
  Future<void> createExperience({
    required String token,
    required String title,
    required String category,
    required String description,
    String? thumbnail,
    DateTime? endedAt,
  }) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/experience/');

    final body = <String, dynamic>{
      'title': title,
      'category': category,
      'description': description,
      'thumbnail': thumbnail,
      'ended_at': endedAt?.toIso8601String(),
    };

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token $token',
      },
      body: jsonEncode(body),
    );

    _checkResponse(response, allowedStatusCodes: [201]);
  }

  // Login.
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

    _checkResponse(response, allowedStatusCodes: [200]);

    final data = jsonDecode(response.body);

    return data['token'] as String;
  }

  // Logout.
  Future<void> logout(String token) async {
    final url = Uri.parse('$apiBaseUrl/api/v1/auth/logout/');

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token $token',
      },
    );

    _checkResponse(response, allowedStatusCodes: [200]);
  }

  void dispose() {
    _client.close();
  }
}
