// lib/feedback_data.dart
import 'dart:convert'; // Impor untuk json

class FeedbackData {
  final String name;
  final String comment;
  final int rating;
  final DateTime timestamp;

  FeedbackData({
    required this.name,
    required this.comment,
    required this.rating,
    required this.timestamp,
  });

  // --- TAMBAHAN: Konversi dari Objek ke Map (untuk JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'comment': comment,
      'rating': rating,
      'timestamp': timestamp.toIso8601String(), // Simpan waktu sbg string
    };
  }

  // --- TAMBAHAN: Konversi dari Map (dari JSON) ke Objek ---
  factory FeedbackData.fromJson(Map<String, dynamic> json) {
    return FeedbackData(
      name: json['name'],
      comment: json['comment'],
      rating: json['rating'],
      timestamp: DateTime.parse(json['timestamp']), // Ubah string kembali ke DateTime
    );
  }
}