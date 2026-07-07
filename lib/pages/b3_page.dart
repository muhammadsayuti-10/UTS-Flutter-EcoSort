import 'package:flutter/material.dart';

class B3Page extends StatelessWidget {
  const B3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sampah B3"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Image.asset(
              "assets/images/B3.png",
              width: 140,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Apa itu Sampah B3?",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Sampah B3 (Bahan Berbahaya dan Beracun) adalah limbah yang dapat membahayakan kesehatan manusia dan lingkungan sehingga memerlukan penanganan khusus.",
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.red.shade50,
            child: const ListTile(
              leading: Icon(Icons.warning, color: Colors.red),
              title: Text("Contoh"),
              subtitle: Text(
                "• Baterai Bekas\n"
                "• Lampu Neon\n"
                "• Cat\n"
                "• Obat Kadaluarsa",
              ),
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: Colors.orange.shade50,
            child: const ListTile(
              leading: Icon(Icons.health_and_safety, color: Colors.orange),
              title: Text("Cara Penanganan"),
              subtitle: Text(
                "• Pisahkan dari sampah lain\n"
                "• Simpan di tempat khusus\n"
                "• Serahkan ke fasilitas pengelola limbah B3",
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(15),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.home),
            label: const Text("Kembali ke Home"),
          )
        ],
      ),
    );
  }
}