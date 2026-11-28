// lib/main.dart

import 'package:flutter/material.dart';

// ---------------------------------------------------------------
// Simple data model representing a single todo task.
// ---------------------------------------------------------------
class Task {
  // The human‑readable title of the task.
  final String title;

  // Whether the task is marked as completed.
  bool isDone;

  Task({required this.title, this.isDone = false});
}

// ---------------------------------------------------------------
// HomeScreen – displays a list of tasks and allows adding new ones.
// ---------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List of tasks; start with two dummy entries to see the UI.
  final List<Task> _tasks = [
    Task(title: 'Buy groceries'), // Task 1 – not completed
    Task(title: 'Walk the dog', isDone: true), // Task 2 – already done
  ];

  // Controller for the TextField where the user types a new task.
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    // Clean up the controller when the widget is removed.
    _controller.dispose();
    super.dispose();
  }

  // Helper to add a new task if the input is not empty.
  void _addTask() {
    final text = _controller.text.trim();
    if (text.isEmpty) return; // Do not add empty tasks.
    setState(() {
      _tasks.add(Task(title: text)); // Append new task.
      _controller.clear(); // Clear the input field.
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
      ),
      // Use a Column: ListView expands, bottom row holds input & button.
      body: Column(
        children: [
          // Expanded ListView shows all tasks.
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return ListTile(
                  leading: Checkbox(
                    value: task.isDone,
                    onChanged: (value) {
                      setState(() {
                        task.isDone = value ?? false;
                      });
                    },
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        _tasks.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),
          // Input row – TextField + Add button.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: Row(
              children: [
                // Expanded TextField takes remaining width.
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter new task',
                    ),
                    onSubmitted: (_) => _addTask(), // Press Enter to add.
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// Entry point of the Flutter app – runs HomeScreen.
// ---------------------------------------------------------------
void main() {
  runApp(const MaterialApp(
    home: HomeScreen(),
    debugShowCheckedModeBanner: false,
  ));
}
