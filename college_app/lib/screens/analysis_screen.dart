// lib/screens/analysis_screen.dart
import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  // sample weekly GPA/attendance values
  final List<int> weekly = [70, 75, 78, 80, 84, 82, 85];

  // sample score breakdown
  final Map<String, int> scores = {"DSA": 82, "Cloud": 76, "DBMS": 88};

  // Planner inputs
  final TextEditingController _totalLecturesController =
      TextEditingController(text: "30");
  final TextEditingController _perDayLecturesController =
      TextEditingController(text: "6");
  final TextEditingController _goalController =
      TextEditingController(text: "75");

  // current attended / total - sample
  int attended = 120;
  int total = 150;

  String planResult = "";

  @override
  void dispose() {
    _totalLecturesController.dispose();
    _perDayLecturesController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  void computePlan() {
    final totalLectures =
        int.tryParse(_totalLecturesController.text.trim()) ?? 0;
    final perDay = int.tryParse(_perDayLecturesController.text.trim()) ?? 1;
    final goal = double.tryParse(_goalController.text.trim()) ?? 75.0;

    final R = totalLectures; // total lectures left
    final neededDouble = (goal / 100.0) * (total + R) - attended;
    final needed = neededDouble <= 0 ? 0 : neededDouble.ceil();

    if (needed > R) {
      setState(() => planResult =
          "❌ Impossible: Need $needed more classes but only $R left.");
      return;
    }

    final perDayAttend = (needed / (R / perDay)).ceil();
    setState(() => planResult =
        "✅ To reach ${goal.toInt()}%, attend at least $perDayAttend out of $perDay classes daily.");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Academic Analysis"),
        backgroundColor: const Color(0xFF0A0E21),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF0A0E21), Color(0xFF1B1E36)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 📊 GPA Trend card (custom bars)
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("GPA / Attendance Trend",
                        style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 140,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(weekly.length, (i) {
                          final val = weekly[i];
                          final maxVal = weekly.reduce(math.max);
                          final height = (val / maxVal) * 110;
                          final label = ["M", "T", "W", "T", "F", "S", "S"][i];
                          return Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  height: height,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF4F8BFF),
                                          Color(0xFF67D1FF)
                                        ],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(label,
                                    style:
                                        const TextStyle(color: Colors.white70)),
                              ],
                            ),
                          );
                        }),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // 📑 Score breakdown
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Score Breakdown",
                        style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    const SizedBox(height: 10),
                    ...scores.entries.map((e) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(e.key,
                                  style:
                                      const TextStyle(color: Colors.white70)),
                              Text("${e.value}",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        )),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // 💡 Recommendations
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Recommendations",
                        style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    SizedBox(height: 10),
                    Text(
                        "📌 Focus on Cloud concepts.\n📌 Practice more DSA problems.\n📌 Revise DBMS weekly.\n📌 Use Coursera / YouTube resources for weak areas.",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 🧮 Planner to reach target %
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Attendance Calculator",
                        style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                            child: _tinyField(
                                controller: _totalLecturesController,
                                label: "Total lectures left")),
                        const SizedBox(width: 8),
                        Expanded(
                            child: _tinyField(
                                controller: _perDayLecturesController,
                                label: "Lectures per day")),
                        const SizedBox(width: 8),
                        Expanded(
                            child: _tinyField(
                                controller: _goalController, label: "Goal %")),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: computePlan,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent),
                      child: const Text("Compute Plan"),
                    ),
                    const SizedBox(height: 12),

                    // Result box
                    if (planResult.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B2236),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(planResult,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 14)),
                      ),

                    const SizedBox(height: 8),
                    Text("📊 Current: $attended / $total classes attended",
                        style:
                            const TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tinyField(
      {required TextEditingController controller, required String label}) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF111426),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF1D1E33), Color(0xFF2C2F4A)]),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 6,
              offset: const Offset(2, 4))
        ],
      ),
      child: child,
    );
  }
}
