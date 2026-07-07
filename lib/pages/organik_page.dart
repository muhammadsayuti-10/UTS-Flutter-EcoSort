import 'package:flutter/material.dart';

class OrganikPage extends StatelessWidget {
  const OrganikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sampah Organik"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Image.asset(
              "assets/images/organik.png",
              width: 140,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Apa itu Sampah Organik?",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Sampah organik merupakan sampah yang berasal dari makhluk hidup dan dapat terurai secara alami oleh mikroorganisme.",
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.green.shade50,
            child: const ListTile(
              leading: Icon(Icons.eco,color: Colors.green),
              title: Text("Contoh"),
              subtitle: Text(
                "• Daun\n"
                "• Rumput\n"
                "• Kulit Buah\n"
                "• Sisa Makanan",
              ),
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: Colors.orange.shade50,
            child: const ListTile(
              leading: Icon(Icons.recycling,color: Colors.orange),
              title: Text("Cara Pengolahan"),
              subtitle: Text(
                "• Dijadikan Kompos\n"
                "• Pupuk Organik\n"
                "• Pakan Ternak",
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(15),
            ),
            onPressed: (){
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