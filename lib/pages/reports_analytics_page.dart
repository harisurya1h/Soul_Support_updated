import 'package:flutter/material.dart';

class ReportsAnalyticsPage extends StatefulWidget {
  const ReportsAnalyticsPage({super.key});

  @override
  State<ReportsAnalyticsPage> createState() => _ReportsAnalyticsPageState();
}

class _ReportsAnalyticsPageState extends State<ReportsAnalyticsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<double> _weeklyMood = [3.5, 4.0, 3.0, 4.5, 5.0, 4.0, 4.5];
  final List<double> _monthlyMood = [
    3.0,
    3.5,
    4.0,
    3.5,
    4.0,
    4.5,
    3.5,
    4.0,
    4.5,
    5.0,
    4.5,
    4.0,
    3.5,
    4.0,
    3.5,
    4.0,
    4.5,
    4.0,
    4.5,
    5.0,
    4.5,
    4.0,
    3.5,
    4.0,
    4.5,
    4.0,
    3.5,
    4.0,
    4.5,
    5.0
  ];

  final Map<String, int> _wellnessTasks = {
    'Meditation': 12,
    'Journaling': 8,
    'Exercise': 6,
    'Reading': 5,
    'Gratitude': 10,
  };

  int _totalSessions = 15;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Reports & Analytics',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF8B5FBF),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Section with Gradient
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF8B5FBF), Color(0xFF9E8BE3)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Visual insights about your progress.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Mood Trends Section
                _buildSectionCard(
                  'Mood Trends',
                  Column(
                    children: [
                      TabBar(
                        controller: _tabController,
                        labelColor: const Color(0xFF8B5FBF),
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: const Color(0xFF8B5FBF),
                        tabs: const [
                          Tab(text: '7 Days'),
                          Tab(text: '30 Days'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            _buildMoodGraph(_weeklyMood, 7),
                            _buildMoodGraph(_monthlyMood, 30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Wellness Tasks Chart
                _buildSectionCard(
                  'Most Completed Wellness Tasks',
                  SizedBox(
                    height: 200,
                    child: _buildWellnessTasksChart(),
                  ),
                ),

                const SizedBox(height: 20),

                // Sessions Counter
                _buildSectionCard(
                  'Total Sessions',
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          _totalSessions.toString(),
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8B5FBF),
                          ),
                        ),
                        const Text(
                          'Sessions Attended',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Insight Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B5FBF), Color(0xFF9E8BE3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.celebration,
                        color: Colors.white,
                        size: 40,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'You felt better 4 times this week — great job!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Keep up the great work with your wellness journey',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, Widget content) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
          ),
          content,
        ],
      ),
    );
  }

  Widget _buildMoodGraph(List<double> data, int days) {
    return CustomPaint(
      size: const Size(double.infinity, 200),
      painter: MoodGraphPainter(data, days),
    );
  }

  Widget _buildWellnessTasksChart() {
    final maxValue = _wellnessTasks.values.reduce((a, b) => a > b ? a : b);
    
    return Column(
      children: _wellnessTasks.entries.map((entry) {
        final percentage = entry.value / maxValue;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      entry.key,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 20,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: (percentage * 100).toInt(),
                            child: Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF8B5FBF),
                                    Color(0xFF9E8BE3)
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: ((1 - percentage) * 100).toInt(),
                            child: Container(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${entry.value}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8B5FBF),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class MoodGraphPainter extends CustomPainter {
  final List<double> data;
  final int days;

  MoodGraphPainter(this.data, this.days);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8B5FBF)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    final width = size.width;
    final height = size.height;
    final dx = width / (data.length - 1);
    final dy = height / 4;

    path.moveTo(0, height - (data[0] * dy));

    for (int i = 1; i < data.length; i++) {
      path.lineTo(dx * i, height - (data[i] * dy));
    }

    // Draw grid lines
    final gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1;

    for (int i = 1; i <= 4; i++) {
      canvas.drawLine(
        Offset(0, i * dy),
        Offset(width, i * dy),
        gridPaint,
      );
    }

    // Draw the mood line
    canvas.drawPath(path, paint);

    // Fill area under the line
    final fillPath = Path.from(path);
    fillPath.lineTo(width, height);
    fillPath.lineTo(0, height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF8B5FBF).withOpacity(0.2),
          const Color(0xFF8B5FBF).withOpacity(0.05),
        ],
      ).createShader(Rect.fromLTWH(0, 0, width, height));

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}