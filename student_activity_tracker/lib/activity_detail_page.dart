// lib/activity_detail_page.dart

import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;

  const ActivityDetailPage({super.key, required this.activity});

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Konfirmasi Hapus', style: Theme.of(context).textTheme.titleLarge),
        content: Text('Apakah Anda yakin ingin menghapus aktivitas ini?', style: Theme.of(context).textTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context, 'delete');
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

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
    final textTheme = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(activity.name),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.error),
            onPressed: () => _confirmDelete(context),
            tooltip: 'Hapus Aktivitas',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_getIconForCategory(activity.category),
                            size: 36, color: theme.colorScheme.primary),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            activity.name,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // --- PERBAIKAN 1: 'withOpacity' -> 'withAlpha' (0.3 * 255 = 77) ---
                    Divider(color: theme.colorScheme.onSurfaceVariant.withAlpha(77)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(
                          activity.isCompleted
                              ? Icons.check_circle_outline_rounded
                              : Icons.watch_later_outlined,
                          color: activity.isCompleted ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          activity.isCompleted ? 'Status: Selesai' : 'Status: Belum Selesai',
                          style: textTheme.titleLarge?.copyWith(
                            color: activity.isCompleted ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detail Aktivitas',
                      style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      context,
                      icon: Icons.category_outlined,
                      title: 'Kategori',
                      value: activity.category,
                    ),
                    // --- PERBAIKAN 2: 'withOpacity' -> 'withAlpha' (0.3 * 255 = 77) ---
                    Divider(height: 24, color: theme.colorScheme.onSurfaceVariant.withAlpha(77)),
                    _buildDetailRow(
                      context,
                      icon: Icons.timer_outlined,
                      title: 'Durasi',
                      value: '${activity.durationInHours.toStringAsFixed(1)} jam',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Catatan Tambahan',
                      style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      activity.notes.isEmpty
                          ? 'Tidak ada catatan khusus untuk aktivitas ini.'
                          : activity.notes,
                      style: textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            if (!activity.isCompleted)
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    final updatedActivity = activity.copyWith(isCompleted: true);
                    Navigator.pop(context, updatedActivity);
                  },
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: const Text('Tandai Selesai'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                ),
              ),

            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              label: const Text('Kembali ke Daftar Aktivitas'),
              style: ElevatedButton.styleFrom(
                // --- PERBAIKAN 3: 'surfaceVariant' -> 'surfaceContainerHighest' ---
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String value,
      }) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.colorScheme.primary, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}