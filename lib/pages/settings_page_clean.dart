import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  String _language = 'English';

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout', style: TextStyle(color: Colors.black87)),
        content: const Text('Are you sure you want to logout?', style: TextStyle(color: Colors.black87)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logged out (demo)')));
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: primary,
      ),
      backgroundColor: const Color(0xFFFDFBFF),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),

          // Account
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(Icons.person_outline, color: primary),
              title: const Text('Account', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: const Text('Manage your account details', style: TextStyle(color: Colors.black54)),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: () => showModalBottomSheet(
                context: context,
                builder: (_) => Container(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Account settings (demo)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                        SizedBox(height: 8),
                        Text('Change name, email, password, and phone number.', style: TextStyle(color: Colors.black87)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Notifications
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SwitchListTile(
              value: _notificationsEnabled,
              activeColor: primary,
              title: const Text('Notifications', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: const Text('Receive updates and reminders', style: TextStyle(color: Colors.black54)),
              onChanged: (v) => setState(() => _notificationsEnabled = v),
            ),
          ),

          const SizedBox(height: 12),

          // Appearance
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SwitchListTile(
              value: _darkMode,
              activeColor: primary,
              title: const Text('Use dark mode', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: const Text('Reduce eye strain and save battery', style: TextStyle(color: Colors.black54)),
              onChanged: (v) => setState(() => _darkMode = v),
            ),
          ),

          const SizedBox(height: 12),

          // Language
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(Icons.language, color: primary),
              title: const Text('Language', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: Text(_language, style: const TextStyle(color: Colors.black54)),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: () async {
                final selection = await showModalBottomSheet<String>(
                  context: context,
                  builder: (context) => Container(
                    color: Colors.white,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text('English', style: TextStyle(color: Colors.black87)),
                          onTap: () => Navigator.pop(context, 'English'),
                        ),
                        ListTile(
                          title: const Text('తెలుగు', style: TextStyle(color: Colors.black87)),
                          onTap: () => Navigator.pop(context, 'తెలుగు'),
                        ),
                        ListTile(
                          title: const Text('हिंदी', style: TextStyle(color: Colors.black87)),
                          onTap: () => Navigator.pop(context, 'हिंदी'),
                        ),
                      ],
                    ),
                  ),
                );
                if (selection != null) setState(() => _language = selection);
              },
            ),
          ),

          const SizedBox(height: 12),

          // Privacy
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(Icons.lock_outline, color: primary),
              title: const Text('Privacy & Security', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: const Text('Manage permissions and data', style: TextStyle(color: Colors.black54)),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: () => Navigator.pushNamed(context, '/privacy'),
            ),
          ),

          const SizedBox(height: 12),

          // About
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(Icons.info_outline, color: primary),
              title: const Text('About', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              subtitle: const Text('App version and legal info', style: TextStyle(color: Colors.black54)),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: () => Navigator.pushNamed(context, '/about'),
            ),
          ),

          const SizedBox(height: 20),

          // Logout
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primary),
              onPressed: _showLogoutDialog,
              child: const Text('Logout'),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
