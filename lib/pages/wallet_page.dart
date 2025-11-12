import 'package:flutter/material.dart';

/// A full-screen Wallet page that replaces the old bottom sheet.
///
/// This widget accepts the current `minutes` and an `onRecharge` callback
/// that will be invoked with the number of minutes to add when the user
/// confirms a recharge.
class WalletPage extends StatefulWidget {
  final int minutes;
  final ValueChanged<int> onRecharge;

  const WalletPage({super.key, required this.minutes, required this.onRecharge});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  int _money = 100;
  final TextEditingController _customCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _money = 100;
  }

  @override
  void dispose() {
    _customCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
        backgroundColor: const Color(0xFF8B5FBF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Current Balance: ${widget.minutes}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const Text('Add cash to your wallet:'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [100, 200, 300].map((e) {
                final selected = _money == e;
                return ChoiceChip(
                  label: Text('₹$e'),
                  selected: selected,
                  onSelected: (_) => setState(() {
                    _money = e;
                    _customCtrl.clear();
                  }),
                  selectedColor: const Color(0xFF8B5FBF),
                );
              }).toList(),
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Custom amount (e.g. 150)',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                    onChanged: (v) {
                      final parsed = int.tryParse(v) ?? 0;
                      if (parsed > 0) setState(() => _money = parsed);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    _customCtrl.clear();
                    setState(() => _money = 100);
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final minutesToAdd = (_money ~/ 10).clamp(1, 1000000);
                  widget.onRecharge(minutesToAdd);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5FBF),
                ),
                child: Text('Recharge ₹$_money'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
