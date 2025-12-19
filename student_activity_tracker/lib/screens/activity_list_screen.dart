// lib/screens/activity_list_screen.dart

import 'package:flutter/material.dart';
import 'package:student_activity_tracker/activity_detail_page.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

class ActivityListScreen extends StatelessWidget {
  final List<Activity> activities;
  final Function(String) onDeleteActivity;
  final Function(Activity) onUpdateActivity;

  const ActivityListScreen({
    super.key,
    required this.activities,
    required this.onDeleteActivity,
    required this.onUpdateActivity,
  });

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Belajar':
        return Icons.school_outlined;
      case 'Ibadah':
        return Icons.mosque_outlined;
      case 'Olahraga':
        return Icons.fitness_center_outlined;
      case 'Hiburan':
        return Icons.sports_esports_outlined;
      default:
        return Icons.work_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Aktivitas'),
      ),
      body: SafeArea(
        child: activities.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.inbox_outlined,
                  size: 80, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 16),
              Text(
                'Belum Ada Aktivitas',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                'Tekan tombol ➕ untuk menambah data baru.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          itemCount: activities.length,
          itemBuilder: (context, index) {
            final activity = activities[index];

            // --- PERBAIKAN 1: 'withOpacity' -> 'withAlpha' (0.8 * 255 = 204) ---
            final Color statusColor = activity.isCompleted
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant.withAlpha(204);

            final IconData statusIcon = activity.isCompleted
                ? Icons.check_circle_rounded
                : Icons.watch_later_outlined;

            return Card(
              child: InkWell(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ActivityDetailPage(activity: activity),
                    ),
                  );
                  if (result == 'delete') {
                    onDeleteActivity(activity.id);
                  }
                  if (result != null && result is Activity) {
                    onUpdateActivity(result);
                  }
                },
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          // --- PERBAIKAN 2: 'surfaceVariant' -> 'surfaceContainerHighest' ---
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _getIconForCategory(activity.category),
                          color: theme.colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              activity.name,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${activity.durationInHours.toStringAsFixed(1)} jam • ${activity.category}',
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        children: [
                          Icon(statusIcon, color: statusColor, size: 28),
                          const SizedBox(height: 4),
                          Text(
                            activity.isCompleted ? 'Selesai' : 'Pending',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}