import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AttendanceDetailScreen extends StatefulWidget {
  const AttendanceDetailScreen({Key? key}) : super(key: key);

  @override
  _AttendanceDetailScreenState createState() => _AttendanceDetailScreenState();
}

class _AttendanceDetailScreenState extends State<AttendanceDetailScreen> {
  bool showWeekly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Attendance Details",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Attendance (Semi-circle)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1D1E33),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text("Overall Attendance",
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            startDegreeOffset: 180,
                            sectionsSpace: 0,
                            centerSpaceRadius: 60,
                            sections: [
                              PieChartSectionData(
                                color: Colors.blue,
                                value: 78,
                                radius: 18,
                                title: '',
                              ),
                              PieChartSectionData(
                                color: Colors.grey.shade800,
                                value: 22,
                                radius: 18,
                                title: '',
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          "78%",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Subjects
            const Text("Subjects",
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            const SizedBox(height: 12),

            subjectCard("Maths", 24, 30, Colors.blue),
            subjectCard("Science", 13, 20, Colors.blue),
            subjectCard("English", 27, 30, Colors.blue),
            subjectCard("History", 21, 30, Colors.blue),
            subjectCard("Computer", 17, 20, Colors.blue),

            const SizedBox(height: 20),

            // Trend Analysis
            const Text("Trend Analysis",
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            const SizedBox(height: 12),

            Row(
              children: [
                choiceButton("Weekly", showWeekly),
                const SizedBox(width: 8),
                choiceButton("Monthly", !showWeekly),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1D1E33),
                borderRadius: BorderRadius.circular(16),
              ),
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  gridData: FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final style =
                              const TextStyle(color: Colors.white70, fontSize: 12);
                          if (showWeekly) {
                            const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                            return Text(days[value.toInt() % 7], style: style);
                          } else {
                            return Text("${value.toInt() + 1}", style: style);
                          }
                        },
                      ),
                    ),
                  ),
                  barGroups: showWeekly
                      ? _weeklyData()
                      : _monthlyData(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget subjectCard(String subject, int attended, int total, Color color) {
    double percent = (attended / total) * 100;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E33),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subject,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              Text("${percent.toInt()}%",
                  style: const TextStyle(color: Colors.blue, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          Text("Attended $attended / $total classes",
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percent / 100,
            backgroundColor: Colors.grey.shade800,
            color: color,
          ),
        ],
      ),
    );
  }

  Widget choiceButton(String text, bool selected) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            showWeekly = (text == "Weekly");
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.blue : const Color(0xFF1D1E33),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: selected ? Colors.blue : Colors.white70, width: 1),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: selected ? Colors.white : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Sample Weekly Data
  List<BarChartGroupData> _weeklyData() {
    return [
      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 4, color: Colors.blue)]),
      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 6, color: Colors.blue)]),
      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 7, color: Colors.blue)]),
      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 5, color: Colors.blue)]),
      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 8, color: Colors.blue)]),
      BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 3, color: Colors.blue)]),
      BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 5, color: Colors.blue)]),
    ];
  }

  // Sample Monthly Data
  List<BarChartGroupData> _monthlyData() {
    return List.generate(
      30,
      (index) => BarChartGroupData(
          x: index,
          barRods: [BarChartRodData(toY: (index % 10 + 3).toDouble(), color: Colors.blue)]),
    );
  }
}

