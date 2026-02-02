import 'package:asako/features/tasks/data/datasources/tasks_api.dart';
import 'package:asako/features/tasks/data/models/task_model.dart';
import 'package:flutter/material.dart';

class TasksController extends ChangeNotifier {
  final TasksApi api;

  TasksController({required this.api});

  bool isLoading = false;
  String? error;

  List<TaskModel> tasks = [];

  TaskStatus? filterStatus;
  TaskPriority? filterPriority;
  String? filterDate; // "YYYY-MM-DD"

  Future<void> loadTasks() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      tasks = await api.getTasks(
        status: filterStatus != null ? taskStatusToString(filterStatus!) : null,
        priority: filterPriority != null ? taskPriorityToString(filterPriority!) : null,
        date: filterDate,
      );
    } catch (e) {
      error = "Erreur de chargement des tâches.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(TaskModel task) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final created = await api.createTask(task);
      tasks.insert(0, created);
    } catch (_) {
      error = "Impossible d'ajouter la tâche.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> editTask(int id, TaskModel task) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final updated = await api.updateTask(id, task);
      final idx = tasks.indexWhere((t) => t.id == id);
      if (idx != -1) tasks[idx] = updated;
    } catch (_) {
      error = "Impossible de modifier la tâche.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeTask(int id) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await api.deleteTask(id);
      tasks.removeWhere((t) => t.id == id);
    } catch (_) {
      error = "Impossible de supprimer la tâche.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setStatusFilter(TaskStatus? s) {
    filterStatus = s;
    notifyListeners();
  }

  void setPriorityFilter(TaskPriority? p) {
    filterPriority = p;
    notifyListeners();
  }

  void setDateFilter(String? date) {
    filterDate = date;
    notifyListeners();
  }

  Future<void> applyFiltersAndReload() => loadTasks();

  void clearFilters() {
    filterStatus = null;
    filterPriority = null;
    filterDate = null;
    notifyListeners();
  }
}
