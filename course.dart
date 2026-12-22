class Course {
  final String id;
  final String name;
  final String lecturer;
  final String room;
  final String day;
  final String timeRange;

  const Course({
    required this.id,
    required this.name,
    required this.lecturer,
    required this.room,
    required this.day,
    required this.timeRange,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      lecturer: json['lecturer'] as String? ?? '',
      room: json['room'] as String? ?? '',
      day: json['day'] as String? ?? 'Senin',
      timeRange: json['timeRange'] as String? ?? '',
    );
  }
}