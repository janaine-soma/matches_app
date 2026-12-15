import 'package:http/http.dart' as http;
import 'dart:convert';

class FootballApi {
  FootballApi();

  Future<List<Map<String, dynamic>>> getFixtures(String date, String timezone) async {
    final url = Uri.https(
      'v3.football.api-sports.io',
      '/fixtures',
      {
        'date': date,
        'timezone': timezone
      },
    );
    final response = await http.get(url);
    final data = jsonDecode(response.body);
    return data['response'];
  }
}
