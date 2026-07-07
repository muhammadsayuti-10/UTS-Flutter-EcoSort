import 'package:flutter/material.dart';

class JenisPage extends StatelessWidget {
  const JenisPage({super.key});

  Widget item(
      IconData icon,
      String title,
      String desc,
      Color color,
      ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        subtitle: Text(desc),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        const Text(
          "Jenis Sampah",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        item(
          Icons.eco,
          "Organik",
          "Sisa makanan, daun, buah-buahan.",
          Colors.green,
        ),

        item(
          Icons.delete,
          "Anorganik",
          "Botol plastik, kaca, logam.",
          Colors.blue,
        ),

        item(
          Icons.warning,
          "B3",
          "Baterai, lampu, obat-obatan, bahan kimia.",
          Colors.red,
        ),
      ],
    );
  }
}