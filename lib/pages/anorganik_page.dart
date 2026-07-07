import 'package:flutter/material.dart';

class AnorganikPage extends StatelessWidget {
  const AnorganikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sampah Anorganik"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Image.asset(
              "assets/images/anorganik.png",
              width: 140,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Apa itu Sampah Anorganik?",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Sampah anorganik merupakan sampah yang sulit terurai secara alami. Jenis sampah ini dapat didaur ulang menjadi produk baru.",
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.blue.shade50,
            child: const ListTile(
              leading: Icon(Icons.delete, color: Colors.blue),
              title: Text("Contoh"),
              subtitle: Text(
                "• Botol Plastik\n"
                "• Kantong Plastik\n"
                "• Kaleng\n"
                "• Kaca",
              ),
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: Colors.green.shade50,
            child: const ListTile(
              leading: Icon(Icons.recycling, color: Colors.green),
              title: Text("Cara Pengolahan"),
              subtitle: Text(
                "• Didaur Ulang\n"
                "• Dijual ke Bank Sampah\n"
                "• Digunakan Kembali",
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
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