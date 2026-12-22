import 'package:flutter/foundation.dart';
import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';

class AnnouncementsViewModel extends ChangeNotifier {
  final AnnouncementRepository _repository;

  AnnouncementsViewModel(this._repository);

  bool _isLoading = false;
  String? _error;
  List<Announcement> _announcements = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Announcement> get announcements => List.unmodifiable(_announcements);

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _announcements = await _repository.getAnnouncements();
    } catch (e) {
      _error = 'Gagal memuat pengumuman: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}