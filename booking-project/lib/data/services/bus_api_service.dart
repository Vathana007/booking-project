import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bus.dart';

class BusApiService {
  final String busUrl = 'http://127.0.0.1:3000/api/v1/buses';

  // POST /api/v1/buses/search
  Future<List<Bus>> searchBuses(Map<String, dynamic> searchParams) async {
    final url = Uri.parse('$busUrl/search');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(searchParams),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Bus.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search buses: ${response.statusCode}');
    }
  }

  // GET /api/v1/buses
  Future<List<Bus>> fetchAllBuses() async {
    final url = Uri.parse(busUrl);
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Bus.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch buses: ${response.statusCode}');
    }
  }

  // GET /api/v1/buses/:id
  Future<Bus> fetchBusDetails(String busId) async {
    final url = Uri.parse('$busUrl/$busId');
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Bus.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch bus details: ${response.statusCode}');
    }
  }
}