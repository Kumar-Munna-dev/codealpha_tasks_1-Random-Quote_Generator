import 'package:codealpha_random_quote_generator/ui_screen/abouts_us.dart';
import 'package:codealpha_random_quote_generator/ui_screen/help_center_screen.dart';
import 'package:flutter/material.dart';

Widget drawer(BuildContext context) {
  final tt = Theme.of(context).textTheme;
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        Center(
          child: DrawerHeader(
            decoration: const BoxDecoration(),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50),
                ),
                Text('Daily Quotes App', style: tt.titleLarge),
                const Text('Version: 1.0.0'),
              ],
            ),
          ),
        ),

        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () => Navigator.pop(context),
        ),

        ListTile(
          leading: const Icon(Icons.info),
          title: const Text('About Us'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutUsScreen()),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.help_center),
          title: const Text('Help Center'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
            );
          },
        ),
      ],
    ),
  );
}
