class Task {
  final String id;
  final String title;
  final String courseName;
  final String deadline;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    required this.courseName,
    required this.deadline,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      courseName: json['courseName'] as String? ?? '',
      deadline: json['deadline'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? courseName,
    String? deadline,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      deadline: deadline ?? this.deadline,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}