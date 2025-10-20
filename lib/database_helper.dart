import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class UserTask {
  int? taskId;
  String taskDescription;
  bool isDone;

  UserTask({this.taskId, required this.taskDescription, this.isDone = false});

  // Convert task to database-friendly format
  Map<String, dynamic> toDatabaseFormat() {
    return {
      'id': taskId,
      'name': taskDescription,
      'isCompleted': isDone ? 1 : 0,
    };
  }

  // Create task from database data
  factory UserTask.fromDatabaseData(Map<String, dynamic> data) {
    return UserTask(
      taskId: data['id'],
      taskDescription: data['name'],
      isDone: data['isCompleted'] == 1,
    );
  }

  // Backward compatibility getters and setters
  int? get id => taskId;
  set id(int? value) => taskId = value;

  String get name => taskDescription;
  set name(String value) => taskDescription = value;

  bool get isCompleted => isDone;
  set isCompleted(bool value) => isDone = value;

  // Backward compatibility methods
  Map<String, dynamic> toMap() => toDatabaseFormat();
  factory UserTask.fromMap(Map<String, dynamic> map) => UserTask.fromDatabaseData(map);
}

class TaskStorageManager {
  static final TaskStorageManager _singleInstance = TaskStorageManager._createInstance();
  factory TaskStorageManager() => _singleInstance;
  TaskStorageManager._createInstance();

  static Database? _taskDatabase;

  Future<Database> get taskDatabase async {
    if (_taskDatabase != null) return _taskDatabase!;
    _taskDatabase = await _setupDatabase();
    return _taskDatabase!;
  }

  Future<Database> _setupDatabase() async {
    String databasePath = join(await getDatabasesPath(), 'user_tasks.db');
    return await openDatabase(
      databasePath,
      version: 1,
      onCreate: _createTasksTable,
    );
  }

  Future<void> _createTasksTable(Database database, int version) async {
    await database.execute('''
      CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        isCompleted INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // Save a new task to storage
  Future<int> saveNewTask(UserTask userTask) async {
    final database = await taskDatabase;
    return await database.insert('tasks', userTask.toDatabaseFormat());
  }

  // Retrieve all saved tasks
  Future<List<UserTask>> getAllSavedTasks() async {
    final database = await taskDatabase;
    final List<Map<String, dynamic>> taskData = await database.query('tasks');
    return List.generate(taskData.length, (index) {
      return UserTask.fromDatabaseData(taskData[index]);
    });
  }

  // Update an existing task
  Future<int> updateExistingTask(UserTask userTask) async {
    final database = await taskDatabase;
    return await database.update(
      'tasks',
      userTask.toDatabaseFormat(),
      where: 'id = ?',
      whereArgs: [userTask.taskId],
    );
  }

  // Remove a task permanently
  Future<int> removeTaskPermanently(int taskId) async {
    final database = await taskDatabase;
    return await database.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [taskId],
    );
  }

  // Close the database connection
  Future<void> closeDatabase() async {
    final database = await taskDatabase;
    database.close();
  }

  // Backward compatibility methods
  Future<int> insertTask(UserTask task) => saveNewTask(task);
  Future<List<UserTask>> getAllTasks() => getAllSavedTasks();
  Future<int> updateTask(UserTask task) => updateExistingTask(task);
  Future<int> deleteTask(int id) => removeTaskPermanently(id);
  Future<void> close() => closeDatabase();
}

// Backward compatibility aliases
typedef Task = UserTask;
typedef DatabaseHelper = TaskStorageManager;