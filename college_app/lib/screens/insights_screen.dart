// lib/screens/insights_screen.dart
import 'package:flutter/material.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attendancePattern = [
      {"label": "Last 7 days", "value": 82},
      {"label": "Last 30 days", "value": 79},
      {"label": "Semester", "value": 81},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        title: const Text("AI Insights"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0A0E21), Color(0xFF1B1E36)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Attendance pattern
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1D1F33),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Attendance Pattern", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: attendancePattern.map((p) => Column(
                        children: [
                          Text("${p['value']}%", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text(p['label'] as String, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      )).toList()
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Quick suggestions (static but practical)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF1D1F33), borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                Text("Suggestions", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("- Attend extra lab sessions in weak subjects\n- Try weekly micro-quizzes (15 mins)\n- Use peer study groups for tougher topics\n- If attendance < 75%, prioritize core lectures", style: TextStyle(color: Colors.white70)),
              ]),
            ),

            const SizedBox(height: 12),

            // Career/skill hint
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF1D1F33), borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                Text("Career Suggestions", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("If you perform well in DSA & DBMS → consider careers in Backend / Data Engineering. "
                    "Cloud interest → Cloud DevOps / Cloud Architect. Start small projects & add to portfolio.", style: TextStyle(color: Colors.white70)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
