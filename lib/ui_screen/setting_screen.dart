import 'package:codealpha_random_quote_generator/app_theme/app_theme.dart';
import 'package:codealpha_random_quote_generator/ui_screen/abouts_us.dart';
import 'package:codealpha_random_quote_generator/ui_screen/drawer.dart';
import 'package:codealpha_random_quote_generator/ui_screen/help_center_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Setings'),
        //elevation: 1,
        //shadowColor: Colors.white70,
      ),
      drawer: drawer(context),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text("Settings", style: textTheme.titleLarge),
            Text(
              'Coustomize your contemplative experience',
              style: textTheme.titleSmall,
            ),
            SizedBox(height: 50),
            Text('GENERAL'),
            SizedBox(
              height: 200,
              width: double.infinity,
              child: ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.notifications),
                    title: Text('Notificatiobs'),
                    subtitle: Text('Daily wisdom alerts and reminders.'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: Icon(Icons.color_lens),
                    title: Text('Theme'),
                    subtitle: Text('Light,dark or system defauit'),
                    trailing: Switch(
                      value:
                          context.read<AppTheme>().themeMode == ThemeMode.dark,
                      onChanged: (_) => context.read<AppTheme>().togele(),
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),

            Text('SUPPORT'),
            SizedBox(
              height: 250,
              width: double.infinity,
              child: ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('Abouts'),
                    subtitle: Text('Version 1.0.0 , Tearm of Service'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AboutUsScreen(),
                        ),
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.help_outlined),
                    title: Text('Help Center'),
                    subtitle: Text('Get assistance and FAQ.'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HelpCenterScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Divider(),

            Center(child: Text('Version :1.0.0')),
          ],
        ),
      ),
    );
  }
}
