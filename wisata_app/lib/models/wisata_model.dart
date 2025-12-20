import 'dart:convert';

class Review {
  final String user;
  final String userImage;
  final String comment;
  final double rating;
  final String date;

  Review({
    required this.user,
    required this.userImage,
    required this.comment,
    required this.rating,
    required this.date,
  });

  // ✅ Bisa baca dari JSON (String) ataupun Map (Database)
  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      user: map['user'] ?? 'Pengguna',
      userImage: map['userImage'] ?? 'https://i.pravatar.cc/150',
      comment: map['comment'] ?? '',
      rating: (map['rating'] is num) ? (map['rating'] as num).toDouble() : 0.0,
      date: map['date'] ?? 'Baru saja',
    );
  }

  // Untuk keperluan JSON parsing standar
  factory Review.fromJson(Map<String, dynamic> json) => Review.fromMap(json);

  Map<String, dynamic> toMap() => {
    'user': user,
    'userImage': userImage,
    'comment': comment,
    'rating': rating,
    'date': date,
  };
  
  Map<String, dynamic> toJson() => toMap();
}

class Wisata {
  // ✅ ID tetap Integer untuk SQLite, tapi kita buat aman saat terima String
  final int? id; 
  final String nama;
  final String deskripsi;
  final String lokasi;
  final String kategori;
  final List<String> imageUrls;
  final double rating;
  final List<Review> reviews;

  Wisata({
    this.id,
    required this.nama,
    required this.deskripsi,
    required this.lokasi,
    required this.kategori,
    required this.imageUrls,
    required this.rating,
    required this.reviews,
  });

  // ✅ LOGIKA CERDAS: Terima ID String dari JSON, ubah jadi Int untuk SQLite
  factory Wisata.fromMap(Map<String, dynamic> map) {
    
    // 1. Konversi ID (Jembatan JSON "1" -> SQLite 1)
    int? parsedId;
    if (map['id'] is int) {
      parsedId = map['id'];
    } else if (map['id'] is String) {
      parsedId = int.tryParse(map['id']); // Coba ubah "123" jadi 123
    }

    // 2. Handle Gambar (Bisa String JSON atau List Murni)
    List<String> urls = [];
    if (map['imageUrls'] is String) {
      try {
        var decoded = jsonDecode(map['imageUrls']); // Pecah String JSON jadi List
        urls = List<String>.from(decoded);
      } catch (_) {
        urls = ['https://via.placeholder.com/300'];
      }
    } else if (map['imageUrls'] is List) {
      urls = List<String>.from(map['imageUrls']); // Jika sudah List, ambil langsung
    }

    // 3. Handle Review (Bisa String JSON atau List Murni)
    List<Review> reviewData = [];
    if (map['reviews'] is String) {
      try {
        var decoded = jsonDecode(map['reviews']);
        reviewData = (decoded as List).map((i) => Review.fromMap(i)).toList();
      } catch (_) {}
    } else if (map['reviews'] is List) {
      reviewData = (map['reviews'] as List).map((i) => Review.fromMap(i)).toList();
    }

    return Wisata(
      id: parsedId, // Hasil konversi yang aman
      nama: map['nama'] ?? 'Tanpa Nama',
      deskripsi: map['deskripsi'] ?? '-',
      lokasi: map['lokasi'] ?? '-',
      kategori: map['kategori'] ?? 'Lainnya',
      imageUrls: urls.isEmpty ? ['https://via.placeholder.com/300'] : urls,
      rating: (map['rating'] is num) ? (map['rating'] as num).toDouble() : 0.0,
      reviews: reviewData,
    );
  }

  // Alias agar kompatibel kalau Bos pakai .fromJson()
  factory Wisata.fromJson(Map<String, dynamic> json) => Wisata.fromMap(json);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
      'lokasi': lokasi,
      'kategori': kategori,
      'imageUrls': jsonEncode(imageUrls), // Simpan List sebagai Teks JSON
      'rating': rating,
      'reviews': jsonEncode(reviews.map((e) => e.toMap()).toList()), // Simpan List sebagai Teks JSON
    };
  }

  Map<String, dynamic> toJson() => toMap();
}