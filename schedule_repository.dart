import '../../domain/models/course.dart';
import '../services/campus_service.dart';

class ScheduleRepository {
  final CampusService _service;
  List<Course> _cache = [];

  ScheduleRepository(this._service);

  Future<List<Course>> getCourses({bool forceRefresh = false}) async {
    if (_cache.isEmpty || forceRefresh) {
      _cache = await _service.fetchCourses();
    }
    return List.unmodifiable(_cache);
  }

  Future<List<Course>> getCoursesByDay(String day) async {
    final courses = await getCourses();
    return courses.where((c) => c.day.toLowerCase() == day.toLowerCase()).toList();
  }
}