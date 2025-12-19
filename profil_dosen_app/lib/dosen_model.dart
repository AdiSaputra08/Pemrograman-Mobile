class Dosen {
  final String nama;
  final String nip;
  final String programStudi;
  final String status;
  final String fotoPath; // Path ke gambar di assets

  Dosen({
    required this.nama,
    required this.nip,
    required this.programStudi,
    required this.status,
    required this.fotoPath,
  });
}

// Data dummy untuk ditampilkan di aplikasi
final List<Dosen> daftarDosen = [
  Dosen(
    nama: 'HERY AFRIYADI, SE., S.Kom,M.Si',
    nip: '19710415 200012 1 001',
    programStudi: 'Sistem Informasi',
    status: 'Dosen Tetap PNS',
    fotoPath: 'assets/dosen 1.jpg', // Ganti dengan nama file gambar Anda
  ),
  Dosen(
    nama: 'POL METRA, M.Kom,',
    nip : '19910615010122045',
    programStudi: 'Sistem Informasi',
    status: 'Dosen Luar Biasa',
    fotoPath: 'assets/dosen 2.jpg', // Ganti dengan nama file gambar Anda
  ),
  Dosen(
    nama: 'AHMAD NASUKHA, S.Hum., M.S.I',
    nip: '19880722 202203 1 001',
    programStudi: 'Sistem Informasi',
    status: 'Dosen Tetap PNS',
    fotoPath: 'assets/dosen 3.jpg', // Ganti dengan nama file gambar Anda
  ),
  Dosen(
    nama: 'EFITRA, M.Kom',
    nip: '	19911226 201903 1 013',
    programStudi: 'Sistem Informasi',
    status: 'Dosen Tetap PNS',
    fotoPath: 'assets/dosen 4.jpg', // Ganti dengan nama file gambar Anda
  ),
];