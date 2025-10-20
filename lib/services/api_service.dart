import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/match_model.dart';

class ApiService {
  final String baseUrl = 'https://api.football-data.org/v4';
  final String apiKey = 'YOUR_API_KEY';

  Future<List<Match>> fetchSchedule() async {
    final response = await http.get(
      Uri.parse('$baseUrl/matches'),
      headers: {'X-Auth-Token': apiKey},
    );
    final data = jsonDecode(response.body);
    return (data['matches'] as List).map((e) => Match.fromJson(e)).toList();
  }
}