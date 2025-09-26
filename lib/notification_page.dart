import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color drawerColor = Colors.blue.shade700;
    final Color iconColor = Colors.white;
    final Color tileColor = Colors.blue.shade100;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: drawerColor,
      ),
      drawer: Drawer(
        child: Container(
          color: const Color(0xFFF8F1E4), // light background
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: Color(0xFF29A1F7), // blue header
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage("https://picsum.photos/100"),
                    ),
                    SizedBox(height: 10),
                    Text("Welcome, User!",
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.black87),
                title: const Text('Settings', style: TextStyle(color: Colors.black87)),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const SettingsPage(),
                  ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.help_outline, color: Colors.black87),
                title: const Text('Help & Support', style: TextStyle(color: Colors.black87)),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const HelpSupportPage(),
                  ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.black87),
                title: const Text('Logout', style: TextStyle(color: Colors.black87)),
                onTap: () {
                  // Add logout logic here
                  Navigator.of(context).pop();
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Logout'),
                      content: const Text('You have been logged out.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NotificationTile(
            icon: Icons.home,
            title: 'New Property Added',
            subtitle: 'A new 2BHK flat is now available in Kakinada.',
            time: 'Just now',
          ),
          NotificationTile(
            icon: Icons.favorite,
            title: 'Wishlist Update',
            subtitle: 'A property in your wishlist has a price drop!',
            time: '10 min ago',
          ),
          NotificationTile(
            icon: Icons.notifications_active,
            title: 'Reminder',
            subtitle: 'Don\'t forget to check out new listings in Vizag.',
            time: '1 hr ago',
          ),
          NotificationTile(
            icon: Icons.local_offer,
            title: 'Special Offer',
            subtitle: 'Get 10% off on your first booking.',
            time: '2 hrs ago',
          ),
        ],
      ),
    );
  }
}

// Settings Page
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF29A1F7),
      ),
      body: const Center(
        child: Text('Settings page content goes here.'),
      ),
    );
  }
}

// Help & Support Page
class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: const Color(0xFF29A1F7),
      ),
      body: const Center(
        child: Text('Help & Support content goes here.'),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;

  const NotificationTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        leading: Icon(icon, color: Colors.amber, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ),
    );
  }
}
