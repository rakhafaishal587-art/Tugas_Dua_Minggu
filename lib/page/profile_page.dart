import 'package:flutter/material.dart';
import 'detail_page.dart'; // Import halaman detail yang akan kita buat

class ProfilePage extends StatelessWidget {
  final String summary;
  final String pengalaman;

  const ProfilePage({super.key, required this.summary, required this.pengalaman});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Foto Profil
              Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1504805572027-62ad41663673'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 55,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=500'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              
              // Nama yang bisa diklik [cite: 3]
              GestureDetector(
                onTap: () {
                  // Navigasi ke halaman detail saat nama diklik
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(summary: summary, pengalaman: pengalaman),
                    ),
                  );
                },
                child: const Text(
                  "Rakha Faishal",
                  style: TextStyle(
                    fontSize: 25, 
                    fontWeight: FontWeight.bold, 
                    color: Colors.blueAccent,
                    decoration: TextDecoration.underline, // Memberi tanda kalau ini bisa diklik
                  ),
                ),
              ),
              const Text("Bekasi, Indonesia", style: TextStyle(color: Colors.grey)),
              const Text("Android Software Engineer", style: TextStyle(color: Colors.blueGrey)),
              
              const SizedBox(height: 20),
              
              // Bagian Statistik (Project, Followers, Project Manager)
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn("Project", "16"),
                      _buildStatColumn("Followers", "1.2k"),
                      _buildStatColumn("Manager", "5"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi bantuan untuk membuat kolom statistik
  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.blueAccent, fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}