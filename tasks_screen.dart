import 'package:flutter/material.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatelessWidget {
  final TasksViewModel viewModel;

  const TasksScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (viewModel.error != null) {
          return Center(child: Text(viewModel.error!));
        }

        final pending = viewModel.pendingTasks;
        final completed = viewModel.completedTasks;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Belum Selesai (${pending.length})',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (pending.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text('Tidak ada tugas aktif.'),
              )
            else
              ...pending.map(
                (task) => Card(
                  child: CheckboxListTile(
                    value: task.isCompleted,
                    onChanged: (_) => viewModel.toggleTask(task.id),
                    title: Text(task.title),
                    subtitle: Text('${task.courseName} • ${task.deadline}'),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'Selesai (${completed.length})',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (completed.isEmpty)
              const Text('Belum ada tugas yang selesai.')
            else
              ...completed.map(
                (task) => Card(
                  child: CheckboxListTile(
                    value: task.isCompleted,
                    onChanged: (_) => viewModel.toggleTask(task.id),
                    title: Text(
                      task.title,
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    subtitle: Text('${task.courseName} • ${task.deadline}'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}