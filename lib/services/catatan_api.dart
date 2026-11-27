
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/catatan.dart';

class CatatanApi {
  static const String baseUrl =
      'https://dailynote-backend-gamma.vercel.app/api/index.php/api/catatan';

  static const Duration timeout = Duration(seconds: 60);

  // Mengambil seluruh catatan
  static Future<List<Catatan>> getCatatan() async {
    final response = await http
        .get(
          Uri.parse(baseUrl),
          headers: {'Accept': 'application/json'},
        )
        .timeout(timeout);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse =
          jsonDecode(response.body);

      if (jsonResponse['success'] == true) {
        final List data = jsonResponse['data'];

        return data
            .map((item) => Catatan.fromJson(item))
            .toList();
      }

      throw Exception(
        jsonResponse['message'] ?? 'Gagal mengambil catatan',
      );
    }

    throw Exception(
      'Gagal mengambil data. Status: ${response.statusCode}',
    );
  }

  // Menambahkan catatan
  static Future<void> tambahCatatan({
    required String judul,
    required String isi,
    required String tanggal,
    required String kategori,
  }) async {
    final response = await http
        .post(
          Uri.parse(baseUrl),
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'judul': judul,
            'isi': isi,
            'tanggal': tanggal,
            'kategori': kategori,
          }),
        )
        .timeout(timeout);

    if (response.statusCode != 200 &&
        response.statusCode != 201) {
      throw Exception('Gagal menambahkan catatan: ${response.body}');
    }
  }

  // Mengubah catatan
  static Future<void> updateCatatan({
    required int id,
    required String judul,
    required String isi,
    required String tanggal,
    required String kategori,
  }) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/$id'),
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'judul': judul,
            'isi': isi,
            'tanggal': tanggal,
            'kategori': kategori,
          }),
        )
        .timeout(timeout);

    if (response.statusCode != 200) {
      throw Exception('Gagal mengubah catatan: ${response.body}');
    }
  }

  // Menghapus catatan
  static Future<void> hapusCatatan(int id) async {
    final response = await http
        .delete(
          Uri.parse('$baseUrl/$id'),
          headers: {'Accept': 'application/json'},
        )
        .timeout(timeout);

    if (response.statusCode != 200 &&
        response.statusCode != 204) {
      throw Exception('Gagal menghapus catatan: ${response.body}');
    }
  }
}
