// lib/main.dart

import 'package:flutter/material.dart';

// ---------------------------------------------------------------
// Task class: data model representing a single todo task.
// ---------------------------------------------------------------
class Task {
  // The title or name of the task.
  final String title;

  // Tracks whether the task is completed (default: false).
  bool isDone;

  Task({required this.title, this.isDone = false});
}

// ---------------------------------------------------------------
// Main function: entry point where the app starts.
// ---------------------------------------------------------------
void main() {
  runApp(
    MaterialApp(
      // Hide the DEBUG banner in the top-right corner.
      debugShowCheckedModeBanner: false,
      // Enable Material 3 design and set a light lavender background.
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6A1B9A),
        scaffoldBackgroundColor: const Color(0xFFF4F3FF),
      ),
      home: const HomeScreen(),
    ),
  );
}

// ---------------------------------------------------------------
// HomeScreen: main screen where tasks are displayed and managed.
// ---------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Start with 2 dummy tasks so the UI is visible right away.
  final List<Task> _tasks = [
    Task(title: 'Buy groceries'),
    Task(title: 'Walk the dog', isDone: true),
  ];

  // Controller to read and clear text inside the TextField.
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    // Clean up the controller from memory when the screen is removed.
    _controller.dispose();
    super.dispose();
  }

  // Helper method to add a new task.
  void _addTask() {
    // Remove leading and trailing spaces before checking the input.
    final text = _controller.text.trim();

    // Do not add anything if the input is empty.
    if (text.isEmpty) return;

    setState(() {
      // Insert the new task at the top of the list (index 0).
      _tasks.insert(0, Task(title: text));
      // Clear the TextField after adding the task.
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Count how many tasks are marked as completed.
    final int completedCount = _tasks.where((task) => task.isDone).length;
    final int totalCount = _tasks.length;

    // Progress bar value must be between 0.0 and 1.0.
    final double progress = totalCount == 0 ? 0.0 : completedCount / totalCount;

    return Scaffold(
      // Column layout: header on top, task list in the middle, input bar at the bottom.
      body: Column(
        children: [
          // -------------------------------------------------------
          // 1. Purple Gradient Header (with rounded bottom corners).
          // -------------------------------------------------------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(
              // Purple gradient background.
              gradient: LinearGradient(
                colors: [Color(0xFF5E35B1), Color(0xFF8E24AA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              // Round only the bottom-left and bottom-right corners.
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main header title.
                  const Text(
                    'My Tasks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Completed tasks counter (e.g. "1 / 2 complete").
                  Text(
                    '$completedCount / $totalCount complete',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 14),
                  // White progress bar that fills based on completed tasks.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // -------------------------------------------------------
          // 2. Task List or Empty State (middle section).
          // -------------------------------------------------------
          Expanded(
            child: _tasks.isEmpty
                // Show a checklist icon and message when the list is empty.
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.checklist_rounded,
                            size: 72,
                            color: Color(0xFF9E9EBA),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Abhi koi task nahi hai, neeche se naya task add karen',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF6B6B83),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                // Show task cards in a ListView when tasks exist.
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          // Rounded card corners with radius 16.
                          borderRadius: BorderRadius.circular(16),
                          // Subtle shadow to lift the card off the background.
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          // Checkbox on the left side.
                          leading: Checkbox(
                            value: task.isDone,
                            activeColor: const Color(0xFF6A1B9A),
                            onChanged: (value) {
                              // Update isDone and refresh the UI when toggled.
                              setState(() {
                                task.isDone = value ?? false;
                              });
                            },
                          ),
                          // Task title in the middle (line-through and grey when completed).
                          title: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: task.isDone
                                  ? Colors.grey
                                  : const Color(0xFF22223B),
                            ),
                          ),
                          // Red delete icon on the right side.
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              // Remove the task from the list when delete is pressed.
                              setState(() {
                                _tasks.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // -------------------------------------------------------
          // 3. White rounded input bar and circular Add button at the bottom.
          // -------------------------------------------------------
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Container(
                padding: const EdgeInsets.only(left: 18, right: 6, top: 4, bottom: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // TextField where the user types a new task.
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Add a new task',
                          border: InputBorder.none,
                        ),
                        // Also add the task when pressing Enter on the keyboard.
                        onSubmitted: (_) => _addTask(),
                      ),
                    ),
                    // Circular Add button.
                    ElevatedButton(
                      onPressed: _addTask,
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(14),
                        backgroundColor: const Color(0xFF6A1B9A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                      ),
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
