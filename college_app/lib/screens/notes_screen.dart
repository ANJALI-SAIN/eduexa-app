// lib/screens/notes_screen.dart
import 'package:flutter/material.dart';

class NotesScreen extends StatelessWidget {
  final bool readOnly; // if true: student sees only, no add/delete
  final String? title;

  const NotesScreen({super.key, this.readOnly = true, this.title});

  @override
  Widget build(BuildContext context) {
    // sample notes - later will come from backend
    final List<Map<String, String>> notes = [
      {"title": "DSA notes - Lecture 5", "desc": "Stack & Queue examples"},
      {"title": "Cloud notes - Week 2", "desc": "Cloud fundamentals & models"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        title: Text(title ?? "Class Notes"),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0A0E21), Color(0xFF1B1E36)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: notes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, idx) {
                  final n = notes[idx];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF1F243F), Color(0xFF2E3A4E)]),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 8)],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.book, color: Colors.blue, size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(n["title"]!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              Text(n["desc"]!, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                        // STUDENT: no delete/add icons; teacher would see controls later
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            if (readOnly)
              const Text("You can view notes here. Teacher will upload new notes.",
                  style: TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }
}
