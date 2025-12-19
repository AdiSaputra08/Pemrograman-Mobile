import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BIODATA ADI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'BIODATA ADI'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  // Data tambahan yang akan ditampilkan
  final String nim = '701230020';
  final String prodi = 'Sistem Informasi';
  final String hobi = 'Olahraga';
  final String deskripsiDiri = 'Mahasiswa Universitas Islam Negeri Sulthan Thaha Saifuddin Jambi, Fakultas Sains Dan Teknologi, Program Studi Sistem Informasi.';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue.withAlpha(204), // Tambahkan sedikit warna pada AppBar
      ),
      body: Stack(
        children: [
          // Background
          SizedBox.expand(
            // Pastikan Anda memiliki file 'assets/background.jpeg' di folder assets
            child: Image.asset(
              'assets/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Container(color: Colors.black.withAlpha(102)),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3.5, sigmaY: 3.5),
            child: Container(color: Colors.black.withAlpha(26)),
          ),

          Center(
            // Pembungkus untuk konten yang bisa digulir (penting!)
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Foto profil bulat
                  const CircleAvatar(
                    radius: 60,
                    // Pastikan Anda memiliki file 'assets/profil.jpg' di folder assets
                    backgroundImage: AssetImage('assets/profil.jpg'),
                  ),

                  const SizedBox(height: 20),

                  // Judul Nama
                  const Text(
                    'Adi Saputra',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Agar terlihat di background gelap
                      shadows: [
                        BoxShadow(
                          color: Colors.black54,
                          blurRadius: 5,
                          offset: Offset(1, 2),
                        ),
                      ]
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Deskripsi Singkat Diri
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Text(
                      deskripsiDiri,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withAlpha(230),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Card biodata
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 8,
                    color: Colors.white.withAlpha(230), // Sedikit transparan
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // ListTile untuk NIM
                          ListTile(
                            leading: const Icon(Icons.credit_card, color: Colors.blue),
                            title: const Text('NIM', style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(nim, style: const TextStyle(fontSize: 18)),
                          ),
                          const Divider(),

                          // ListTile untuk Program Studi
                          ListTile(
                            leading: const Icon(Icons.computer, color: Colors.indigo),
                            title: const Text('Program Studi', style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(prodi, style: const TextStyle(fontSize: 18)),
                          ),
                          const Divider(),

                          // ListTile untuk Hobi
                          ListTile(
                            leading: const Icon(Icons.sports_soccer, color: Colors.green),
                            title: const Text('Hobi', style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(hobi, style: const TextStyle(fontSize: 18)),
                          ),

                          const Divider(),

                          // --- ElevatedButton ---
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Aksi ketika tombol ditekan
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Tombol di tekan! Mencoba menghubungi Adi...')),
                                );
                              },
                              icon: const Icon(Icons.call),
                              label: const Text('Hubungi Adi', style: TextStyle(fontSize: 16)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 81, 255, 68),
                                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20), // Memberikan jarak di bagian bawah
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}