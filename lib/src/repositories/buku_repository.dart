import 'package:mysql1/mysql1.dart';
import '../models/buku.dart';

abstract class BukuRepository {
  Future<List<Buku>> getAll();
  Future<void> insert(Buku buku);
  Future<void> updateStok(int id, int stokBaru);
  Future<void> delete(int id);
}

class MysqlBukuRepository implements BukuRepository {
  final MySqlConnection _conn;

  MysqlBukuRepository(this._conn);

  @override
  Future<List<Buku>> getAll() async {
    final results = await _conn.query(
      'SELECT id, kode_buku, judul, penulis, penerbit, tahun_terbit, stok FROM buku ORDER BY id ASC',
    );
    return results.map((row) => Buku.fromRow(row.fields)).toList();
  }

  @override
  Future<void> insert(Buku buku) async {
    await _conn.query(
      '''INSERT INTO buku (kode_buku, judul, penulis, penerbit, tahun_terbit, stok)
         VALUES (?, ?, ?, ?, ?, ?)''',
      [
        buku.kodeBuku,
        buku.judul,
        buku.penulis,
        buku.penerbit,
        buku.tahunTerbit,
        buku.stok,
      ],
    );
  }

  @override
  Future<void> updateStok(int id, int stokBaru) async {
    await _conn.query(
      'UPDATE buku SET stok = ? WHERE id = ?',
      [stokBaru, id],
    );
  }

  @override
  Future<void> delete(int id) async {
    await _conn.query('DELETE FROM buku WHERE id = ?', [id]);
  }
}