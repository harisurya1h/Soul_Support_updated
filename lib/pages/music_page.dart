import 'package:flutter/material.dart';

class MusicPage extends StatefulWidget {
  const MusicPage({Key? key}) : super(key: key);

  @override
  State<MusicPage> createState() => _MusicPageState();
}

class _MusicPageState extends State<MusicPage> {
  String? _playing; // track id or title

  final List<Map<String, String>> _tracks = [
    {'id': 't1', 'title': 'just keep watching', 'duration': '3:20'},
    {'id': 't2', 'title': 'lose my mind', 'duration': '4:05'},
    {'id': 't3', 'title': 'firestorm', 'duration': '2:48'},
    {'id': 't4', 'title': 'devara', 'duration': '5:12'},
  ];

  void _togglePlay(String id, String title) {
    setState(() {
      if (_playing == id) {
        _playing = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Paused "$title"')),
        );
      } else {
        _playing = id;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Playing "$title" (demo)')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calm Music'),
        backgroundColor: const Color(0xFF4AA398),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 3,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F7F3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.music_note, size: 36, color: Color(0xFF4AA398)),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Relaxing tracks curated for instant calm. Tap play to preview (demo).',
                        style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: _tracks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, idx) {
                  final t = _tracks[idx];
                  final playing = _playing == t['id'];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    color: Colors.white,
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(playing ? Icons.equalizer : Icons.library_music, color: const Color(0xFF4AA398)),
                      title: Text(
                        t['title']!,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                      ),
                      subtitle: Text(
                        t['duration']!,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      trailing: IconButton(
                        icon: Icon(playing ? Icons.pause_circle_filled : Icons.play_circle_fill, size: 32, color: const Color(0xFF4AA398)),
                        onPressed: () => _togglePlay(t['id']!, t['title']!),
                      ),
                      onTap: () => _togglePlay(t['id']!, t['title']!),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.playlist_play),
              label: const Text('Play all (demo)'),
              onPressed: () {
                if (_tracks.isNotEmpty) {
                  _togglePlay(_tracks[0]['id']!, _tracks[0]['title']!);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4AA398)),
            ),
          ],
        ),
      ),
    );
  }
}
