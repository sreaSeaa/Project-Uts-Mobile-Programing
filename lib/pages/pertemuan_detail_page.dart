import 'package:flutter/material.dart';
import 'pertemuan/pertemuan1_page.dart';
import 'pertemuan/pertemuan2_page.dart';
import 'pertemuan/pertemuan3_page.dart';
import 'pertemuan/pertemuan4_page.dart';
import 'pertemuan/pertemuan5_page.dart';
import 'pertemuan/pertemuan6_page.dart';
import 'pertemuan/pertemuan7_page.dart';

class PertemuanDetailPage extends StatelessWidget {
  final int pertemuan;

  const PertemuanDetailPage({super.key, required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    Widget page;

    switch (pertemuan) {
      case 1:
        page = const Pertemuan1Page();
        break;
      case 2:
        page = const Pertemuan2Page();
        break;
      case 3:
        page = const Pertemuan3Page();
        break;
      case 4:
        page = const Pertemuan4Page();
        break;
      case 5:
        page = const Pertemuan5Page();
        break;
      case 6:
        page = const Pertemuan6Page();
        break;
      case 7:
        page = const Pertemuan7Page();
        break;
      default:
        page = const Center(child: Text("Tidak ada"));
    }

    return page;
  }
}