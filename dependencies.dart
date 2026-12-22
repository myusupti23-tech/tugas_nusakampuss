import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';

List<SingleChildWidget> buildAppProviders() {
  return [
    Provider<CampusService>(
      create: (_) => CampusService(),
    ),
    ProxyProvider<CampusService, ScheduleRepository>(
      update: (_, service, previous) => previous ?? ScheduleRepository(service),
    ),
    ChangeNotifierProxyProvider<CampusService, TaskRepository>(
      create: (context) => TaskRepository(context.read<CampusService>()),
      update: (_, service, previous) => previous ?? TaskRepository(service),
    ),
    ProxyProvider<CampusService, AnnouncementRepository>(
      update: (_, service, previous) => previous ?? AnnouncementRepository(service),
    ),
  ];
}