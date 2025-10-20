# My Daily Task Manager App

A friendly Flutter task management application with local persistence and beautiful theming. Built with human-readable code and intuitive variable names!

## ✨ Features

### Core Functionality

- ✅ **Add New Tasks**: Use the "What do you need to do?" input field
- ✅ **Mark Complete**: Checkbox to mark tasks as done or pending
- ✅ **Remove Tasks**: Delete button to permanently remove tasks
- ✅ **Scrollable List**: View all your tasks in an organized list

### Enhanced Features

- 💾 **Smart Persistence**: Tasks automatically save using SQLite database
- 🌙 **Theme Switching**: Toggle between beautiful light and dark modes
- 📱 **Modern Design**: Clean Material Design 3 interface
- 🎯 **User-Friendly**: Intuitive messages and helpful tooltips

## 🏗️ Code Architecture (Humanized!)

### Meaningful Variable Names

- `allUserTasks` instead of `_tasks`
- `newTaskNameController` instead of `_textController`
- `taskStorage` instead of `_databaseHelper`
- `createNewTask()` instead of `_addTask()`
- `toggleTaskStatus()` instead of `_toggleTaskCompletion()`
- `removeTaskPermanently()` instead of `_deleteTask()`

### Intuitive Class Names

- `TaskManagerApp` instead of `MyApp`
- `UserTask` instead of `Task` (with backward compatibility)
- `TaskStorageManager` instead of `DatabaseHelper`
- `isCurrentlyDarkMode` instead of `_isDarkMode`
- `switchTheme()` instead of `toggleTheme()`

### Human-Readable Methods

- `loadAllTasksFromStorage()` instead of `_loadTasks()`
- `loadUserThemePreference()` instead of `_loadTheme()`
- `toDatabaseFormat()` instead of `toMap()`
- `fromDatabaseData()` instead of `fromMap()`

## 🎨 User Interface Improvements

- **Friendly Prompts**: "What do you need to do?" instead of "Enter task name"
- **Encouraging Messages**: "🎯 No tasks yet! Add your first task above to get started."
- **Clear Labels**: "Add Task" button and "New Task" label
- **Helpful Tooltips**: "Delete this task" and theme switching guidance
- **App Title**: "My Daily Tasks" for a personal touch

## 📚 Dependencies

- `sqflite`: Local SQLite database storage
- `shared_preferences`: User preference persistence
- `provider`: Clean state management
- `path`: Database file management

## 🚀 How to Use

1. **Adding Tasks**: Type what you need to do and tap "Add Task" (or press Enter)
2. **Completing Tasks**: Check the box when you're done - task gets crossed out
3. **Deleting Tasks**: Tap the red delete icon to remove tasks forever
4. **Theme Toggle**: Tap the sun/moon icon to switch between light and dark modes
5. **Automatic Saving**: Everything saves automatically - no worries about losing data!

## 🔧 Technical Benefits

- **Maintainable Code**: Self-documenting variable and function names
- **Backward Compatible**: Old code still works with alias mappings
- **Clean Architecture**: Separation of concerns with meaningful class names
- **User-Centric**: Interface designed around user mental models
- **Cross-Platform**: Works on Android, iOS, Web, and Desktop

## 🎯 Development Philosophy

This app prioritizes **human-readable code** that makes sense to developers and **user-friendly interfaces** that feel natural to users. Every variable name tells a story, and every function name explains its purpose!
