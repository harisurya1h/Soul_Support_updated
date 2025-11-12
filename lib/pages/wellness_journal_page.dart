import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WellnessJournalPage extends StatefulWidget {
  const WellnessJournalPage({Key? key}) : super(key: key);

  @override
  State<WellnessJournalPage> createState() => _WellnessJournalPageState();
}

class _WellnessJournalPageState extends State<WellnessJournalPage> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  String? _selectedMood;
  String _entryType = '3-Day Journal';

  final List<Map<String, dynamic>> _entries = [];

  final List<String> moods = ['😊', '😐', '😔', '😡', '😴'];

  void _saveEntry() {
    if (_titleController.text.isEmpty ||
        _noteController.text.isEmpty ||
        _selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields before saving.'),
        ),
      );
      return;
    }

    final newEntry = {
      'title': _titleController.text,
      'note': _noteController.text,
      'mood': _selectedMood,
      'date': DateFormat('dd MMM yyyy – hh:mm a').format(DateTime.now()),
      'type': _entryType,
    };

    setState(() {
      _entries.insert(0, newEntry);
      _titleController.clear();
      _noteController.clear();
      _selectedMood = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Entry saved!'),
        backgroundColor: Colors.teal,
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final softLavender = const Color(0xFFEDE7F6);
    final softTeal = const Color(0xFFB2DFDB);
    final lightBeige = const Color(0xFFFFF8E1);

    // 🗓️ Sample data — replace with Firebase or API data later
    final List<Map<String, String>> journalEntries = [
      {
        'title': 'Morning Reflections',
        'note':
            'Today I felt calm and grateful. Took a short walk and focused on breathing.',
        'mood': '😊',
        'date': '10 Nov 2025 • 8:00 AM',
        'type': '3-Day Journal',
      },
      {
        'title': 'End of Week Thoughts',
        'note':
            'A mix of emotions, but overall I’m learning to handle things better.',
        'mood': '😐',
        'date': '09 Nov 2025 • 6:30 PM',
        'type': 'Weekly Journal',
      },
      {
        'title': 'Self-Care Reminder',
        'note': 'Took some time to rest. Feeling more balanced now.',
        'mood': '😴',
        'date': '08 Nov 2025 • 10:00 PM',
        'type': '3-Day Journal',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wellness Journal"),
        backgroundColor: softTeal,
        elevation: 0,
      ),
      backgroundColor: lightBeige,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Reflect on your journey — these journals are added by your wellness team to guide and inspire you.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Your Wellness Journals",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Journal List
            ListView.builder(
              itemCount: journalEntries.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final entry = journalEntries[index];
                return Card(
                  color: softLavender,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              entry['title'] ?? '',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: entry['type'] == '3-Day Journal'
                                    ? softTeal
                                    : Colors.amber[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Text(
                                entry['type'] ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              entry['mood'] ?? '',
                              style: const TextStyle(fontSize: 22),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              entry['date'] ?? '',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          entry['note'] ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
            const Center(
              child: Text(
                "“Small reflections each day lead to big changes over time.”",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
