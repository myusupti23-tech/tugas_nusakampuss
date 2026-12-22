import 'package:flutter/material.dart';
import 'announcements_view_model.dart';

class AnnouncementsScreen extends StatelessWidget {
  final AnnouncementsViewModel viewModel;

  const AnnouncementsScreen({super.key, required this.viewModel});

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
        if (viewModel.announcements.isEmpty) {
          return const Center(child: Text('Belum ada pengumuman.'));
        }

        return RefreshIndicator(
          onRefresh: viewModel.load,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: viewModel.announcements.length,
            itemBuilder: (context, index) {
              final item = viewModel.announcements[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(label: Text(item.category)),
                          Text(
                            item.date,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(item.content),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}