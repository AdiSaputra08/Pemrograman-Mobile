import 'package:flutter/material.dart';
import 'screens/note_list_screen.dart'; // Pastikan path ini sesuai

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Desain UI yang lebih modern
      ),
      home: NoteListScreen(), // Memanggil layar catatan Anda
    );
  }
}