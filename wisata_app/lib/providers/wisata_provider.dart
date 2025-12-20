import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wisata_model.dart';
import '../helpers/database_helper.dart';
import '../models/dummy_data.dart'; // ✅ PENTING: Import file dummy tadi

class WisataProvider with ChangeNotifier {
  List<Wisata> _wisataList = [];
  bool _isLoading = true;
  bool _isDarkMode = false;
  Set<int> _favoriteIds = {}; 

  List<Wisata> get wisataList => _wisataList;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;

  // --- Theme Management ---
  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    List<String>? favListString = prefs.getStringList('favoriteIds');
    if (favListString != null) {
      _favoriteIds = favListString.map((e) => int.parse(e)).toSet();
    }
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  // --- Favorite Management ---
  bool isFavorite(int? id) {
    if (id == null) return false;
    return _favoriteIds.contains(id);
  }

  void toggleFavorite(int? id) async {
    if (id == null) return;
    final prefs = await SharedPreferences.getInstance();
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    await prefs.setStringList('favoriteIds', _favoriteIds.map((e) => e.toString()).toList());
    notifyListeners();
  }

  // --- CRUD Menggunakan SQLite ---

  // ✅ FUNGSI PENTING: READ + AUTO SEEDING
  Future<void> fetchWisata() async {
    _isLoading = true;
    notifyListeners();
    try {
      // 1. Cek isi Database saat ini
      var data = await DatabaseHelper.instance.readAll();
      
      // 2. JIKA KOSONG -> ISI DENGAN DATA DUMMY (JSON)
      if (data.isEmpty) {
        print("Database kosong. Memulai suntik data otomatis...");
        
        for (var wisata in dummyWisataList) {
          await DatabaseHelper.instance.create(wisata);
        }
        
        // 3. Baca ulang setelah diisi
        data = await DatabaseHelper.instance.readAll();
      }

      _wisataList = data;
    } catch (e) {
      print('Error fetching data from SQLite: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Wisata> getByCategory(String kategori) {
    if (kategori == 'Semua') {
      return _wisataList;
    }
    return _wisataList.where((wisata) => wisata.kategori == kategori).toList();
  }

  Future<void> addWisata(Wisata wisata) async {
    try {
      await DatabaseHelper.instance.create(wisata);
      await fetchWisata(); 
    } catch (e) {
      print('Error adding data to SQLite: $e');
    }
  }

  Future<void> updateWisata(Wisata wisata) async {
    try {
      await DatabaseHelper.instance.update(wisata);
      await fetchWisata(); 
    } catch (e) {
      print('Error updating data in SQLite: $e');
    }
  }

  Future<void> removeWisata(int id) async {
    try {
      await DatabaseHelper.instance.delete(id);
      if (_favoriteIds.contains(id)) {
        toggleFavorite(id);
      }
      _wisataList.removeWhere((item) => item.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting data from SQLite: $e');
    }
  }
}