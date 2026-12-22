import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

class FakeCampusService extends CampusService {
  final bool shouldThrow;

  FakeCampusService({this.shouldThrow = false});

  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    if (shouldThrow) {
      throw Exception('Network error');
    }
    return const [
      Announcement(
        id: '1',
        title: 'Pengumuman Uji Coba',
        content: 'Isi pengumuman untuk pengujian.',
        date: '05 Des 2026',
        category: 'Akademik',
      ),
    ];
  }
}

void main() {
  group('AnnouncementsViewModel', () {
    test('load() populates announcements and updates loading state', () async {
      final repo = AnnouncementRepository(FakeCampusService());
      final viewModel = AnnouncementsViewModel(repo);

      expect(viewModel.isLoading, isFalse);
      expect(viewModel.announcements, isEmpty);

      final future = viewModel.load();
      expect(viewModel.isLoading, isTrue);

      await future;
      expect(viewModel.isLoading, isFalse);
      expect(viewModel.error, isNull);
      expect(viewModel.announcements.length, 1);
      expect(viewModel.announcements.first.title, 'Pengumuman Uji Coba');
    });

    test('load() sets error message when repository throws', () async {
      final repo = AnnouncementRepository(FakeCampusService(shouldThrow: true));
      final viewModel = AnnouncementsViewModel(repo);

      await viewModel.load();

      expect(viewModel.isLoading, isFalse);
      expect(viewModel.error, isNotNull);
      expect(viewModel.announcements, isEmpty);
    });
  });
}