import 'package:flutter/foundation.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';

class TasksViewModel extends ChangeNotifier {
  final TaskRepository _repository;

  TasksViewModel(this._repository);

  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Task> get pendingTasks => _repository.pendingTasks;
  List<Task> get completedTasks => _repository.completedTasks;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadTasks();
    } catch (e) {
      _error = 'Gagal memuat tugas: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleTask(String taskId) {
    _repository.toggleTaskCompletion(taskId);
  }
}