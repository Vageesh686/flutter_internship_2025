import 'package:flutter/material.dart';

class TimetablePage extends StatelessWidget {
  TimetablePage({super.key});

  // Days as seen in your timetable image
  final List<String> days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
  ];

  // Period timings
  final List<String> times = [
    "9:00-9:55",
    "9:55-10:50",
    "11:05-12:00",
    "12:00-12:50",
    "12:50-1:45",
    "1:45-2:40",
    "2:40-3:35",
    "3:35-4:30",
  ];

  // Actual timetable data from your screenshot; each row = 1 period; each entry = subject for a day
  final List<List<String>> timetable = const [
    ["Chemistry", "Design thinking", "Maths", "Maths", "LUNCH", "English"],
    ["CAED", "CAED", "CAED", "CAED", "LUNCH", "Elective"],
    ["-", "COI", "Maths", "LUNCH", "Chemistry lab", "Design thinking"],
    [
      "Maths",
      "English",
      "Chemistry",
      "Maths",
      "Chemistry lab",
      "Chemistry lab",
    ],
    ["Design thinking", "Chemistry", "Maths", "Maths", "LUNCH", "Elective"],
    ["Elective", "Elective", "Elective", "Elective", "LUNCH", "CAED"],
    ["Elective", "Elective", "Elective", "Maths", "Chemistry lab", "Elective"],
    ["Elective", "Elective", "Maths", "Elective", "LUNCH", "-"],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weekly Timetable", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF333232),
      ),
      body: Container(
        decoration: BoxDecoration(color: Color(0xFFF7B2AD)),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Days row
            Row(
              children: [
                const SizedBox(width: 90), // for the periods/timing
                ...days
                    .map(
                      (day) => Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ],
            ),
            const SizedBox(height: 10),
            // The timetable rows
            Expanded(
              child: ListView.builder(
                itemCount: times.length,
                itemBuilder: (context, i) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Time column
                      SizedBox(
                        width: 90,
                        child: Text(
                          times[i],
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      ...List.generate(days.length, (j) {
                        final subject = timetable[i][j];
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: _SubjectCell(subject),
                          ),
                        );
                      }),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Rounded rectangle for each cell
class _SubjectCell extends StatelessWidget {
  final String subject;

  const _SubjectCell(this.subject);

  @override
  Widget build(BuildContext context) {
    final isLunch = subject.trim().toUpperCase() == "LUNCH";
    final isEmpty = subject.trim() == "-" || subject.trim().isEmpty;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: isEmpty
            ? Colors.transparent
            : (isLunch
                  ? Colors.orange.shade100
                  : Colors.white.withOpacity(0.88)),
        borderRadius: BorderRadius.circular(15),
        border: isEmpty
            ? null
            : Border.all(
                color: isLunch ? Colors.orange : Colors.blue.shade200,
                width: 1.2,
              ),
        boxShadow: isEmpty
            ? []
            : [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 3,
                  offset: const Offset(0, 1.5),
                ),
              ],
      ),
      child: Center(
        child: isEmpty
            ? null
            : Text(
                subject,
                style: TextStyle(
                  color: isLunch ? Colors.deepOrange : Colors.blueGrey[900],
                  fontWeight: isLunch ? FontWeight.bold : FontWeight.w600,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
      ),
    );
  }
}
