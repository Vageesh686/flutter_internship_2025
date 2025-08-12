import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_us_page.dart';
import 'feedback_page.dart';
import 'study_materials_page.dart';
import 'notifications_page.dart';
import 'settings_page.dart';

class AppDrawer extends StatelessWidget {
  final void Function(bool)? onThemeChanged;
  final bool isDarkMode;

  const AppDrawer({super.key, this.onThemeChanged, this.isDarkMode = false});

  Future<void> _openURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Colors.black54),
            ),
            accountName: const Text("John Doe"),
            accountEmail: const Text("student@college.edu"),
          ),

          const Divider(),

          _drawerItem(context, Icons.check_circle_outline, "  Attendance", () {
            _openURL("https://parents.msrit.edu/newparentseven/");
          }),
          _drawerItem(context, Icons.grade, "  Grades/Results", () {
            _openURL("https://exam.msrit.edu/");
          }),
          _drawerItem(context, Icons.calendar_month, "  Events/News", () {
            _openURL("http://msrit.edu/news.html");
          }),
          _drawerItem(context, Icons.book, "  Study Materials", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const StudyMaterialsPage()),
            );
          }),
          _drawerItem(context, Icons.notifications, "  Notifications", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            );
          }),

          const Divider(),

          _drawerItem(context, Icons.help_outline, "  Help and About Us", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutUsPage()),
            );
          }),
          _drawerItem(context, Icons.feedback, "  Feedback", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FeedbackPage()),
            );
          }),
          _drawerItem(context, Icons.settings, "  Settings", () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsPage(
                  isDarkMode: isDarkMode,
                  onThemeChanged: onThemeChanged!,
                ),
              ),
            );
          }),

          const Divider(),
          _drawerItem(context, Icons.logout, "  Logout", () {
            Navigator.pop(context);
            // Add logout logic here if needed
          }),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: const Color(0xFF333232),
      ), // Icon color updated here
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      horizontalTitleGap: 0,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      hoverColor: Colors.grey.withOpacity(0.1),
      splashColor: Theme.of(context).primaryColor.withOpacity(0.1),
    );
  }
}
