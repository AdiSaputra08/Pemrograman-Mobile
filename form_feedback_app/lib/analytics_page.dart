// lib/analytics_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Pastikan 'flutter pub get' sudah dijalankan
import 'feedback_data.dart';

class AnalyticsPage extends StatelessWidget {
  final List<FeedbackData> feedbackList;

  const AnalyticsPage({super.key, required this.feedbackList});

  // --- Fungsi Helper untuk Statistik ---

  // 1. Menghitung rata-rata rating
  double get _averageRating {
    if (feedbackList.isEmpty) return 0;
    // Jumlahkan semua rating, lalu bagi dengan jumlah feedback
    double sum = feedbackList.map((fb) => fb.rating).reduce((a, b) => a + b).toDouble();
    return sum / feedbackList.length;
  }

  // 2. Menghitung distribusi rating (jumlah 1 bintang, 2 bintang, dst.)
  Map<int, int> get _ratingDistribution {
    var distribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (var fb in feedbackList) {
      distribution[fb.rating] = (distribution[fb.rating] ?? 0) + 1;
    }
    return distribution;
  }

  @override
  Widget build(BuildContext context) {
    // Jika data kosong, tampilkan pesan
    if (feedbackList.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Adi Store Analytics'), // <- Branding Anda
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.data_usage_outlined, size: 80, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'Data Analytics Kosong',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
              Text(
                'Data akan muncul setelah Anda memberi feedback.',
                style: TextStyle(fontSize: 14, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      );
    }

    // Jika ada data, tampilkan dashboard
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adi Store Analytics'), // <- Branding Anda
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- KARTU STATISTIK UTAMA ---
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Feedback',
                    feedbackList.length.toString(),
                    Icons.rate_review,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Rata-rata Rating',
                    _averageRating.toStringAsFixed(1), // 1 angka desimal
                    Icons.star_half,
                    Colors.amber,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // --- KARTU GRAFIK ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Distribusi Rating',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Ini adalah widget chart-nya
                    SizedBox(
                      height: 250,
                      child: BarChart(
                        _buildBarChartData(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Helper ---

  // Tampilan Kartu Statistik (Total & Rata-rata)
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Konfigurasi data untuk Bar Chart
  BarChartData _buildBarChartData() {
    final distribution = _ratingDistribution;

    // Temukan nilai Y (jumlah) tertinggi untuk mengatur batas atas chart
    final maxY = (distribution.values.reduce((a, b) => a > b ? a : b) + 2).toDouble();

    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: maxY, // Batas Y
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (double value, TitleMeta meta) {
              String text;
              switch (value.toInt()) {
                case 0: text = '1★'; break;
                case 1: text = '2★'; break;
                case 2: text = '3★'; break;
                case 3: text = '4★'; break;
                case 4: text = '5★'; break;
                default: text = ''; break;
              }
              return SideTitleWidget(axisSide: meta.axisSide, child: Text(text));
            },
            reservedSize: 30,
          ),
        ),
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),
      barGroups: List.generate(5, (index) {
        return BarChartGroupData(
          x: index,
          barRods: [
            BarChartRodData(
              toY: distribution[index + 1]!.toDouble(),
              color: Colors.deepPurple[300],
              width: 20,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        );
      }),
    );
  }
}