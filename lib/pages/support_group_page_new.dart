import 'package:flutter/material.dart';

class SupportGroupsPage extends StatefulWidget {
  const SupportGroupsPage({Key? key}) : super(key: key);

  @override
  State<SupportGroupsPage> createState() => _SupportGroupsPageState();
}

class _SupportGroupsPageState extends State<SupportGroupsPage> {
  @override
  Widget build(BuildContext context) {
    final groups = const [
      {
        'name': 'Anxiety Support',
        'desc': 'Discuss and manage anxiety together.',
        'icon': Icons.people_alt_rounded,
      },
      {
        'name': 'Career Stress',
        'desc': 'Talk about workplace pressure and burnout.',
        'icon': Icons.work_outline_rounded,
      },
      {
        'name': 'Relationships',
        'desc': 'Express emotions and build healthy connections.',
        'icon': Icons.favorite_outline_rounded,
      },
      {
        'name': 'General Awareness',
        'desc': 'Learn self-care and mental health awareness.',
        'icon': Icons.self_improvement_rounded,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Support Groups"),
        backgroundColor: _Palette.primary,
        elevation: 0,
      ),
      backgroundColor: _Palette.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Join safe, anonymous communities to share and support each other.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: _Palette.text,
              ),
            ),
            const SizedBox(height: 20),

            // Group Cards
            Column(
              children: groups.map((group) {
                return Card(
                  color: _Palette.cardBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 2,
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Joined ${group['name'] as String}',
                          ),
                          backgroundColor: _Palette.primary,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _Palette.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              group['icon'] as IconData,
                              color: _Palette.primary,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  group['name'] as String,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: _Palette.text,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  group['desc'] as String,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: _Palette.subtext,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: _Palette.subtext,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),

            const Center(
              child: Text(
                'You are never alone — someone understands what you feel.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                  color: _Palette.subtext,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------- Palette ---------- */
class _Palette {
  static const primary = Color(0xFF8B5FBF);
  static const bg = Color(0xFFFDFBFF);
  static const cardBg = Color(0xFFFFFFFF);
  static const text = Color(0xFF1A1B41);
  static const subtext = Color(0xFF6B6B8E);
}
