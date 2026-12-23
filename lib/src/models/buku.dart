class Buku {
  final int? id;
  final String kodeBuku;
  final String judul;
  final String penulis;
  final String penerbit;
  final int tahunTerbit;
  final int stok;

  Buku({
    this.id,
    required this.kodeBuku,
    required this.judul,
    required this.penulis,
    required this.penerbit,
    required this.tahunTerbit,
    required this.stok,
  });

  factory Buku.fromRow(Map<String, dynamic> row) {
    return Buku(
      id: row['id'] as int?,
      kodeBuku: row['kode_buku'] as String,
      judul: row['judul'] as String,
      penulis: row['penulis'] as String,
      penerbit: (row['penerbit'] ?? '-') as String,
      tahunTerbit: (row['tahun_terbit'] ?? 0) as int,
      stok: row['stok'] as int,
    );
  }

  @override
  String toString() {
    return '[$id] $kodeBuku | $judul - $penulis ($tahunTerbit) | Stok: $stok';
  }
}