import '../models/breathing_exercise.dart';
import 'mock_api.dart';

class BreathingService {
  /// Fetch a list of breathing exercises (mocked)
  static Future<List<BreathingExercise>> fetchExercises() async {
    final data = [
      {
        'id': 'bx1',
        'title': 'Box Breathing',
        'description': 'Inhale 4s, hold 4s, exhale 4s, hold 4s',
        'durationSeconds': 60,
      },
      {
        'id': 'bx2',
        'title': '4-7-8 Breathing',
        'description': 'Inhale 4s, hold 7s, exhale 8s',
        'durationSeconds': 60,
      },
    ];

    final res = await MockApi.get<List<Map<String, dynamic>>>(
      '/breathing/exercises',
      result: data,
    );

    return (res as List).map((e) => BreathingExercise.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
