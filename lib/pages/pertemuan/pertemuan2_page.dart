import 'package:flutter/material.dart';

class Pertemuan2Page extends StatefulWidget {
  const Pertemuan2Page({super.key});

  @override
  State<Pertemuan2Page> createState() => _Pertemuan2PageState();
}

class _Pertemuan2PageState extends State<Pertemuan2Page> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A222E),
      appBar: AppBar(
        title: const Text("Widget & Button"),
        backgroundColor: const Color(0xFF252D3A),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter: $counter",
                style: const TextStyle(fontSize: 22, color: Colors.white)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              child: const Text("Tambah"),
            )
          ],
        ),
      ),
    );
  }
}