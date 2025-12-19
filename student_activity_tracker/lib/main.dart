// lib/main.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:student_activity_tracker/add_activity_page.dart';
import 'package:student_activity_tracker/screens/activity_list_screen.dart';
import 'package:student_activity_tracker/screens/dashboard_screen.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

void main() {
  runApp(const MyApp());
}

ThemeData buildDarkTheme() {
  var colorScheme = ColorScheme.fromSeed(
    seedColor: Colors.greenAccent.shade400,
    brightness: Brightness.dark,
    primary: Colors.greenAccent.shade400,
    onPrimary: Colors.black,
    secondary: Colors.blue.shade300,
    onSecondary: Colors.black,
    tertiary: Colors.purple.shade300,
    surface: Colors.black,
    onSurface: Colors.white,
    surfaceContainer: const Color(0xFF1C1C1E),
    surfaceContainerHighest: const Color(0xFF2C2C2E),
    onSurfaceVariant: Colors.white70,
    error: Colors.red.shade400,
    onError: Colors.white,
  );

  var baseTheme = ThemeData(brightness: Brightness.dark, colorScheme: colorScheme);

  return baseTheme.copyWith(
    textTheme: GoogleFonts.poppinsTextTheme(baseTheme.textTheme).apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: colorScheme.onSurface,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      backgroundColor: colorScheme.surfaceContainerHighest,
      contentTextStyle: GoogleFonts.poppins(color: colorScheme.onSurface),
    ),

    // --- SEMUA PERBAIKAN DI BAWAH INI ---
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colorScheme.surfaceContainer,
      // PERBAIKAN 'withOpacity': 0.2 * 255 = 51
      indicatorColor: colorScheme.primary.withAlpha(51),

      // PERBAIKAN: 'MaterialStateProperty' -> 'WidgetStateProperty'
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((Set<WidgetState> states) {
        // PERBAIKAN: 'MaterialState' -> 'WidgetState'
        if (states.contains(WidgetState.selected)) {
          return GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colorScheme.primary,
          );
        }
        return GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: colorScheme.onSurfaceVariant,
        );
      }),

      // PERBAIKAN: 'MaterialStateProperty' -> 'WidgetStateProperty'
      iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((Set<WidgetState> states) {
        // PERBAIKAN: 'MaterialState' -> 'WidgetState'
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: colorScheme.primary);
        }
        return IconThemeData(color: colorScheme.onSurfaceVariant);
      }),
    ),
    // --- AKHIR DARI BLOK PERBAIKAN ---

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      labelStyle: GoogleFonts.poppins(color: colorScheme.onSurfaceVariant),

      // PERBAIKAN 'withOpacity': 0.6 * 255 = 153
      hintStyle: GoogleFonts.poppins(color: colorScheme.onSurfaceVariant.withAlpha(153)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: colorScheme.onPrimary,
        backgroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Activity Tracker',
      themeMode: ThemeMode.dark,
      darkTheme: buildDarkTheme(),
      debugShowCheckedModeBanner: false,
      home: const MainNavigator(),
    );
  }
}

//
// KELAS MainNavigator (TIDAK BERUBAH)
//
class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;
  final List<Activity> _activities = [];

  void _addActivity(Activity newActivity) {
    setState(() {
      _activities.add(newActivity);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Aktivitas baru berhasil disimpan!'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _deleteActivity(String id) {
    setState(() {
      _activities.removeWhere((item) => item.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Aktivitas berhasil dihapus.'),
        backgroundColor: Theme.of(context).colorScheme.error,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _updateActivity(Activity updatedActivity) {
    setState(() {
      final index = _activities.indexWhere((item) => item.id == updatedActivity.id);
      if (index != -1) {
        _activities[index] = updatedActivity;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Aktivitas berhasil ditandai selesai!'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(activities: _activities),
      ActivityListScreen(
        activities: _activities,
        onDeleteActivity: _deleteActivity,
        onUpdateActivity: _updateActivity,
      ),
    ];
  }

  @override
  void didUpdateWidget(covariant MainNavigator oldWidget) {
    super.didUpdateWidget(oldWidget);
    _screens[0] = DashboardScreen(activities: _activities);
    _screens[1] = ActivityListScreen(
      activities: _activities,
      onDeleteActivity: _deleteActivity,
      onUpdateActivity: _updateActivity,
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Ringkasan',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt_rounded),
            label: 'Aktivitas',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton.extended(
        onPressed: () async {
          final newActivity = await Navigator.push<Activity>(
            context,
            MaterialPageRoute(
                builder: (context) => const AddActivityPage()),
          );
          if (newActivity != null) {
            _addActivity(newActivity);
          }
        },
        label: const Text('Tambah Aktivitas'),
        icon: const Icon(Icons.add),
      )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}