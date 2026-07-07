import 'package:flutter/material.dart';
import 'organik_page.dart';
import 'anorganik_page.dart';
import 'b3_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget menuCard(
    BuildContext context,
    String image,
    String title,
    String subtitle,
    Color color,
    Widget page,
  ) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: color.withOpacity(0.15),
          child: Image.asset(image, width: 35),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }

  Widget infoCard(
      IconData icon, String title, String value, Color color) {
    return Expanded(
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Column(
            children: [
              Icon(icon, color: color, size: 35),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [
                Color(0xff2E7D32),
                Color(0xff66BB6A),
              ],
            ),
          ),
          child: Column(
            children: [
              Image.asset(
                "assets/images/logo.png",
                width: 90,
              ),
              const SizedBox(height: 10),
              const Text(
                "EcoSort",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Ayo Belajar Memilah Sampah\nDemi Lingkungan yang Lebih Bersih",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
Card(
  elevation: 5,
  color: Colors.green.shade50,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(18),
  ),
  child: const Padding(
    padding: EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.info, color: Colors.green),
            SizedBox(width: 8),
            Text(
              "Apa itu EcoSort?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          "EcoSort adalah aplikasi edukasi yang membantu masyarakat mengenali jenis-jenis sampah, memahami cara memilah sampah dengan benar, serta mengetahui cara pengelolaan yang ramah lingkungan.",
          style: TextStyle(fontSize: 15),
          textAlign: TextAlign.justify,
        ),
      ],
    ),
  ),
),

const SizedBox(height: 20),

        const SizedBox(height: 20),

        const Text(
          "Kategori Sampah",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        menuCard(
          context,
          "assets/images/organik.png",
          "Organik",
          "Daun • Buah • Sisa Makanan",
          Colors.green,
          const OrganikPage(),
        ),

        menuCard(
          context,
          "assets/images/anorganik.png",
          "Anorganik",
          "Botol • Plastik • Kaleng",
          Colors.blue,
          const AnorganikPage(),
        ),

        menuCard(
          context,
          "assets/images/B3.png",
          "B3",
          "Baterai • Lampu • Cat",
          Colors.red,
          const B3Page(),
        ),

        const SizedBox(height: 20),

        Card(
          color: Colors.lightGreen.shade50,
          child: const ListTile(
            leading: Icon(
              Icons.lightbulb,
              color: Colors.orange,
              size: 35,
            ),
            title: Text(
              "Tahukah Kamu?",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              "Botol plastik membutuhkan sekitar 451 tahun untuk terurai di alam.",
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Center(
          child: Text(
            "🌱 EcoSort v1.0\nUniversitas Jabal Ghafur",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}