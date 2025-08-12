import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AssignmentsPage extends StatefulWidget {
  const AssignmentsPage({super.key});

  @override
  State<AssignmentsPage> createState() => _AssignmentsPageState();
}

class _AssignmentsPageState extends State<AssignmentsPage> {
  final TextEditingController _controller = TextEditingController();
  List<String> _assignments = [];

  @override
  void initState() {
    super.initState();
    _loadAssignments();
  }

  // Load saved assignments from SharedPreferences
  Future<void> _loadAssignments() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _assignments = prefs.getStringList('assignments') ?? [];
    });
  }

  // Save assignments list
  Future<void> _saveAssignments() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('assignments', _assignments);
  }

  // Add a new assignment
  void _addAssignment() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _assignments.add(text);
      });
      _saveAssignments();
      _controller.clear();
    }
  }

  // Delete an assignment
  void _deleteAssignment(int index) {
    setState(() {
      _assignments.removeAt(index);
    });
    _saveAssignments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7B2AD), // same as your old page
      appBar: AppBar(
        title: const Text(
          'Assignments',
          style: TextStyle(color: Color(0xFFB7B7B7)),
        ),
        backgroundColor: const Color(0xFF333232),
        iconTheme: const IconThemeData(color: Color(0xFFB7B7B7)),
      ),
      body: Column(
        children: [
          // New input bar to add assignments
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Enter new assignment...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addAssignment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF97B7A6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),

          // Assignment list
          Expanded(
            child: _assignments.isEmpty
                ? const Center(
                    child: Text(
                      'No assignments yet!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _assignments.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: const Color(0xFF97B7A6), // old tile color
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(
                            _assignments[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.white),
                            onPressed: () => _deleteAssignment(index),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
