import 'package:flutter/material.dart';

class Pertemuan4Page extends StatelessWidget {
  const Pertemuan4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A222E),
      appBar: AppBar(
        title: const Text("Toast & AlertDialog"),
        backgroundColor: const Color(0xFF252D3A),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => const AlertDialog(
                title: Text("Alert"),
                content: Text("Ini contoh AlertDialog"),
              ),
            );
          },
          child: const Text("Tampilkan Dialog"),
        ),
      ),
    );
  }
}