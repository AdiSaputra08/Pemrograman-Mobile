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

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      user: json['user'] ?? 'Pengguna',
      userImage: json['userImage'] ?? 'https://i.pravatar.cc/150', 
      comment: json['comment'] ?? '',
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 5.0,
      date: json['date'] ?? 'Baru saja',
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user,
    'userImage': userImage,
    'comment': comment,
    'rating': rating,
    'date': date,
  };
}

class Wisata {
  final String id;
  final String nama;
  final String deskripsi;
  final String lokasi;
  final String kategori;
  // ✅ PERUBAHAN: Menggunakan List<String> untuk mendukung carousel gambar
  final List<String> imageUrls; 
  final double rating;
  final List<Review> reviews;

  Wisata({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.lokasi,
    required this.kategori,
    // ✅ PERUBAHAN
    required this.imageUrls, 
    required this.rating,
    required this.reviews,
  });

  factory Wisata.fromJson(Map<String, dynamic> json) {
    var reviewList = json['reviews'] as List?;
    List<Review> reviewsData = reviewList != null 
        ? reviewList.map((i) => Review.fromJson(i)).toList() 
        : [];
    
    // Logic untuk mengambil list URL.
    // Jika data lama masih menggunakan 'imageUrl' (string tunggal), konversi menjadi List.
    List<String> urls;
    if (json['imageUrls'] is List) {
      urls = List<String>.from(json['imageUrls']);
    } else if (json['imageUrl'] is String) {
      // Jika masih ada 'imageUrl' tunggal (untuk kompatibilitas data lama)
      urls = [json['imageUrl']];
    } else {
      urls = ['https://via.placeholder.com/150'];
    }

    return Wisata(
      id: json['id'].toString(),
      nama: json['nama'] ?? 'Tanpa Nama',
      deskripsi: json['deskripsi'] ?? '-',
      lokasi: json['lokasi'] ?? '-',
      kategori: json['kategori'] ?? 'Lainnya',
      // ✅ PERUBAHAN: Menggunakan list URL yang sudah diproses
      imageUrls: urls, 
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 4.5,
      reviews: reviewsData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
      'lokasi': lokasi,
      'kategori': kategori,
      // ✅ PERUBAHAN
      'imageUrls': imageUrls,
      'rating': rating,
      'reviews': reviews.map((e) => e.toJson()).toList(),
    };
  }
}