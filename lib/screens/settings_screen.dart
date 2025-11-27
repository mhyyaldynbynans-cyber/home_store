import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          ListTile(
            title: Text("Notifications"),
            trailing: Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            title: Text("Language"),
            trailing: PopupMenuButton<String>(
              itemBuilder: (context) {
                return [
                  PopupMenuItem(value: 'English', child: Text('English')),
                  PopupMenuItem(value: 'Arabic', child: Text('Arabic')),
                ];
              },
            ),
          ),
        ],
      ),
    );
  }
}
