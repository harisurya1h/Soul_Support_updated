import 'package:flutter/material.dart';

// Palette copied to keep visual consistency with the app's main palette.
class AppPalette {
  static const primary = Color(0xFF8B5FBF);
  static const accent = Color(0xFF4AC6B7);
  static const bg = Color(0xFFFDFBFF);
  static const cardBg = Color(0xFFFFFFFF);
  static const text = Color(0xFF1A1B41);
  static const subtext = Color(0xFF6B6B8E);
  static const soft = Color(0xFFF0EBFF);
  static const border = Color(0xFFF5F3FF);
}

class HistoryCenterPage extends StatefulWidget {
  const HistoryCenterPage({super.key});

  @override
  State<HistoryCenterPage> createState() => _HistoryCenterPageState();
}

class _HistoryCenterPageState extends State<HistoryCenterPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> chatHistory = List.generate(
    8,
    (i) => {
      'name': 'Counsellor ${i + 1}',
      'lastMessage': 'Session ${i + 1} summary available.',
      'date': DateTime.now().subtract(Duration(days: i * 20)),
    },
  );

  final List<Map<String, dynamic>> callHistory = List.generate(
    6,
    (i) => {
      'with': 'Therapist ${i + 1}',
      'duration': '${15 + i * 5} mins',
      'date': DateTime.now().subtract(Duration(days: i * 25)),
    },
  );

  final List<Map<String, dynamic>> transactions = List.generate(10, (i) {
    DateTime date = DateTime.now().subtract(Duration(days: i * 15));
    bool expired = date.isBefore(
      DateTime.now().subtract(const Duration(days: 180)),
    );
    return {
      'id': '#TXN${1000 + i}',
      'amount': '${299 + (i * 50)} INR',
      'method': i % 2 == 0 ? 'UPI' : 'Card',
      'status': expired ? 'Expired' : 'Active',
      'date': date,
    };
  });

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'History Center',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        foregroundColor: AppPalette.primary,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppPalette.primary,
          tabs: const [
            Tab(icon: Icon(Icons.chat_bubble_outline), text: 'Chat'),
            Tab(icon: Icon(Icons.call_outlined), text: 'Calls'),
            Tab(icon: Icon(Icons.payments_outlined), text: 'Payments'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildChatHistory(), _buildCallHistory(), _buildPayments()],
      ),
    );
  }

  Widget _buildChatHistory() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: chatHistory.length,
      itemBuilder: (context, index) {
        final item = chatHistory[index];
        return Card(
          color: AppPalette.cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppPalette.border),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppPalette.primary,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              item['name'],
              style: const TextStyle(color: AppPalette.text),
            ),
            subtitle: Text(item['lastMessage']),
            trailing: Text(
              '${item['date'].day}/${item['date'].month}/${item['date'].year}',
              style: const TextStyle(color: AppPalette.subtext, fontSize: 12),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCallHistory() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: callHistory.length,
      itemBuilder: (context, index) {
        final call = callHistory[index];
        return Card(
          color: AppPalette.cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppPalette.border),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppPalette.primary,
              child: Icon(Icons.call, color: Colors.white),
            ),
            title: Text(
              call['with'],
              style: const TextStyle(color: AppPalette.text),
            ),
            subtitle: Text('Duration: ${call['duration']}'),
            trailing: Text(
              '${call['date'].day}/${call['date'].month}/${call['date'].year}',
              style: const TextStyle(color: AppPalette.subtext, fontSize: 12),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPayments() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final txn = transactions[index];
        Color chipColor = txn['status'] == 'Expired'
            ? Colors.redAccent
            : Colors.green;
        return Card(
          color: AppPalette.cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppPalette.border),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppPalette.soft,
              child: Icon(Icons.receipt_long, color: AppPalette.primary),
            ),
            title: Text(
              txn['id'],
              style: const TextStyle(color: AppPalette.text),
            ),
            subtitle: Text('${txn['method']} • ${txn['amount']}'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${txn['date'].day}/${txn['date'].month}/${txn['date'].year}',
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 4),
                Chip(
                  label: Text(
                    txn['status'],
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                  ),
                  backgroundColor: chipColor,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
