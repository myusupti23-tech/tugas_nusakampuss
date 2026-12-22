import 'package:flutter/foundation.dart';
import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';

class ScheduleViewModel extends ChangeNotifier {
  final ScheduleRepository _repository;

  ScheduleViewModel(this._repository);

  static const List<String> days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];

  bool _isLoading = false;
  String? _error;
  String _selectedDay = 'Senin';
  List<Course> _courses = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedDay => _selectedDay;
  List<Course> get courses => _courses;

  Future<void> load() async {
    await selectDay(_selectedDay);
  }

  Future<void> selectDay(String day) async {
    _selectedDay = day;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _courses = await _repository.getCoursesByDay(day);
    } catch (e) {
      _error = 'Gagal memuat jadwal hari $day: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}