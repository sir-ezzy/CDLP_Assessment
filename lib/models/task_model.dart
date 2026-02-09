class Task {
  final int id;
  final String title;
  final bool completed;
  final int userId;
  final DateTime? createdAt;

  Task({
    required this.id,
    required this.title,
    required this.completed,
    required this.userId,
    this.createdAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
      userId: json['userId'] as int? ?? 1,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
      'userId': userId,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    };
  }

  Task copyWith({
    int? id,
    String? title,
    bool? completed,
    int? userId,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get status => completed ? 'Completed' : 'Pending';

  String get statusColor => completed ? 'green' : 'orange';

  @override
  String toString() => 'Task(id: $id, title: $title, completed: $completed)';
}
