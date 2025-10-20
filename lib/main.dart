import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'database_helper.dart';
import 'theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const TaskManagerApp(),
    ),
  );
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeManager, child) {
        return MaterialApp(
          title: 'My Task Manager',
          theme: themeManager.currentTheme,
          home: const TaskListScreen(),
        );
      },
    );
  }
}

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  // Collection of all user tasks
  List<Task> allUserTasks = [];
  
  // Text input controller for new task names
  final TextEditingController newTaskNameController = TextEditingController();
  
  // Database manager for storing tasks
  final DatabaseHelper taskStorage = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    loadAllTasksFromStorage();
  }

  // Retrieve all saved tasks from local storage
  Future<void> loadAllTasksFromStorage() async {
    final savedTasks = await taskStorage.getAllTasks();
    setState(() {
      allUserTasks = savedTasks;
    });
  }

  // Create and save a new task
  Future<void> createNewTask() async {
    final taskName = newTaskNameController.text.trim();
    if (taskName.isNotEmpty) {
      final newTask = Task(taskDescription: taskName);
      await taskStorage.insertTask(newTask);
      newTaskNameController.clear();
      await loadAllTasksFromStorage(); // Refresh the task list
    }
  }

  // Mark a task as complete or incomplete
  Future<void> toggleTaskStatus(int taskIndex) async {
    final selectedTask = allUserTasks[taskIndex];
    selectedTask.isCompleted = !selectedTask.isCompleted;
    await taskStorage.updateTask(selectedTask);
    await loadAllTasksFromStorage(); // Refresh the task list
  }

  // Remove a task permanently
  Future<void> removeTaskPermanently(int taskIndex) async {
    final taskToRemove = allUserTasks[taskIndex];
    if (taskToRemove.id != null) {
      await taskStorage.deleteTask(taskToRemove.id!);
      await loadAllTasksFromStorage(); // Refresh the task list
    }
  }

  @override
  void dispose() {
    newTaskNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Daily Tasks'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Theme switching button
          Consumer<ThemeProvider>(
            builder: (context, themeManager, child) {
              return IconButton(
                icon: Icon(
                  themeManager.isCurrentlyDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
                onPressed: () {
                  themeManager.switchTheme();
                },
                tooltip: themeManager.isCurrentlyDarkMode 
                    ? 'Switch to Light Mode' 
                    : 'Switch to Dark Mode',
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // New task input section
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: newTaskNameController,
                    decoration: const InputDecoration(
                      hintText: 'What do you need to do?',
                      border: OutlineInputBorder(),
                      labelText: 'New Task',
                    ),
                    onSubmitted: (_) => createNewTask(), // Quick add with Enter key
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: createNewTask,
                  child: const Text('Add Task'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Task list display
            Expanded(
              child: allUserTasks.isEmpty
                  ? const Center(
                      child: Text(
                        'Add your first task above to get started.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: allUserTasks.length,
                      itemBuilder: (context, taskIndex) {
                        final currentTask = allUserTasks[taskIndex];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: Checkbox(
                              value: currentTask.isCompleted,
                              onChanged: (_) => toggleTaskStatus(taskIndex),
                            ),
                            title: Text(
                              currentTask.name,
                              style: TextStyle(
                                decoration: currentTask.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: currentTask.isCompleted
                                    ? Colors.grey
                                    : null,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_forever, color: Colors.red),
                              onPressed: () => removeTaskPermanently(taskIndex),
                              tooltip: 'Delete this task',
                            ),
                          ),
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
