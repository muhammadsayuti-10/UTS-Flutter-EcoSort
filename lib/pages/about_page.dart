import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // Avatar
              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.green.shade100,
                child: const Icon(
                  Icons.eco,
                  size: 60,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 15),

              // Nama Aplikasi
              const Text(
                "EcoSort",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Aplikasi edukasi pengelolaan sampah untuk membantu masyarakat mengenali jenis dan cara pengelolaan sampah yang benar.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 10),

              // DATA MAHASISWA
              Card(
                elevation: 3,
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text("Nama"),
                      subtitle: Text("Muhammad Sayuti"),
                    ),
                    ListTile(
                      leading: Icon(Icons.badge),
                      title: Text("NPM"),
                      subtitle: Text("22105111073"),
                    ),
                    ListTile(
                      leading: Icon(Icons.class_),
                      title: Text("Kelas"),
                      subtitle: Text("6.1"),
                    ),
                    ListTile(
                      leading: Icon(Icons.school),
                      title: Text("Universitas"),
                      subtitle: Text("Universitas Jabal Ghafur"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // CARD TEKNOLOGI
              Card(
                color: Colors.green.shade50,
                elevation: 3,
                child: const Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Teknologi yang Digunakan",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("• Flutter (UI Framework)"),
                      Text("• Dart (Bahasa Pemrograman)"),
                      Text("• Material Design"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // FOOTER
              const Text(
                "© 2026 EcoSort - All Rights Reserved",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}