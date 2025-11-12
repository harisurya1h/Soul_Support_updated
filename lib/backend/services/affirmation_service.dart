import '../models/affirmation.dart';
import 'mock_api.dart';

class AffirmationService {
  static Future<List<Affirmation>> fetchAffirmations() async {
    final data = [
      {'id': 'a1', 'text': 'I am calm and in control', 'category': 'calm'},
      {'id': 'a2', 'text': 'I can handle whatever comes my way', 'category': 'confidence'},
      {'id': 'a3', 'text': 'I deserve rest and peace', 'category': 'self-care'},
    ];

    final res = await MockApi.get<List<Map<String, dynamic>>>(
      '/affirmations',
      result: data,
    );

    return (res as List).map((e) => Affirmation.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
