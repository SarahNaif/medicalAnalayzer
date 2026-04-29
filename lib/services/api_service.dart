import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrlFromDefine =
      String.fromEnvironment('API_BASE_URL');

  static String get _baseUrl {
    if (_baseUrlFromDefine.isNotEmpty) return _baseUrlFromDefine;
    if (kIsWeb) return 'http://127.0.0.1:8000';
    if (Platform.isAndroid) return 'http://10.0.2.2:8000';
    return 'http://127.0.0.1:8000';
  }

  static Future<Map<String, dynamic>> predict(
    File imageFile,
    Map<String, dynamic> questionnaire,
  ) async {
    final uri = Uri.parse('$_baseUrl/predict');
    final request = http.MultipartRequest('POST', uri);
    request.files.add(
      await http.MultipartFile.fromPath('file', imageFile.path),
    );
    request.fields['questionnaire'] = jsonEncode(questionnaire);

    http.Response response;
    try {
      final streamed = await request.send();
      response = await http.Response.fromStream(streamed);
    } on SocketException catch (e) {
      throw Exception(
        'Cannot connect to backend at $_baseUrl.\n'
        'Please start the API server and ensure /predict is available.\n'
        'Original error: $e',
      );
    }

    if (response.statusCode != 200) {
      throw Exception('Prediction failed: ${response.body}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data;
  }
}
