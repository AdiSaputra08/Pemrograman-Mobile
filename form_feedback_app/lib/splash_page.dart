// lib/splash_page.dart
import 'dart:async'; // Untuk Timer
import 'package:flutter/material.dart';
import 'main_page.dart'; // Halaman utama kita

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Mulai timer selama 3 detik
    Timer(const Duration(seconds: 3), () {
      // Setelah 3 detik, pindah ke MainPage dan hapus halaman splash
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kita buat latar belakang gradien yang keren
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade400, Colors.deepPurple.shade700],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ikon untuk "Store"
            Icon(
              Icons.storefront_outlined,
              size: 100,
              color: Colors.white.withOpacity(0.9),
            ),
            const SizedBox(height: 24),
            // --- NAMA WEBSITE ANDA ---
            Text(
              'Adi Store',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2.0, // Memberi jarak antar huruf
                shadows: [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black.withOpacity(0.3),
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Feedback Collector', // Subtitle
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withOpacity(0.8),
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 48),
            // Animasi loading
            const CircularProgressIndicator(
              color: Colors.white54,
            ),
          ],
        ),
      ),
    );
  }
}