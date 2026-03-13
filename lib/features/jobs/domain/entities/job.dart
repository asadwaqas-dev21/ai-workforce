import 'package:equatable/equatable.dart';

class JobRole extends Equatable {
  final String title;
  final bool isAI;
  final String avatarUrl;

  const JobRole({required this.title, required this.isAI, this.avatarUrl = ''});

  @override
  List<Object?> get props => [title, isAI, avatarUrl];
}

class TaskBreakdown extends Equatable {
  final String taskName;
  final JobRole assignedRole;
  final String status; // 'Pending', 'In Progress', 'Completed', 'Under Review'
  final double progress; // 0.0 to 1.0

  const TaskBreakdown({
    required this.taskName,
    required this.assignedRole,
    required this.status,
    this.progress = 0.0,
  });

  @override
  List<Object?> get props => [taskName, assignedRole, status, progress];
}

class Job extends Equatable {
  final String id;
  final String title;
  final String companyName;
  final String description;
  final double fixedPrice;
  final String estimatedTime;
  final List<JobRole> requiredRoles;
  final List<TaskBreakdown> taskBreakdown;
  final String category;
  final List<String> tags;
  final String status; // 'Open', 'In Progress', 'Completed', 'Under Review'
  final double overallProgress;
  final DateTime createdAt;

  const Job({
    required this.id,
    required this.title,
    required this.companyName,
    required this.description,
    required this.fixedPrice,
    required this.estimatedTime,
    required this.requiredRoles,
    this.taskBreakdown = const [],
    this.category = 'App Development',
    this.tags = const [],
    this.status = 'Open',
    this.overallProgress = 0.0,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    companyName,
    description,
    fixedPrice,
    estimatedTime,
    requiredRoles,
    taskBreakdown,
    category,
    tags,
    status,
    overallProgress,
    createdAt,
  ];
}
