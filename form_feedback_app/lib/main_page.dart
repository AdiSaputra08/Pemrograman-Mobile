// lib/main_page.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'feedback_data.dart';
import 'form_page.dart';
import 'history_page.dart';
import 'analytics_page.dart'; // <- Impor halaman baru

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0; // Tab yang aktif
  final List<FeedbackData> _feedbackHistory = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFeedbackList();
  }

  // --- FUNGSI PERSISTENSI DATA ---

  Future<void> _loadFeedbackList() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> feedbackJsonList = prefs.getStringList('feedbackHistory') ?? [];

    setState(() {
      _feedbackHistory.clear();
      _feedbackHistory.addAll(feedbackJsonList.map(
            (jsonString) => FeedbackData.fromJson(jsonDecode(jsonString)),
      ));
      _isLoading = false;
    });
  }

  Future<void> _saveFeedbackList() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> feedbackJsonList = _feedbackHistory
        .map((feedback) => jsonEncode(feedback.toJson()))
        .toList();

    // Urutkan data berdasarkan waktu sebelum menyimpan (opsional tapi bagus)
    _feedbackHistory.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    await prefs.setStringList('feedbackHistory', feedbackJsonList);
  }

  // --- FUNGSI MANAJEMEN STATE ---

  void _addFeedback(FeedbackData feedback) {
    setState(() {
      _feedbackHistory.add(feedback);
    });
    _saveFeedbackList();
  }

  void _deleteFeedback(int index) {
    setState(() {
      _feedbackHistory.removeAt(index);
    });
    _saveFeedbackList();
  }

  // --- FUNGSI BARU UNTUK EDIT/UPDATE ---
  void _updateFeedback(int index, FeedbackData updatedFeedback) {
    setState(() {
      _feedbackHistory[index] = updatedFeedback;
    });
    _saveFeedbackList();
  }

  // --- FUNGSI BARU: Navigasi ke Halaman Form dalam mode Edit ---
  void _navigateToEditForm(int index, FeedbackData feedbackToEdit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeedbackFormPage(
          // 1. Kirim data yang ada untuk mengisi form
          feedbackToEdit: feedbackToEdit,

          // 2. Saat disubmit, panggil fungsi _updateFeedback
          onFeedbackSubmitted: (updatedFeedback) {
            _updateFeedback(index, updatedFeedback);
          },
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // Halaman 0: Form (mode Tambah)
      FeedbackFormPage(
        onFeedbackSubmitted: _addFeedback,
        // feedbackToEdit tidak diisi, artinya ini mode "Tambah Baru"
      ),
      // Halaman 1: Riwayat
      HistoryPage(
        feedbackList: _feedbackHistory,
        onDelete: _deleteFeedback,
        onEdit: _navigateToEditForm, // <- Kirim fungsi edit
      ),
      // --- HALAMAN BARU UNTUK ANALYTICS ---
      AnalyticsPage(
        feedbackList: _feedbackHistory,
      ),
    ];

    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : pages[_selectedIndex],
      // --- MODIFIKASI BOTTOMNAVBAR ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note),
            label: 'Formulir',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          // --- TAB BARU ---
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Analytics',
          ),
        ],
      ),
    );
  }
}