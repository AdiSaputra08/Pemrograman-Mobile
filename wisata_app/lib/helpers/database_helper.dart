import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/wisata_model.dart'; // Perbaikan path impor

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('wisata.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE destinations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT, deskripsi TEXT, lokasi TEXT, kategori TEXT, imageUrls TEXT, rating REAL, reviews TEXT
      )
    ''');
  }

  // CREATE - Tambah Wisata
  Future<int> create(Wisata wisata) async {
    final db = await instance.database;
    return await db.insert('destinations', wisata.toJson());
  }

  // READ - Ambil Semua Data Wisata
  Future<List<Wisata>> readAll() async {
    final db = await instance.database;
    final result = await db.query('destinations');
    return result.map((json) => Wisata.fromJson(json)).toList();
  }

  // UPDATE - Perbarui Data
  Future<int> update(Wisata wisata) async {
    final db = await instance.database;
    return await db.update('destinations', wisata.toJson(), where: 'id = ?', whereArgs: [wisata.id]);
  }

  // DELETE - Hapus Data
  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete('destinations', where: 'id = ?', whereArgs: [id]);
  }
}