import '../models/buku.dart';
import '../repositories/buku_repository.dart';

class PerpustakaanService {
  final BukuRepository _repository;

  PerpustakaanService(this._repository);

  Future<List<Buku>> daftarBuku() => _repository.getAll();

  Future<void> tambahBuku(Buku buku) async {
    if (buku.stok < 0) {
      throw ArgumentError('Stok buku tidak boleh negatif.');
    }
    await _repository.insert(buku);
  }

  Future<void> ubahStok(int id, int stokBaru) async {
    if (stokBaru < 0) {
      throw ArgumentError('Stok buku tidak boleh negatif.');
    }
    await _repository.updateStok(id, stokBaru);
  }

  Future<void> hapusBuku(int id) => _repository.delete(id);
}