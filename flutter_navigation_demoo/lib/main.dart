import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/screens/data_receiving_page.dart';
import 'package:flutter_navigation_demo/screens/data_sending_page.dart';
import 'package:flutter_navigation_demo/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      theme: ThemeData(
        // Spek: Desain menggunakan Material 3
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        // UI: Terapkan gaya AppBar yang konsisten
        appBarTheme: AppBarTheme(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          elevation: 2,
        ),
      ),
      debugShowCheckedModeBanner: false,

      // Titik awal aplikasi
      home: const HomePage(),

      // PROFESIONAL: Menggunakan 'named routes' untuk mengelola navigasi
      routes: {
        DataSendingPage.routeName: (ctx) => const DataSendingPage(),
        DataReceivingPage.routeName: (ctx) => const DataReceivingPage(),
      },
    );
  }
}