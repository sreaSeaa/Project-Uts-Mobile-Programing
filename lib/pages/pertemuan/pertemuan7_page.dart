import 'package:flutter/material.dart';

class Pertemuan7Page extends StatefulWidget {
  const Pertemuan7Page({super.key});

  @override
  State<Pertemuan7Page> createState() => _Pertemuan7PageState();
}

class _Pertemuan7PageState extends State<Pertemuan7Page> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A222E),
      appBar: AppBar(
        title: const Text("Project Pertemuan 7"),
        backgroundColor: const Color(0xFF252D3A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: RadioGroup<String>(
          groupValue: selectedGender,
          onChanged: (value) {
            setState(() {
              selectedGender = value;
            });
          },
          child: Column(
            children: const [
              RadioListTile<String>(
                value: "Laki-laki",
                title: Text(
                  "Laki-laki",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              RadioListTile<String>(
                value: "Perempuan",
                title: Text(
                  "Perempuan",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}