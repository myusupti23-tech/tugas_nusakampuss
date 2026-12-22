import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/announcement_repository.dart';
import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../announcements/announcements_screen.dart';
import '../announcements/announcements_view_model.dart';
import '../home/home_screen.dart';
import '../home/home_view_model.dart';
import '../schedule/schedule_screen.dart';
import '../schedule/schedule_view_model.dart';
import '../tasks/tasks_screen.dart';
import '../tasks/tasks_view_model.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  late final TaskRepository _taskRepository;
  late final HomeViewModel _homeViewModel;
  late final ScheduleViewModel _scheduleViewModel;
  late final TasksViewModel _tasksViewModel;
  late final AnnouncementsViewModel _announcementsViewModel;

  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final scheduleRepo = context.read<ScheduleRepository>();
      _taskRepository = context.read<TaskRepository>();
      final announcementRepo = context.read<AnnouncementRepository>();

      _homeViewModel = HomeViewModel(
        scheduleRepository: scheduleRepo,
        taskRepository: _taskRepository,
      )..load();

      _scheduleViewModel = ScheduleViewModel(scheduleRepo)..load();
      _tasksViewModel = TasksViewModel(_taskRepository)..load();
      _announcementsViewModel = AnnouncementsViewModel(announcementRepo)..load();

      _initialized = true;
    }
  }

  @override
  void dispose() {
    _homeViewModel.dispose();
    _scheduleViewModel.dispose();
    _tasksViewModel.dispose();
    _announcementsViewModel.dispose();
    super.dispose();
  }

  static const List<String> _titles = [
    'Beranda',
    'Jadwal',
    'Tugas',
    'Pengumuman',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(viewModel: _homeViewModel),
      ScheduleScreen(viewModel: _scheduleViewModel),
      TasksScreen(viewModel: _tasksViewModel),
      AnnouncementsScreen(viewModel: _announcementsViewModel),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('NusaKampus • ${_titles[_selectedIndex]}'),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: _taskRepository,
        builder: (context, _) {
          final pendingCount = _taskRepository.pendingCount;
          return NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.calendar_today_outlined),
                selectedIcon: Icon(Icons.calendar_today),
                label: 'Jadwal',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: pendingCount > 0,
                  label: Text('$pendingCount'),
                  child: const Icon(Icons.check_box_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: pendingCount > 0,
                  label: Text('$pendingCount'),
                  child: const Icon(Icons.check_box),
                ),
                label: 'Tugas',
              ),
              const NavigationDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign),
                label: 'Pengumuman',
              ),
            ],
          );
        },
      ),
    );
  }
}