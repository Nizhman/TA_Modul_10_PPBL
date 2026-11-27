
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/catatan.dart';

class DetailScreen extends StatelessWidget {
  final Catatan catatan;

  const DetailScreen({
    super.key,
    required this.catatan,
  });

  String formatTanggal(String tanggal) {
    try {
      final date = DateTime.parse(tanggal);
      return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(date);
    } catch (_) {
      return tanggal;
    }
  }

  Color warnaKategori(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'kuliah':
        return Colors.blue;
      case 'pribadi':
        return Colors.green;
      case 'tugas':
        return Colors.orange;
      case 'pekerjaan':
        return Colors.purple;
      default:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final warna = warnaKategori(catatan.kategori);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,
        title: const Text(
          'Detail Catatan',
          style: TextStyle(
            color: Color(0xFF20213A),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF20213A),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header detail
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: warna.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      catatan.kategori,
                      style: TextStyle(
                        color: warna,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    catatan.judul,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF20213A),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_outlined,
                        size: 19,
                        color: Color(0xFF5B5FEF),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          formatTanggal(catatan.tanggal),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Isi catatan
            const Text(
              'Isi Catatan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF20213A),
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                catatan.isi,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.7,
                  color: Color(0xFF45465A),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Informasi tambahan
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFEDEEFF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    color: Color(0xFF5B5FEF),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'ID Catatan: ${catatan.id}',
                      style: const TextStyle(
                        color: Color(0xFF45465A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
