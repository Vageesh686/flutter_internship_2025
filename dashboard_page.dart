


import 'package:flutter/material.dart';
import 'timetable.dart';
import 'assignments.dart';
import 'announcements.dart';
import 'app_drawer.dart';

class DashboardPage extends StatelessWidget {
  final String userName;
  final void Function(bool)? onThemeChanged;
  final bool isDarkMode;

  const DashboardPage({
    super.key,
    required this.userName,
    this.onThemeChanged,
    this.isDarkMode = false,
  });

  String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  @override
  Widget build(BuildContext context) {
    final cards = [
      _DashboardCardData(
          title: "Today's Timetable",
          icon: Icons.schedule,
          color: Colors.indigo,
          page:  TimetablePage()),
      _DashboardCardData(
          title: "Assignments",
          icon: Icons.assignment,
          color: Colors.deepOrange,
          page: const AssignmentsPage()),
      _DashboardCardData(
          title: "Announcements",
          icon: Icons.announcement,
          color: Colors.green,
          page: const AnnouncementsPage()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("${greeting()}, $userName!",
            style: const TextStyle(color: Color(0xFFB7B7B7))),
        backgroundColor: const Color(0xFF333232),
        iconTheme: const IconThemeData(color: Color(0xFFB7B7B7)),
      ),
      drawer: AppDrawer(
        onThemeChanged: onThemeChanged,
        isDarkMode: isDarkMode,
      ),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: cards.length,
          itemBuilder: (context, index) {
            final card = cards[index];
            // Each card has a fade + slide animation
            return TweenAnimationBuilder<Offset>(
              duration: Duration(milliseconds: 400 + (index * 120)),
              tween: Tween(begin: const Offset(1, 0), end: Offset.zero),
              curve: Curves.easeOut,
              builder: (context, offset, child) {
                return Transform.translate(
                  offset: Offset(offset.dx * 100, 0),
                  child: Opacity(opacity: 1 - offset.dx, child: child),
                );
              },
              child: DashboardCard(
                title: card.title,
                icon: card.icon,
                color: card.color,
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => card.page,
                    )),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardCardData {
  final String title;
  final IconData icon;
  final Color color;
  final Widget page;

  _DashboardCardData({
    required this.title,
    required this.icon,
    required this.color,
    required this.page,
  });
}

class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).cardColor,
      margin: const EdgeInsets.symmetric(vertical: 12),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
