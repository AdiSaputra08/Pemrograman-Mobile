// lib/screens/dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';
import 'dart:math'; // Untuk animasi lingkaran

class DashboardScreen extends StatelessWidget {
  final List<Activity> activities;

  const DashboardScreen({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final totalActivities = activities.length;
    final completedActivities =
        activities.where((a) => a.isCompleted).length;
    final pendingActivities = totalActivities - completedActivities;
    final totalDuration =
    activities.fold(0.0, (sum, item) => sum + item.durationInHours);

    final Map<String, int> categoryCounts = {};
    for (var activity in activities) {
      categoryCounts.update(activity.category, (value) => value + 1,
          ifAbsent: () => 1);
    }

    // Data untuk Lingkaran Preview (contoh)
    final List<Map<String, dynamic>> metricCircles = [
      {'value': totalActivities, 'max': 10, 'label': 'Aktivitas', 'color': theme.colorScheme.primary},
      {'value': completedActivities, 'max': totalActivities > 0 ? totalActivities : 1, 'label': 'Selesai', 'color': Colors.blue.shade300},
      {'value': pendingActivities, 'max': totalActivities > 0 ? totalActivities : 1, 'label': 'Tertunda', 'color': Colors.purple.shade300},
    ];

    // Durasi olahraga untuk bagian "Exercise"
    final double exerciseDuration = activities
        .where((a) => a.category == 'Olahraga' && a.isCompleted)
        .fold(0.0, (sum, item) => sum + item.durationInHours);

    // Hanya tampilkan 2 aktivitas olahraga terbaru
    final List<Activity> recentExercise = activities
        .where((a) => a.category == 'Olahraga')
        .toList()
        .reversed // Terbaru duluan
        .take(2)
        .toList();


    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Aktivitas'), // Ubah judul
      ),
      body: SafeArea(
        child: activities.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.insights_outlined, size: 80, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 16),
              Text(
                'Belum ada data untuk ringkasan.',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text('Mulai tambahkan aktivitas Anda.'),
            ],
          ),
        )
            : SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ringkasan',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                'Data aktivitas terkini Anda',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),

              // --- BAGIAN PREVIEW (Lingkaran Metrik & Avatar) ---
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Overview', // Sesuai gambar target "Preview" -> "Activity"
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 16),
                            // Lingkaran Metrik
                            Wrap(
                              spacing: 20, // Spasi antar lingkaran
                              runSpacing: 20,
                              children: metricCircles.map((metric) {
                                return MetricCircle(
                                  value: metric['value'],
                                  maxValue: metric['max'].toDouble(),
                                  color: metric['color'],
                                  label: metric['label'],
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Bagian Avatar
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Pastikan Anda sudah menambahkan ini di pubspec.yaml
                            Image.asset(
                              'assets/avatar_placeholder.jpg', // Path yang benar dari yaml Anda
                              height: 120,
                              width: 120,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- BAGIAN EXERCISE ---
              if (recentExercise.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Olahraga', // Sesuai gambar target "Exercise"
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${exerciseDuration.toStringAsFixed(1)} jam • ${recentExercise.length} Aktivitas',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...recentExercise.map((activity) => ExerciseActivityCard(activity: activity, theme: theme)),
                    const SizedBox(height: 24),
                  ],
                ),

              // --- BAGIAN KATEGORI LAINNYA ---
              Text(
                'Aktivitas Lainnya',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                itemCount: categoryCounts.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final entry = categoryCounts.entries.elementAt(index);
                  // Jangan tampilkan 'Olahraga' lagi jika sudah ada di atas
                  if (entry.key == 'Olahraga') return Container();

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Row(
                        children: [
                          Icon(_getIconForCategory(entry.key),
                              color: theme.colorScheme.primary),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              entry.key,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          Text(
                            '${entry.value} aktivitas',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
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
}

// ===========================================
// WIDGET KUSTOM UNTUK DASHBOARD
// ===========================================

// Widget Lingkaran Metrik
class MetricCircle extends StatelessWidget {
  final int value;
  final double maxValue;
  final Color color;
  final String label;

  const MetricCircle({
    super.key,
    required this.value,
    required this.maxValue,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double progress = maxValue > 0 ? value / maxValue : 0.0;

    return Column(
      children: [
        SizedBox(
          width: 60,
          height: 60,
          child: CustomPaint(
            painter: CircleProgressPainter(
              progress: progress,
              color: color,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
            ),
            child: Center(
              child: Text(
                value.toString(),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

// Custom Painter untuk Lingkaran Progress
class CircleProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;

  CircleProgressPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;

    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawCircle(center, radius, bgPaint);

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    double sweepAngle = 2 * pi * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
        -pi / 2, // Mulai dari atas
        sweepAngle,
        false,
        progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// Widget untuk aktivitas olahraga di Dashboard
class ExerciseActivityCard extends StatelessWidget {
  final Activity activity;
  final ThemeData theme;

  const ExerciseActivityCard({super.key, required this.activity, required this.theme});

  IconData _getExerciseIcon(String category) {
    if (category == 'Olahraga') {
      // Anda bisa menambah logika ikon spesifik olahraga di sini
      // Contoh: if (activity.name.toLowerCase().contains('run')) return Icons.directions_run;
      return Icons.directions_walk_outlined; // Default icon
    }
    return Icons.fitness_center_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12), // Margin bawah saja
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withAlpha(25),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(_getExerciseIcon(activity.category), color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${activity.durationInHours.toStringAsFixed(1)} jam',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: theme.colorScheme.onSurfaceVariant.withAlpha(153)),
          ],
        ),
      ),
    );
  }
}