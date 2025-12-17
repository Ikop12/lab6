import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/launch_model.dart';

class SpaceXApiService {
  static const String baseUrl = 'https://api.spacexdata.com/v4/launches';

  Future<List<Launch>> getRecentLaunches({int limit = 10}) async {
    final response = await http.get(
      Uri.parse('$baseUrl?limit=$limit&order=desc'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body) as List<dynamic>;
      return body
          .map<Launch>(
              (dynamic item) => Launch.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Ошибка загрузки данных: ${response.statusCode}');
    }
  }
}
