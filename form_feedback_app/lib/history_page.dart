// lib/history_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // <- Pastikan 'flutter pub get' sudah dijalankan
import 'feedback_data.dart';

class HistoryPage extends StatelessWidget {
  final List<FeedbackData> feedbackList;
  final Function(int) onDelete;
  final Function(int, FeedbackData) onEdit;

  const HistoryPage({
    super.key,
    required this.feedbackList,
    required this.onDelete,
    required this.onEdit,
  });

  Widget _buildHistoryStars(int rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Feedback'),
      ),
      body: feedbackList.isEmpty
      // Tampilan jika list kosong
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Riwayat masih kosong',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            Text(
              'Silakan isi formulir di tab sebelah.',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      )
      // Tampilan jika ada data
          : ListView.builder(
        itemCount: feedbackList.length,
        itemBuilder: (context, index) {
          final feedback = feedbackList[index];

          // Format tanggal menjadi "27 Okt 2025, 14:30"
          final String formattedDate =
          DateFormat('d MMM y, HH:mm', 'id_ID').format(feedback.timestamp);

          return Dismissible(
            // --- PERBAIKAN TYPO: 'toIso8601String' bukan 'toIso801String' ---
            key: Key(feedback.timestamp.toIso8601String()),
            direction: DismissDirection.endToStart,

            // --- INI KODE LENGKAPNYA ---
            background: Container(
              color: Colors.redAccent,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Hapus', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  SizedBox(width: 8),
                  Icon(Icons.delete_sweep, color: Colors.white),
                ],
              ),
            ),

            // --- INI KODE LENGKAPNYA (Perbaikan Error 'nullable return type') ---
            confirmDismiss: (direction) async {
              return await showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Konfirmasi Hapus'),
                    content: Text('Anda yakin ingin menghapus feedback dari ${feedback.name}?'),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false), // Batal
                        child: const Text('Batal'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(true), // Yakin
                        style: TextButton.styleFrom(foregroundColor: Colors.red),
                        child: const Text('Hapus'),
                      ),
                    ],
                  );
                },
              );
            },

            // --- INI KODE LENGKAPNYA ---
            onDismissed: (direction) {
              final deletedName = feedback.name;
              onDelete(index);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Feedback dari $deletedName dihapus'),
                  backgroundColor: Colors.red,
                ),
              );
            },

            child: Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple[100],
                  foregroundColor: Colors.deepPurple,
                  child: Text(
                    feedback.name[0].toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(
                  feedback.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "$formattedDate\n${feedback.comment}",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey[700]),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildHistoryStars(feedback.rating),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(Icons.edit_note, color: Colors.grey[600]),
                      onPressed: () {
                        onEdit(index, feedback);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}