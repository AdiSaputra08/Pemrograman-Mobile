import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/wisata_provider.dart';
import 'screens/home_screen.dart';

void main() {
  // Setup untuk status bar transparan
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

// ✅ RACIKAN SCROLL LICIN (untuk mengatasi scroll kaku di Android)
class SmoothScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child; // Menghilangkan cahaya biru (glow)
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WisataProvider()),
      ],
      child: Consumer<WisataProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'WisataNesia',
            scrollBehavior: SmoothScrollBehavior(), // Terapkan scroll mulus

            themeMode: provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            
            // --- TEMA LIGHT (Clean & Professional) ---
            theme: ThemeData(
              brightness: Brightness.light,
              primaryColor: const Color(0xFF00695C), // Hijau Teal Tua (Warna Aksen Kuat)
              scaffoldBackgroundColor: const Color(0xFFF8F9FA), // Latar Belakang Putih Kebiruan
              cardColor: Colors.white, // Warna Card/Permukaan Terang
              useMaterial3: true,
              fontFamily: 'Roboto',
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFF8F9FA),
                surfaceTintColor: Colors.transparent,
                elevation: 0,
              ),
              colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00695C)),
            ),
            
            // --- TEMA DARK (Elegant & Deep) ---
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: const Color(0xFF4DB6AC), // Hijau Teal Terang (Warna Aksen Kuat)
              scaffoldBackgroundColor: const Color(0xFF121212), // Latar Belakang Hitam Pekat
              cardColor: const Color(0xFF1E1E1E), // Warna Card/Permukaan Gelap
              useMaterial3: true,
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF121212),
                surfaceTintColor: Colors.transparent,
                elevation: 0,
              ),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF4DB6AC), 
                brightness: Brightness.dark
              ),
            ),

            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}