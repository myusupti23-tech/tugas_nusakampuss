import 'package:flutter/material.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomeScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (viewModel.error != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(viewModel.error!),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: viewModel.load,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: viewModel.load,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Kuliah Hari Ini (${viewModel.todayLabel})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (viewModel.todayCourses.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Tidak ada jadwal kuliah hari ini.'),
                  ),
                )
              else
                ...viewModel.todayCourses.map(
                  (course) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.school),
                      title: Text(course.name),
                      subtitle: Text(
                        '${course.timeRange} • ${course.room} • ${course.lecturer}',
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                'Tugas Belum Selesai (${viewModel.pendingTasks.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (viewModel.pendingTasks.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Semua tugas sudah selesai!'),
                  ),
                )
              else
                ...viewModel.pendingTasks.map(
                  (task) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.pending_actions),
                      title: Text(task.title),
                      subtitle: Text('${task.courseName} • Tenggat: ${task.deadline}'),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}