import '../models/music_track.dart';
import 'mock_api.dart';

class MusicService {
  static Future<List<MusicTrack>> fetchTracks() async {
    final data = [
      {
        'id': 'm1',
        'title': 'Calm Ocean',
        'artist': 'Nature Sounds',
        'url': 'assets/audio/ocean.mp3',
        'durationMs': 180000,
      },
      {
        'id': 'm2',
        'title': 'Soft Piano',
        'artist': 'Meditation Suite',
        'url': 'assets/audio/piano.mp3',
        'durationMs': 210000,
      },
    ];

    final res = await MockApi.get<List<Map<String, dynamic>>>(
      '/music/tracks',
      result: data,
    );

    return (res as List).map((e) => MusicTrack.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
