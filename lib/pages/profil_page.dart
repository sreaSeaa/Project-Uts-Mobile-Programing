import 'package:flutter/material.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan SingleChildScrollView agar tidak ada error overflow lagi
      body: SingleChildScrollView( 
        child: Column(
          children: [
            // Bagian Header (Sampul & Foto Profil)
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/bg.jpg'), 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Positioned(
                  bottom: -50,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage('assets/p.jpg'), 
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 70), // Jarak setelah foto profil

            // Nama dan Identitas
            const Text(
              "Herawati Purnamasari",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "NIM: 241011700550 • Kelas: 04SIFP009",
              style: TextStyle(color: Colors.grey, fontSize: 15, letterSpacing: 0.5),
            ),
            
            const SizedBox(height: 20),
            const Divider(indent: 50, endIndent: 50),
            
            // Deskripsi Profil
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
              child: Text(
                "SISTEM INFORMASI",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black87, 
                  fontSize: 16, 
                  height: 1.6,
                  fontStyle: FontStyle.italic
                ),
              ),
            ),

            const SizedBox(height: 20),
            
            // Tombol tambahan jika kamu butuh untuk navigasi lain
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                label: const Text("Edit Profil"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A80F0),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                ),
              ),
            ),
            const SizedBox(height: 40), 
          ],
        ),
      ),
    );
  }
}