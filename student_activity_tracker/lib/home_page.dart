// lib/home_page.dart

import 'package:flutter/material.dart';
import 'package:student_activity_tracker/activity_detail_page.dart';
import 'package:student_activity_tracker/add_activity_page.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Daftar untuk menyimpan semua aktivitas
  final List<Activity> _activities = [];

  // Fungsi untuk navigasi ke halaman tambah aktivitas
  void _navigateToAddActivity() async {
    // Menunggu hasil dari AddActivityPage
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddActivityPage()),
    );

    // Jika ada hasil (aktivitas baru), tambahkan ke daftar dan perbarui UI
    if (result != null && result is Activity) {
      setState(() {
        _activities.add(result);
      });

      // Menampilkan SnackBar konfirmasi
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Aktivitas baru berhasil disimpan!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Fungsi untuk navigasi ke halaman detail
  void _navigateToDetailActivity(Activity activity) async {
    // Menunggu hasil dari ActivityDetailPage (mungkin 'delete')
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActivityDetailPage(activity: activity),
      ),
    );

    // Jika hasilnya 'delete', hapus aktivitas dari daftar
    if (result == 'delete') {
      setState(() {
        _activities.removeWhere((item) => item.id == activity.id);
      });

      // Menampilkan SnackBar konfirmasi hapus
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Aktivitas berhasil dihapus.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  // Helper untuk mendapatkan ikon berdasarkan kategori
  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Belajar':
        return Icons.school_outlined;
      case 'Ibadah':
        return Icons.mosque_outlined; // Ganti jika perlu ikon lain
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Activity Tracker'),
        centerTitle: true,
      ),
      body: _activities.isEmpty
      // Tampilan jika daftar kosong
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Belum Ada Aktivitas',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            Text(
              'Tekan tombol ➕ untuk menambah data baru.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
      // Tampilan jika ada data (ListView.builder)
          : ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _activities.length,
        itemBuilder: (context, index) {
          final activity = _activities[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 8.0, horizontal: 16.0),
              // Ikon berdasarkan kategori
              leading: CircleAvatar(
                child: Icon(_getIconForCategory(activity.category)),
              ),
              // Nama Aktivitas
              title: Text(
                activity.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              // Subtitle (Durasi dan Kategori)
              subtitle: Text(
                  '${activity.durationInHours.toStringAsFixed(1)} jam • ${activity.category}'),
              // Trailing (Status Selesai/Belum)
              trailing: activity.isCompleted
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.radio_button_unchecked_outlined,
                  color: Colors.grey),
              onTap: () {
                // Navigasi ke detail saat item ditekan
                _navigateToDetailActivity(activity);
              },
            ),
          );
        },
      ),
      // Tombol Tambah Aktivitas Baru
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddActivity,
        tooltip: 'Tambah Aktivitas Baru',
        child: const Icon(Icons.add),
      ),
    );
  }
}