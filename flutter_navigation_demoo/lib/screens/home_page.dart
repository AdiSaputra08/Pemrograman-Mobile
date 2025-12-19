import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/screens/tab_home.dart';
import 'package:flutter_navigation_demo/screens/tab_profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // PROFESIONAL: Memisahkan konten tab ke widget-nya sendiri
  static const List<Widget> _widgetOptions = <Widget>[
    TabHome(),
    TabProfile(),
  ];

  // Daftar judul untuk AppBar
  static const List<String> _titles = <String>[
    'Home',
    'Profil Pengguna',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles.elementAt(_selectedIndex)),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ), // Menggunakan IndexedStack agar state tiap tab terjaga
      // Spek: BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        // UI: Memberi penekanan pada tab yang aktif
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}