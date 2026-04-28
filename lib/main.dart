import 'package:flutter/material.dart';
import 'package:pertemuan_4/page/beranda_page.dart'; 
import 'package:pertemuan_4/page/profile_page.dart'; 
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart'; 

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
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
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
  int currentPage = 0;

  // Variabel untuk menyimpan data input
  String summary = "-";
  String pengalaman = "-";

  // Fungsi untuk memperbarui data dari Beranda
  void updateData(String newSummary, String newPengalaman) {
    setState(() {
      summary = newSummary;
      pengalaman = newPengalaman;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Daftar halaman dengan data yang dikirimkan
    final List<Widget> _pages = [
      BerandaPage(onDataSubmit: updateData), 
      ProfilePage(summary: summary, pengalaman: pengalaman),
    ];

    return Scaffold(
      body: _pages[currentPage],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: currentPage,
        onTap: (i) => setState(() => currentPage = i),
        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text("Beranda"),
            selectedColor: Colors.blue,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}