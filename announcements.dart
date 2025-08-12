import 'package:flutter/material.dart';

class AnnouncementsPage extends StatelessWidget {
  const AnnouncementsPage({super.key});

  final List<Map<String, String>> announcements = const [
    {
      "title": "Exam Schedule Released",
      "message": "Check portal for details.",
      "time": "09 Aug, 10:00 AM",
    },
    {
      "title": "New Assignment",
      "message": "Physics project due next week.",
      "time": "08 Aug, 1:30 PM",
    },
    {
      "title": "Event",
      "message": "Cultural Fest this Friday!",
      "time": "07 Aug, 5:00 PM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Announcements")),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final a = announcements[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: const Icon(Icons.announcement, color: Colors.blue),
              title: Text(
                a["title"] ?? "",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(a["message"] ?? ""),
              trailing: Text(
                a["time"] ?? "",
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          );
        },
      ),
    );
  }
}
