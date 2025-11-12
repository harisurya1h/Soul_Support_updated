import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UpcomingSession {
  final String id;
  final String title;
  final String type;
  final DateTime dateTime;
  final String counsellorName;
  final String? notes;
  final bool isConfirmed;

  const UpcomingSession({
    required this.id,
    required this.title,
    required this.type,
    required this.dateTime,
    required this.counsellorName,
    this.notes,
    this.isConfirmed = true,
  });
}

class UpcomingSessionsPage extends StatefulWidget {
  const UpcomingSessionsPage({super.key});

  @override
  State<UpcomingSessionsPage> createState() => _UpcomingSessionsPageState();
}

class _UpcomingSessionsPageState extends State<UpcomingSessionsPage> {
  // Mock data - in real app, this would come from a backend
  final List<UpcomingSession> _sessions = [
    UpcomingSession(
      id: '1',
      title: 'Counselling Session',
      type: 'One-on-One',
      dateTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
      counsellorName: 'Dr. Sarah Chen',
      notes: 'Follow-up on stress management techniques',
    ),
    UpcomingSession(
      id: '2',
      title: 'Group Meditation',
      type: 'Group',
      dateTime: DateTime.now().add(const Duration(days: 2)),
      counsellorName: 'Dr. James Miller',
      notes: 'Bring comfortable clothing',
    ),
    UpcomingSession(
      id: '3',
      title: 'Anxiety Workshop',
      type: 'Workshop',
      dateTime: DateTime.now().add(const Duration(days: 3, hours: 4)),
      counsellorName: 'Dr. Emma Carter',
      notes: 'Interactive session on managing anxiety triggers',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Upcoming Sessions',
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Wellness Journey Ahead',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You have ${_sessions.length} upcoming sessions',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Sessions List
          Expanded(
            child: _sessions.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _sessions.length,
                    itemBuilder: (context, index) {
                      final session = _sessions[index];
                      return _buildSessionCard(session);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/schedule');
        },
        backgroundColor: const Color(0xFF8B5FBF),
        icon: const Icon(Icons.add),
        label: const Text('Book Session'),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_available,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No Upcoming Sessions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Book a session to start your wellness journey',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/schedule');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B5FBF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Schedule Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionCard(UpcomingSession session) {
    final isToday = session.dateTime.day == DateTime.now().day;
    final isTomorrow =
        session.dateTime.day == DateTime.now().add(const Duration(days: 1)).day;

    String getDateText() {
      if (isToday) return 'Today';
      if (isTomorrow) return 'Tomorrow';
      return DateFormat('E, MMM d').format(session.dateTime);
    }

    IconData getTypeIcon() {
      switch (session.type) {
        case 'One-on-One':
          return Icons.person;
        case 'Group':
          return Icons.group;
        case 'Workshop':
          return Icons.school;
        default:
          return Icons.event;
      }
    }

    Color getTypeColor() {
      switch (session.type) {
        case 'One-on-One':
          return Colors.blue;
        case 'Group':
          return Colors.green;
        case 'Workshop':
          return Colors.orange;
        default:
          return Colors.purple;
      }
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: getTypeColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    getTypeIcon(),
                    color: getTypeColor(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        session.type,
                        style: TextStyle(
                          color: getTypeColor(),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  getDateText(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  DateFormat('h:mm a').format(session.dateTime),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  session.counsellorName,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            if (session.notes != null) ...[
              const SizedBox(height: 12),
              Text(
                session.notes!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    // TODO: Implement rescheduling
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Reschedule feature coming soon!'),
                      ),
                    );
                  },
                  child: const Text('Reschedule'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement session joining
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Join session feature coming soon!'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5FBF),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Join Session'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}