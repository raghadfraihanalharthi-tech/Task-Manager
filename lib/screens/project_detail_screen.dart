import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../state/app_state.dart';

class ProjectDetailScreen extends StatefulWidget {
  final Project project;
  final AppState state;

  const ProjectDetailScreen(
      {super.key, required this.project, required this.state});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Task> _getTasksByStatus(TaskStatus status) {
    return widget.project.tasks
        .where((t) => t.status == status)
        .toList();
  }

  void _showAddTask(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    TaskPriority selectedPriority = TaskPriority.medium;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('New Task',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: titleCtrl,
                decoration: _inputDecoration('Task Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                decoration: _inputDecoration('Description (optional)'),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              const Text('Priority',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: TaskPriority.values.map((p) {
                  final isSelected = selectedPriority == p;
                  final color = _priorityColor(p);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () =>
                            setModalState(() => selectedPriority = p),
                        child: Container(
                          padding:
                              const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? color
                                : color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              p.name[0].toUpperCase() +
                                  p.name.substring(1),
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : color,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleCtrl.text.trim().isNotEmpty) {
                      widget.state.addTask(
                        widget.project.id,
                        titleCtrl.text.trim(),
                        descCtrl.text.trim(),
                        selectedPriority,
                      );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Add Task',
                      style:
                          TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF5F6FA),
          appBar: AppBar(
            backgroundColor: const Color(0xFF6C63FF),
            elevation: 0,
            title: Text(widget.project.name,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            iconTheme: const IconThemeData(color: Colors.white),
            bottom: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              tabs: [
                Tab(
                    text:
                        'Todo (${_getTasksByStatus(TaskStatus.todo).length})'),
                Tab(
                    text:
                        'Doing (${_getTasksByStatus(TaskStatus.inProgress).length})'),
                Tab(
                    text:
                        'Done (${_getTasksByStatus(TaskStatus.done).length})'),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddTask(context),
            backgroundColor: const Color(0xFF6C63FF),
            child: const Icon(Icons.add, color: Colors.white),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _TaskList(
                tasks: _getTasksByStatus(TaskStatus.todo),
                projectId: widget.project.id,
                state: widget.state,
              ),
              _TaskList(
                tasks: _getTasksByStatus(TaskStatus.inProgress),
                projectId: widget.project.id,
                state: widget.state,
              ),
              _TaskList(
                tasks: _getTasksByStatus(TaskStatus.done),
                projectId: widget.project.id,
                state: widget.state,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TaskList extends StatelessWidget {
  final List<Task> tasks;
  final String projectId;
  final AppState state;

  const _TaskList(
      {required this.tasks,
      required this.projectId,
      required this.state});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_rounded, size: 60, color: Colors.grey[300]),
            const SizedBox(height: 12),
            Text('No tasks here',
                style: TextStyle(color: Colors.grey[400], fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final task = tasks[i];
        return _TaskCard(
            task: task, projectId: projectId, state: state);
      },
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Task task;
  final String projectId;
  final AppState state;

  const _TaskCard(
      {required this.task,
      required this.projectId,
      required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(task.title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        decoration: task.status == TaskStatus.done
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.status == TaskStatus.done
                            ? Colors.grey
                            : const Color(0xFF1A1A2E))),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _priorityColor(task.priority).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(task.priorityLabel,
                    style: TextStyle(
                        fontSize: 10,
                        color: _priorityColor(task.priority),
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          if (task.description.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(task.description,
                style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              // Move to next status
              if (task.status != TaskStatus.done)
                _ActionButton(
                  label: task.status == TaskStatus.todo
                      ? 'Start'
                      : 'Complete',
                  color: task.status == TaskStatus.todo
                      ? const Color(0xFFFF9800)
                      : const Color(0xFF4CAF50),
                  icon: task.status == TaskStatus.todo
                      ? Icons.play_arrow_rounded
                      : Icons.check_rounded,
                  onTap: () {
                    final next = task.status == TaskStatus.todo
                        ? TaskStatus.inProgress
                        : TaskStatus.done;
                    state.updateTaskStatus(projectId, task.id, next);
                  },
                ),
              if (task.status != TaskStatus.todo) ...[
                const SizedBox(width: 8),
                _ActionButton(
                  label: 'Move Back',
                  color: Colors.grey,
                  icon: Icons.arrow_back_rounded,
                  onTap: () {
                    final prev = task.status == TaskStatus.done
                        ? TaskStatus.inProgress
                        : TaskStatus.todo;
                    state.updateTaskStatus(projectId, task.id, prev);
                  },
                ),
              ],
              const Spacer(),
              IconButton(
                icon:
                    Icon(Icons.delete_outline, color: Colors.grey[300]),
                onPressed: () =>
                    state.deleteTask(projectId, task.id),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton(
      {required this.label,
      required this.color,
      required this.icon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 4),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

Color _priorityColor(TaskPriority p) {
  switch (p) {
    case TaskPriority.low:
      return const Color(0xFF4CAF50);
    case TaskPriority.medium:
      return const Color(0xFFFF9800);
    case TaskPriority.high:
      return const Color(0xFFE53935);
  }
}

InputDecoration _inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFFF5F6FA),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none),
  );
}
