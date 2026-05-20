import 'package:flutter/material.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  String searchQuery = "";

  final List<Map<String, String>> faqs = [
    {
      "question": "How to get new quotes?",
      "answer":
          "Tap on the 'New Quote' button to get a fresh motivational quote.",
    },
    {
      "question": "How to save quotes?",
      "answer": "Click on the favorite icon to save quotes for later viewing.",
    },
    {
      "question": "How to share quotes?",
      "answer":
          "Use the share button to send quotes to friends via WhatsApp, etc.",
    },
    {
      "question": "Is internet required?",
      "answer":
          "No, you can view saved quotes offline. New quotes may require internet.",
    },
    {
      "question": "App is not working properly?",
      "answer":
          "Try restarting the app or clearing cache. Contact support if issue continues.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredFaqs = faqs
        .where(
          (faq) => faq["question"]!.toLowerCase().contains(
            searchQuery.toLowerCase(),
          ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Help Center"), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search help...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredFaqs.length,
              itemBuilder: (context, index) {
                final faq = filteredFaqs[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ExpansionTile(
                    title: Text(
                      faq["question"]!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(faq["answer"]!),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Add email or support action
              },
              icon: const Icon(Icons.support_agent),
              label: const Text("Contact Support"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
