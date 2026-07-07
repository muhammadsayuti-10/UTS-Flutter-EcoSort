import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [

        Text(
          "Tips Daur Ulang",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 20),

        ListTile(
          leading: Icon(Icons.check_circle,color: Colors.green),
          title: Text("Pisahkan sampah organik dan anorganik."),
        ),

        ListTile(
          leading: Icon(Icons.check_circle,color: Colors.green),
          title: Text("Gunakan botol minum yang bisa dipakai ulang."),
        ),

        ListTile(
          leading: Icon(Icons.check_circle,color: Colors.green),
          title: Text("Kurangi penggunaan plastik sekali pakai."),
        ),

        ListTile(
          leading: Icon(Icons.check_circle,color: Colors.green),
          title: Text("Manfaatkan sampah organik menjadi kompos."),
        ),
      ],
    );
  }
}