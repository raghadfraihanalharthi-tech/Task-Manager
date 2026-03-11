import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../data/sample_data.dart';

class AppState extends ChangeNotifier {
  List<Project> _projects = getSampleProjects();

  List<Project> get projects => _projects;

  // ─── Project Operations ───────────────────────────────────────────────────

  void addProject(String name, String description) {
    _projects.add(Project(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      description: description,
    ));
    notifyListeners();
  }

  void deleteProject(String projectId) {
    _projects.removeWhere((p) => p.id == projectId);
    notifyListeners();
  }

  // ─── Task Operations ──────────────────────────────────────────────────────

  void addTask(String projectId, String title, String description,
      TaskPriority priority) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    project.tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      priority: priority,
    ));
    notifyListeners();
  }

  void updateTaskStatus(String projectId, String taskId, TaskStatus newStatus) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    final task = project.tasks.firstWhere((t) => t.id == taskId);
    task.status = newStatus;
    notifyListeners();
  }

  void deleteTask(String projectId, String taskId) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    project.tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }

  // ─── Dashboard Stats ──────────────────────────────────────────────────────

  int get totalProjects => _projects.length;

  int get totalTasks =>
      _projects.fold(0, (sum, p) => sum + p.totalTasks);

  int get doneTasks =>
      _projects.fold(0, (sum, p) => sum + p.doneTasks);

  int get inProgressTasks =>
      _projects.fold(0, (sum, p) => sum + p.inProgressTasks);
}
