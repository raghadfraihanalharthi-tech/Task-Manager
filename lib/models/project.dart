import 'task.dart';

class Project {
  final String id;
  String name;
  String description;
  List<Task> tasks;
  DateTime createdAt;

  Project({
    required this.id,
    required this.name,
    this.description = '',
    List<Task>? tasks,
    DateTime? createdAt,
  })  : tasks = tasks ?? [],
        createdAt = createdAt ?? DateTime.now();

  int get totalTasks => tasks.length;
  int get doneTasks => tasks.where((t) => t.status == TaskStatus.done).length;
  int get inProgressTasks =>
      tasks.where((t) => t.status == TaskStatus.inProgress).length;
  int get todoTasks => tasks.where((t) => t.status == TaskStatus.todo).length;

  double get progress =>
      totalTasks == 0 ? 0 : doneTasks / totalTasks;
}
