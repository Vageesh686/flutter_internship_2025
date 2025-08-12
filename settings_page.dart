

import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final void Function(bool) onThemeChanged;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  late bool _isDarkMode;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.isDarkMode;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    if (_isDarkMode) {
      _animationController.forward();
    }
  }

  void _onThemeSwitchChanged(bool value) {
    setState(() {
      _isDarkMode = value;
      if (_isDarkMode) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
    widget.onThemeChanged(value);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text(
          "Settings",
          style: TextStyle(color: Color(0xFFB7B7B7)),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFB7B7B7)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Dark Theme",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1.1).animate(
                  CurvedAnimation(
                    parent: _animationController,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: Switch(
                  value: _isDarkMode,
                  onChanged: _onThemeSwitchChanged,
                  activeColor: const Color(0xFF97B7A6),
                ),
              ),
            ],
          ),
          // Add more settings below here...
        ],
      ),
    );
  }
}
