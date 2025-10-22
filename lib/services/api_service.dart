import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coffee.dart';
import '../core/constants.dart';

class ApiService {
  // Fetch hot coffee data
  static Future<List<Coffee>> getHotCoffees() async {
    try {
      final response = await http.get(Uri.parse("${AppConstants.baseUrl}hot"));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Coffee.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load coffee data. Code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching coffee data: $e");
    }
  }
}
