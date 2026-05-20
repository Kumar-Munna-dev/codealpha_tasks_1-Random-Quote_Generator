import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About Us"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.format_quote, size: 50, color: Colors.blue),
            ),

            const SizedBox(height: 16),

            const Text(
              "Daily Quotes App",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            const Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 20),

            const Text(
              "Our app provides daily motivational and inspirational quotes "
              "to keep you positive and focused. Discover new thoughts every day "
              "and share them with your friends.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            _sectionTitle("Features"),
            _featureItem("✔ Daily new quotes"),
            _featureItem("✔ Save favorite quotes"),
            _featureItem("✔ Share quotes easily"),
            _featureItem("✔ Clean and simple UI"),

            const SizedBox(height: 25),

            _sectionTitle("Developer"),
            const Text("Munna Kumar", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 5),
            const Text(
              "Flutter Developer",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            _sectionTitle("Contact"),
            const SizedBox(height: 10),

            ListTile(
              leading: const Icon(Icons.email),
              title: const Text("Email"),
              subtitle: const Text("flutterdeveloper37@gmail.com"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.link),
              title: const Text("Website"),
              subtitle: const Text("www.a2tool.com"),
              onTap: () {},
            ),

            const SizedBox(height: 20),

            const Text(
              "Made with ❤️ using Flutter",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _featureItem(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(text, style: const TextStyle(fontSize: 15)),
      ),
    );
  }
}
