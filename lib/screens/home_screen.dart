
import 'package:flutter/material.dart';

import '../models/catatan.dart';
import '../services/catatan_api.dart';
import '../widgets/catatan_card.dart';
import 'detail_screen.dart';
import 'form_catatan_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Catatan>> futureCatatan;

  @override
  void initState() {
    super.initState();
    futureCatatan = CatatanApi.getCatatan();
  }

  // Memuat ulang data catatan
  Future<void> refreshCatatan() async {
    final request = CatatanApi.getCatatan();

    setState(() {
      futureCatatan = request;
    });

    try {
      await request;
    } catch (_) {
      // Error ditampilkan melalui FutureBuilder.
    }
  }

  // Membuka halaman tambah catatan
  Future<void> bukaFormTambah() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FormCatatanScreen(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await refreshCatatan();
    }
  }

  // Membuka halaman detail catatan
  Future<void> bukaDetail(Catatan catatan) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          catatan: catatan,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await refreshCatatan();
    }
  }

  // Menghitung jumlah kategori unik
  int hitungKategori(List<Catatan> catatan) {
    return catatan
        .map((item) => item.kategori.toLowerCase())
        .toSet()
        .length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      // AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,
        title: const Row(
          children: [
            Icon(
              Icons.menu_book_rounded,
              color: Color(0xFF5B5FEF),
            ),
            SizedBox(width: 10),
            Text(
              'DailyNote',
              style: TextStyle(
                color: Color(0xFF20213A),
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),

      // Tombol tambah catatan
      floatingActionButton: FloatingActionButton.extended(
        onPressed: bukaFormTambah,
        backgroundColor: const Color(0xFF5B5FEF),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah Catatan',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),

      // Konten utama
      body: RefreshIndicator(
        onRefresh: refreshCatatan,
        color: const Color(0xFF5B5FEF),
        child: FutureBuilder<List<Catatan>>(
          future: futureCatatan,
          builder: (context, snapshot) {
            // Loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 200),
                  Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF5B5FEF),
                    ),
                  ),
                  SizedBox(height: 16),
                  Center(
                    child: Text('Memuat catatan...'),
                  ),
                ],
              );
            }

            // Error
            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  const SizedBox(height: 120),
                  const Icon(
                    Icons.cloud_off_rounded,
                    size: 65,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Gagal memuat catatan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: refreshCatatan,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ),
                ],
              );
            }

            // Data catatan
            final catatan = snapshot.data ?? [];
            final jumlahKategori = hitungKategori(catatan);

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                // Judul halaman
                const Text(
                  'Catatan Harian',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF20213A),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Kelola aktivitas dan catatanmu hari ini.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 24),

                // Ringkasan
                Row(
                  children: [
                    Expanded(
                      child: summaryCard(
                        'Total Catatan',
                        '${catatan.length}',
                        Icons.description_outlined,
                        const Color(0xFF5B5FEF),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: summaryCard(
                        'Kategori',
                        '$jumlahKategori',
                        Icons.category_outlined,
                        Colors.orange,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Judul daftar catatan
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Daftar Catatan',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF20213A),
                      ),
                    ),
                    Text(
                      '${catatan.length} catatan',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Kondisi belum ada catatan
                if (catatan.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.note_alt_outlined,
                          size: 55,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Belum ada catatan',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Tekan tombol Tambah Catatan untuk mulai.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  // Daftar catatan menggunakan CatatanCard
                  ...catatan.map(
                    (item) => CatatanCard(
                      catatan: item,
                      onTap: () {
                        bukaDetail(item);
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Widget kartu ringkasan
  Widget summaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFEEEEF4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 25,
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFF20213A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
