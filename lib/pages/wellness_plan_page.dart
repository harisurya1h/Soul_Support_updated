import 'package:flutter/material.dart';

class MyWellnessPlanPage extends StatefulWidget {
  const MyWellnessPlanPage({super.key});

  @override
  State<MyWellnessPlanPage> createState() => _MyWellnessPlanPageState();
}

class _MyWellnessPlanPageState extends State<MyWellnessPlanPage> {
  // Track which tasks are marked as done
  final Map<String, bool> _dailyTasks = {
    'Meditation (10 min)': false,
    'Drink 2L Water': false,
    'Gratitude Note': false,
  };

  final Map<String, bool> _eveningTasks = {
    'Journaling (5 min)': false,
    'Reflect on 3 positive things': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Soft background color
      appBar: AppBar(
        title: const Text(
          'My Wellness Plan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF8B5FBF), // Soft lavender
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF8B5FBF),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Text(
                'Your personalized daily mental-wellness roadmap.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Daily Tasks Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily Tasks',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._buildTaskList(_dailyTasks),

                  const SizedBox(height: 32),

                  // Evening Reflection Section
                  const Text(
                    'Evening Reflection',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._buildTaskList(_eveningTasks),

                  const SizedBox(height: 40),

                  // Motivational Quote
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: const [
                        Text(
                          '"Consistency builds calm."',
                          style: TextStyle(
                            fontSize: 18,
                            fontStyle: FontStyle.italic,
                            color: Color(0xFF666666),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTaskList(Map<String, bool> tasks) {
    return tasks.entries.map((task) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    task.key,
                    style: TextStyle(
                      fontSize: 16,
                      decoration: task.value ? TextDecoration.lineThrough : null,
                      color: task.value ? Colors.grey : Colors.black87,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      tasks[task.key] = !task.value;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: task.value
                        ? Colors.grey[300]
                        : const Color(0xFF8B5FBF),
                    foregroundColor: task.value ? Colors.black54 : Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(task.value ? 'Done' : 'Mark as Done'),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }
}