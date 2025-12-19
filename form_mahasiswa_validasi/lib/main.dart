import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'mobile_form_page.dart'; // Import file halaman yang sudah dipisah

void main() {
  // Setup agar Status Bar transparan & Orientasi Portrait Only
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile Form Pro',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212), // True Black
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFBB86FC), // Purple accent
          secondary: Color(0xFF03DAC6), // Teal accent
          surface: Color(0xFF1E1E1E),
        ),
        // Styling Input Global
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2C2C2C),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16), 
            borderSide: const BorderSide(color: Color(0xFFBB86FC), width: 2)
          ),
          contentPadding: const EdgeInsets.all(20),
          prefixIconColor: Colors.grey,
        ),
      ),
      home: const MobileFormPage(), // Memanggil class dari file sebelah
    );
  }
}