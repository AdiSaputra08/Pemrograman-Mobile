// lib/model/activity_model.dart

import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class Activity {
  final String id;
  final String name;
  final String category;
  final double durationInHours;
  final bool isCompleted;
  final String notes;

  // --- 1. MODIFIKASI KONSTRUKTOR ---
  // Kita membuatnya bisa menerima 'id' (opsional)
  Activity({
    String? id, // <-- Tambahkan ini
    required this.name,
    required this.category,
    required this.durationInHours,
    required this.isCompleted,
    required this.notes,
  }) : id = id ?? uuid.v4(); // <-- Ubah ini: gunakan id jika ada, atau buat baru

  // --- 2. TAMBAHKAN METODE 'copyWith' ---
  // Ini adalah kunci untuk memperbarui data sambil menjaga id
  Activity copyWith({
    String? name,
    String? category,
    double? durationInHours,
    bool? isCompleted,
    String? notes,
  }) {
    return Activity(
      id: id, // <-- PENTING: Gunakan kembali id yang lama
      name: name ?? this.name,
      category: category ?? this.category,
      durationInHours: durationInHours ?? this.durationInHours,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
    );
  }
}