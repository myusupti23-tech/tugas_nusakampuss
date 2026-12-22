import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/services/campus_service.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    ScheduleRepository? scheduleRepository,
    TaskRepository? taskRepository,
  })  : _scheduleRepository = scheduleRepository ?? ScheduleRepository(CampusService()),
        _taskRepository = taskRepository ?? TaskRepository(CampusService());

  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;

  bool _isLoading = false;
  String? _error;
  List<Course> _courses = const [];
  List<Task> _tasks = const [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get errorMessage => _error;
  List<Course> get courses => List.unmodifiable(_courses);
  List<Task> get tasks => List.unmodifiable(_tasks);

  String get todayLabel => 'Hari Ini';

  List<Course> get todayCourses => List.unmodifiable(_courses);

  List<Task> get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).toList();

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final coursesResult = await _scheduleRepository.getCourses();
      await _taskRepository.loadTasks();
      _courses = coursesResult;
      _tasks = _taskRepository.tasks;
    } catch (e) {
      _error = 'Gagal memuat data beranda: ';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadHomeData() => load();
}