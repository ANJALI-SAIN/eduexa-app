// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../widgets/attendance_card.dart';
import 'notes_screen.dart';
import 'analysis_screen.dart';
import 'todo_screen.dart';
import 'insights_screen.dart';
import 'chat_screen.dart';
import 'assignment_submission_screen.dart'; // 👈 Assignment screen import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0E21), Color(0xFF1B1E36)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // ✅ Main scrollable dashboard content
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Top bar with PopupMenu
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Dashboard",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold),
                        ),
                        PopupMenuButton<String>(
                          color: const Color(0xFF1D1E33),
                          icon: const CircleAvatar(
                            backgroundColor: Colors.blue,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          onSelected: (value) {
                            if (value == "settings") {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Settings clicked")),
                              );
                            } else if (value == "logout") {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Logged out")),
                              );
                              // 👉 yaha tum logout ka logic add kar sakte ho
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: "settings",
                              child: Text("Settings",
                                  style: TextStyle(color: Colors.white)),
                            ),
                            const PopupMenuItem(
                              value: "logout",
                              child: Text("Logout",
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      "Hello, Student 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Attendance card
                    const AttendanceCard(),
                    const SizedBox(height: 16),

                    // Academic Summary
                    _buildCard(
                      title: "Academic Summary",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          _SummaryItem(label: "GPA", value: "8.2"),
                          _SummaryItem(label: "Credits", value: "72"),
                          _SummaryItem(label: "Subjects", value: "24"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Assignments
                    _buildCard(
                      title: "Upcoming Assignments",
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.book, color: Colors.blue),
                            title: const Text("DSA Project Report",
                                style: TextStyle(color: Colors.white)),
                            subtitle: const Text("Due: 28 Aug",
                                style: TextStyle(color: Colors.white70)),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const AssignmentSubmissionScreen(
                                    title: "DSA Project Report",
                                    dueDate: "28 Aug",
                                  ),
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.book, color: Colors.blue),
                            title: const Text("Cloud Computing Quiz",
                                style: TextStyle(color: Colors.white)),
                            subtitle: const Text("Due: 30 Aug",
                                style: TextStyle(color: Colors.white70)),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const AssignmentSubmissionScreen(
                                    title: "Cloud Computing Quiz",
                                    dueDate: "30 Aug",
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Notices
                    _buildCard(
                      title: "Notices",
                      child: Column(
                        children: const [
                          ListTile(
                            leading:
                                Icon(Icons.notifications, color: Colors.blue),
                            title: Text("Holiday on 29th Aug",
                                style: TextStyle(color: Colors.white)),
                          ),
                          ListTile(
                            leading:
                                Icon(Icons.notifications, color: Colors.blue),
                            title: Text(
                                "Exam form submission last date: 31 Aug",
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),

              // ✅ Bottom floating tab row
              Positioned(
                left: 0,
                right: 0,
                bottom: 16,
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F1722).withOpacity(0.95),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.45),
                          blurRadius: 8,
                          offset: const Offset(0, 6),
                        )
                      ],
                    ),
                    width: MediaQuery.of(context).size.width * 0.94,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _smallTab(
                          context,
                          icon: Icons.menu_book,
                          label: "Notes",
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const NotesScreen(readOnly: false))),
                        ),
                        _smallTab(
                          context,
                          icon: Icons.bar_chart,
                          label: "Analysis",
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const AnalysisScreen())),
                        ),
                        _smallTab(
                          context,
                          icon: Icons.checklist,
                          label: "To-Do",
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const TodoScreen())),
                        ),
                        _smallTab(
                          context,
                          icon: Icons.show_chart,
                          label: "Insights",
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const InsightsScreen())),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ✅ Floating Chatbot button (AI)
              Positioned(
                bottom: 90,
                right: 20,
                child: FloatingActionButton(
                  backgroundColor: Colors.blueAccent,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChatScreen()),
                    );
                  },
                  child: const Icon(Icons.smart_toy,
                      color: Colors.white, size: 28),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // bottom tab widget
  Widget _smallTab(BuildContext context,
      {required IconData icon,
      required String label,
      required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF111428),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.45), blurRadius: 6)
                ],
              ),
              child: Icon(icon, color: Colors.blueAccent, size: 20),
            ),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(color: Colors.white70, fontSize: 11),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // reusable card
  static Widget _buildCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1D1E33), Color(0xFF2C2F4A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(2, 4)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: const TextStyle(
                color: Colors.blueAccent,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        child,
      ]),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value,
          style: const TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(color: Colors.white70)),
    ]);
  }
}
