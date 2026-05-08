import 'package:flutter/material.dart';

class Pertemuan5Page extends StatelessWidget {
  const Pertemuan5Page({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items =
        List.generate(10, (index) => "Item ${index + 1}");

    return Scaffold(
      backgroundColor: const Color(0xFF1A222E),
      appBar: AppBar(
        title: const Text("ListView - Pertemuan 5"),
        backgroundColor: const Color(0xFF252D3A),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF252D3A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.star, color: Colors.blue),
              title: Text(
                items[index],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                "Klik untuk melihat detail",
                style: TextStyle(color: Colors.grey[400]),
              ),
              trailing:
                  const Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Detail Item"),
                    content: Text("Kamu memilih ${items[index]}"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      )
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}