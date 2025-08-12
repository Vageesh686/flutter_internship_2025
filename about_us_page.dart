import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        title:
            const Text('About Us', style: TextStyle(color: Color(0xFFB7B7B7))),
        iconTheme: theme.iconTheme,
        leading: BackButton(
            color: theme.iconTheme.color,
            onPressed: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          DashboardPage(userName: "John Doe")));
            }),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _animatedContainer(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF97B7A6),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                margin: const EdgeInsets.only(bottom: 22),
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/dummy_pic.jpg'),
                    backgroundColor: const Color(0xFFB7B7B7),
                  ),
                ),
              ),
            ),
            _animatedContainer(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFB7B7B7),
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "We are a distributed team working from several countries, focused on building a unique and fulfilling workplace.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "We aim to create the best products to help our users grow and manage their work more effectively. Since our inception, we've been committed to rethinking traditional practices and fostering innovation.",
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    SizedBox(height: 18),
                    Text(
                      "You can edit this text to reflect your team’s core values, mission, and story.",
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            _animatedContainer(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF97B7A6),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: const Text(
                  "Contact: email@example.com\nLocation: 15 countries worldwide",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _animatedContainer({required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, opacity, child) {
        return Opacity(opacity: opacity, child: child);
      },
      child: child,
    );
  }
}
