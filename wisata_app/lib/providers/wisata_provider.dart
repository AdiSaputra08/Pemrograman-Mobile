import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wisata_model.dart';

class WisataProvider with ChangeNotifier {
  List<Wisata> _wisataList = [];
  bool _isLoading = true;
  bool _isDarkMode = false;
  Set<String> _favoriteIds = {};
  
  // Ganti dengan URL MockAPI Anda
  final String _apiUrl = "https://693ea57d12c964ee6b6df567.mockapi.io/wisata"; 

  List<Wisata> get wisataList => _wisataList;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;

  // --- Theme Management ---

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _favoriteIds = prefs.getStringList('favoriteIds')?.toSet() ?? {};
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  // --- Favorite Management ---

  bool isFavorite(String id) {
    return _favoriteIds.contains(id);
  }

  void toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    await prefs.setStringList('favoriteIds', _favoriteIds.toList());
    notifyListeners();
  }


  // --- Data Fetching & CRUD ---

  Future<void> fetchWisata() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await http.get(Uri.parse(_apiUrl));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        _wisataList = data.map((json) => Wisata.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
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
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(wisata.toJson()),
      );

      if (response.statusCode == 201) {
        await fetchWisata();
      } else {
        throw Exception('Gagal menambahkan data');
      }
    } catch (e) {
      print('Error adding data: $e');
    }
  }

  Future<void> updateWisata(String id, Wisata updatedWisata) async {
    try {
      final response = await http.put(
        Uri.parse('$_apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        // Penting: Pastikan reviews dimasukkan ke body JSON
        body: json.encode(updatedWisata.toJson()),
      );

      if (response.statusCode == 200) {
        await fetchWisata();
      } else {
        throw Exception('Gagal memperbarui data');
      }
    } catch (e) {
      print('Error updating data: $e');
    }
  }

  Future<void> deleteWisata(String id) async {
    try {
      final response = await http.delete(Uri.parse('$_apiUrl/$id'));
      
      if (response.statusCode == 200) {
        // Hapus dari favorit juga
        if (_favoriteIds.contains(id)) {
          toggleFavorite(id);
        }
        await fetchWisata();
      } else {
        throw Exception('Gagal menghapus data');
      }
    } catch (e) {
      print('Error deleting data: $e');
    }
  }
}