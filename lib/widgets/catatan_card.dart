
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/catatan.dart';

class CatatanCard extends StatelessWidget {
  final Catatan catatan;
  final VoidCallback onTap;

  const CatatanCard({
    super.key,
    required this.catatan,
    required this.onTap,
  });

  String formatTanggal(String tanggal) {
    try {
      final date = DateTime.parse(tanggal);
      return DateFormat('dd MMM yyyy', 'id_ID').format(date);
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

    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: Color(0xFFEEEEF4),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Ikon catatan
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B5FEF)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.note_alt_outlined,
                  color: Color(0xFF5B5FEF),
                ),
              ),

              const SizedBox(width: 14),

              // Informasi catatan
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      catatan.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF20213A),
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      formatTanggal(catatan.tanggal),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Label kategori
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: warna.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        catatan.kategori,
                        style: TextStyle(
                          color: warna,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Ikon navigasi
              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
