import 'dart:async';
import 'package:flutter/material.dart';
import 'package:taskflow/models/task.dart';
import 'package:taskflow/services/database_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;
  String _searchQuery = '';
  TaskStatus? _filterStatus;

  List<Task> get tasks {
    var filteredTasks = _tasks;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filteredTasks = filteredTasks
          .where((task) => task.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Apply status filter
    if (_filterStatus != null) {
      filteredTasks = filteredTasks.where((task) => task.status == _filterStatus).toList();
    }

    return filteredTasks;
  }

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  TaskStatus? get filterStatus => _filterStatus;

  TaskProvider() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    _isLoading = true;
    notifyListeners();
    
    _tasks = await DatabaseService.getTasks();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    // Simulate 2-second delay
    await Future.delayed(const Duration(seconds: 2));
    
    await DatabaseService.insertTask(task);
    _tasks.add(task);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    // Simulate 2-second delay
    await Future.delayed(const Duration(seconds: 2));
    
    await DatabaseService.updateTask(task);
    
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteTask(String taskId) async {
    _isLoading = true;
    notifyListeners();

    // Simulate 2-second delay
    await Future.delayed(const Duration(seconds: 2));
    
    await DatabaseService.deleteTask(taskId);
    _tasks.removeWhere((task) => task.id == taskId);
    
    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterStatus(TaskStatus? status) {
    _filterStatus = status;
    notifyListeners();
  }

  bool isTaskBlocked(Task task) {
    if (task.blockedBy == null) return false;
    
    final blockingTask = _tasks.firstWhere(
      (t) => t.id == task.blockedBy,
      orElse: () => Task(
        id: '',
        title: '',
        description: '',
        dueDate: DateTime.now(),
        status: TaskStatus.done,
      ),
    );
    
    return blockingTask.status != TaskStatus.done;
  }

  List<Task> getAvailableBlockingTasks(Task? currentTask) {
    return _tasks.where((task) => 
      currentTask == null || task.id != currentTask.id
    ).toList();
  }
}
