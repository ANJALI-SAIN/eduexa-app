// lib/screens/todo_screen.dart
import 'package:flutter/material.dart';

class TodoItem {
  String title;
  DateTime dateTime;
  TodoItem({required this.title, required this.dateTime});
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<TodoItem> _tasks = [];

  Future<void> _addTaskDialog() async {
    String title = "";
    DateTime? pickedDate;
    TimeOfDay? pickedTime;

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0E1320),
        title: const Text("Add Task", style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              style: const TextStyle(color: Colors.white),
              onChanged: (v) => title = v,
              decoration: const InputDecoration(labelText: "Task", labelStyle: TextStyle(color: Colors.white54)),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now().subtract(const Duration(days: 0)),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) pickedDate = date;
              },
              child: const Text("Pick Date"),
            ),
            const SizedBox(height: 6),
            ElevatedButton(
              onPressed: () async {
                final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                if (t != null) pickedTime = t;
              },
              child: const Text("Pick Time"),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (title.trim().isEmpty) return;
              DateTime finalDt;
              if (pickedDate == null) pickedDate = DateTime.now();
              if (pickedTime == null) pickedTime = const TimeOfDay(hour: 9, minute: 0);
              finalDt = DateTime(pickedDate!.year, pickedDate!.month, pickedDate!.day, pickedTime!.hour, pickedTime!.minute);
              setState(() => _tasks.add(TodoItem(title: title.trim(), dateTime: finalDt)));
              Navigator.pop(ctx);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _removeTask(int idx) {
    setState(() => _tasks.removeAt(idx));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do & Reminders"),
        backgroundColor: const Color(0xFF0A0E21),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0A0E21), Color(0xFF1B1E36)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        padding: const EdgeInsets.all(16),
        child: _tasks.isEmpty
            ? const Center(child: Text("No tasks. Add one.", style: TextStyle(color: Colors.white70)))
            : ListView.separated(
                itemCount: _tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, idx) {
                  final t = _tasks[idx];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161726),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.schedule, color: Colors.blue),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.title, style: const TextStyle(color: Colors.white, fontSize: 16)),
                              const SizedBox(height: 6),
                              Text("${t.dateTime.toLocal()}", style: const TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _removeTask(idx),
                          icon: const Icon(Icons.delete, color: Colors.white54),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        onPressed: _addTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
