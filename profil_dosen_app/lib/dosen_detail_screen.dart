import 'package:flutter/material.dart';
import 'dosen_model.dart';

class DosenDetailScreen extends StatelessWidget {
  final Dosen dosen;

  const DosenDetailScreen({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil Dosen'),
        // Warna AppBar disamakan dengan overlay agar konsisten
        backgroundColor: const Color.fromRGBO(53, 53, 53, 0.8),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Image.asset(
              'assets/logo uin sts jambi.png', // Pastikan path logo benar
              width: 40,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            'assets/uin sts jambi.webp', // Pastikan path gambar benar
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            color: const Color.fromRGBO(12, 36, 74, 0.8),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage(dosen.fotoPath),
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    dosen.nama,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dosen.programStudi,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Column(
                    children: [
                      _buildDetailInfo(
                        icon: Icons.perm_identity,
                        label: 'NIP',
                        value: dosen.nip,
                      ),
                      _buildDetailInfo(
                        icon: Icons.school_outlined,
                        label: 'Program Studi',
                        value: dosen.programStudi,
                      ),
                      _buildDetailInfo(
                        icon: Icons.lightbulb_outline,
                        label: 'Status',
                        value: dosen.status,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Daftar Dosen'),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(0, 185, 255, 0.8),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: const BorderSide(color: Colors.white60)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- FUNGSI WIDGET YANG DIMODIFIKASI ---
  Widget _buildDetailInfo(
      {required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kolom Kiri (Label)
          SizedBox(
            width: 140,
            child: Row(
              children: [
                Icon(icon, color: Colors.white70, size: 20),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // --- TITIK DUA DITAMBAHKAN DI SINI ---
          const Padding(
            padding: EdgeInsets.only(right: 12.0), // Beri jarak kanan
            child: Text(
              ':',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
          ),
          // ------------------------------------

          // Kolom Kanan (Value)
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}