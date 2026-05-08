import 'package:flutter/material.dart';

class Pertemuan3Page extends StatelessWidget {
  const Pertemuan3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A222E),
      appBar: AppBar(
        title: const Text("Activity & Intent"),
        backgroundColor: const Color(0xFF252D3A),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const HalamanBaru()));
          },
          child: const Text("Pindah Halaman"),
        ),
      ),
    );
  }
}

class HalamanBaru extends StatelessWidget {
  const HalamanBaru({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Baru")),
      body: const Center(
        child: Text("Berhasil pindah halaman"),
      ),
    );
  }
}