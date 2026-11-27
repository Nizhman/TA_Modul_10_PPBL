
class Catatan {
  final int id;
  final String judul;
  final String isi;
  final String tanggal;
  final String kategori;

  Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.kategori,
  });

  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: json['id'],
      judul: json['judul'] ?? '',
      isi: json['isi'] ?? '',
      tanggal: json['tanggal'] ?? '',
      kategori: json['kategori'] ?? '',
    );
  }
}
