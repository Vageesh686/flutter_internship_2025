import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class StudyMaterialsPage extends StatelessWidget {
  const StudyMaterialsPage({super.key});

  final Color backgroundColor = const Color(0xFFF7B2AD);

  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Study Materials"),
        backgroundColor: theme.primaryColor,
        leading: BackButton(color: theme.iconTheme.color),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _animatedLinkButton(
              context,
              title: "📚 Notes Website",
              url: "https://ritnotebook.pages.dev/notes",
            ),
            const SizedBox(height: 24),
            _animatedLinkButton(
              context,
              title: "📂 Google Drive Folder",
              url:
                  "https://drive.google.com/drive/folders/1CHZQsNEDvni0NXVsAy_too-FDQ_oqddD",
            ),
          ],
        ),
      ),
    );
  }

  Widget _animatedLinkButton(BuildContext context,
      {required String title, required String url}) {
    final theme = Theme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1.0),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.cardColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        onPressed: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
        child: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
