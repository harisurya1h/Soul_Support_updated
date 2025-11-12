class MusicTrack {
  final String id;
  final String title;
  final String artist;
  final String url; // could be asset or remote
  final Duration duration;

  MusicTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.url,
    required this.duration,
  });

  factory MusicTrack.fromJson(Map<String, dynamic> json) => MusicTrack(
        id: json['id'] as String,
        title: json['title'] as String,
        artist: json['artist'] as String,
        url: json['url'] as String,
        duration: Duration(milliseconds: (json['durationMs'] ?? 0) as int),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'artist': artist,
        'url': url,
        'durationMs': duration.inMilliseconds,
      };
}
