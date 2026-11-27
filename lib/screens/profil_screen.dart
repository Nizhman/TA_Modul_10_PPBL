
import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,
        title: const Text(
          'Profil',
          style: TextStyle(
            color: Color(0xFF20213A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 30),
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: const Color(0xFFE9E9FF),
              child: const Icon(
                Icons.person,
                size: 55,
                color: Color(0xFF5B5FEF),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Muhamad Nizar Rahman',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Kelola catatan harian dengan mudah',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 35),
          _profileItem(
            Icons.person_outline,
            'Nama Pengguna',
            'Muhamad Nizar Rahman',
          ),
          _profileItem(
            Icons.email_outlined,
            'Email',
            'nizar.rahman@email.com',
          ),
          _profileItem(
            Icons.info_outline,
            'Tentang Aplikasi',
            'DailyNote - Catatan Harian',
          ),
          _profileItem(
            Icons.storage_outlined,
            'Database',
            'Laravel REST API & Supabase',
          ),
        ],
      ),
    );
  }

  Widget _profileItem(IconData icon, String title, String subtitle) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFEEEEF4)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF5B5FEF)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}
