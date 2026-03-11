import '../models/project.dart';
import '../models/task.dart';

List<Project> getSampleProjects() {
  return [
    Project(
      id: 'p1',
      name: 'Mobile App Redesign',
      description: 'Redesign the UI/UX of the company app',
      tasks: [
        Task(
          id: 't1',
          title: 'Research user needs',
          description: 'Conduct surveys and interviews',
          status: TaskStatus.done,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't2',
          title: 'Create wireframes',
          description: 'Design low-fidelity wireframes',
          status: TaskStatus.done,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't3',
          title: 'Develop new screens',
          description: 'Implement the Flutter screens',
          status: TaskStatus.inProgress,
          priority: TaskPriority.medium,
        ),
        Task(
          id: 't4',
          title: 'Testing & QA',
          description: 'Test on Android and iOS',
          status: TaskStatus.todo,
          priority: TaskPriority.medium,
        ),
      ],
    ),
    Project(
      id: 'p2',
      name: 'Backend API',
      description: 'Build REST API for the platform',
      tasks: [
        Task(
          id: 't5',
          title: 'Design database schema',
          status: TaskStatus.done,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't6',
          title: 'Auth endpoints',
          status: TaskStatus.inProgress,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't7',
          title: 'User endpoints',
          status: TaskStatus.todo,
          priority: TaskPriority.medium,
        ),
        Task(
          id: 't8',
          title: 'Write API docs',
          status: TaskStatus.todo,
          priority: TaskPriority.low,
        ),
      ],
    ),
    Project(
      id: 'p3',
      name: 'Graduation Project',
      description: 'Final year university project',
      tasks: [
        Task(
          id: 't9',
          title: 'Literature review',
          status: TaskStatus.done,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't10',
          title: 'System design',
          status: TaskStatus.done,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't11',
          title: 'Implementation',
          status: TaskStatus.inProgress,
          priority: TaskPriority.high,
        ),
        Task(
          id: 't12',
          title: 'Final presentation',
          status: TaskStatus.todo,
          priority: TaskPriority.medium,
        ),
      ],
    ),
  ];
}
