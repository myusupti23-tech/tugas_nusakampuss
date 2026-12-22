import 'package:flutter/material.dart';
import 'schedule_view_model.dart';

class ScheduleScreen extends StatelessWidget {
  final ScheduleViewModel viewModel;

  const ScheduleScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SegmentedButton<String>(
                  segments: ScheduleViewModel.days
                      .map(
                        (day) => ButtonSegment<String>(
                          value: day,
                          label: Text(day),
                        ),
                      )
                      .toList(),
                  selected: {viewModel.selectedDay},
                  onSelectionChanged: (selection) {
                    if (selection.isNotEmpty) {
                      viewModel.selectDay(selection.first);
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _buildBody(context),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context) {
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewModel.error != null) {
      return Center(child: Text(viewModel.error!));
    }
    if (viewModel.courses.isEmpty) {
      return Center(
        child: Text('Tidak ada kuliah pada hari ${viewModel.selectedDay}.'),
      );
    }
    return ListView.builder(
      itemCount: viewModel.courses.length,
      itemBuilder: (context, index) {
        final course = viewModel.courses[index];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.schedule),
            title: Text(course.name),
            subtitle: Text(
              '${course.timeRange} • ${course.room}\nDosen: ${course.lecturer}',
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}