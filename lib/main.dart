import 'package:flutter/material.dart';
import 'pages/beranda_page.dart';
import 'pages/profil_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 🌿 Background utama
        scaffoldBackgroundColor: const Color(0xFFE8F5E9), // mint soft

        // 🌿 AppBar mint
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFA5D6A7), // mint medium
          foregroundColor: Colors.black,
          elevation: 0,
        ),

        // 🌿 Bottom Navigation mint
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFA5D6A7),
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.black54,
        ),

        // 🌿 Warna utama aplikasi
        colorScheme: ColorScheme.light(
          primary: Color(0xFF81C784),
          secondary: Color(0xFF66BB6A),
        ),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    BerandaPage(),
    MyProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}