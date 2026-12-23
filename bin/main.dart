import 'dart:io';
import 'package:perpustakaan_sekolah/src/config/database_config.dart';
import 'package:perpustakaan_sekolah/src/database/mysql_connection.dart';
import 'package:perpustakaan_sekolah/src/models/buku.dart';
import 'package:perpustakaan_sekolah/src/repositories/buku_repository.dart';
import 'package:perpustakaan_sekolah/src/services/perpustakaan_service.dart';

Future<void> main() async {
  final config = DatabaseConfig(
    host: 'localhost',
    port: 3306,
    user: 'root',
    password: null, // Isi password jika MySQL kamu pakai password
    database: 'db_perpustakaan_sekolah',
  );

  DatabaseHandle? db;
  try {
    db = await openDatabase(config);
    final repo = MysqlBukuRepository(db.connection);
    final service = PerpustakaanService(repo);

    while (true) {
      print('\n=== MENU PERPUSTAKAAN SEKOLAH ===');
      print('1. Lihat Daftar Buku');
      print('2. Tambah Buku');
      print('3. Update Stok Buku');
      print('4. Hapus Buku');
      print('0. Keluar');
      stdout.write('Pilih menu: ');
      final pilihan = stdin.readLineSync()?.trim();

      if (pilihan == '1') {
        final listBuku = await service.daftarBuku();
        print('\n--- Daftar Buku ---');
        if (listBuku.isEmpty) {
          print('Belum ada data buku.');
        } else {
          for (final b in listBuku) {
            print(b);
          }
        }
      } else if (pilihan == '2') {
        stdout.write('Kode Buku   : ');
        final kode = stdin.readLineSync()?.trim() ?? '';
        stdout.write('Judul       : ');
        final judul = stdin.readLineSync()?.trim() ?? '';
        stdout.write('Penulis     : ');
        final penulis = stdin.readLineSync()?.trim() ?? '';
        stdout.write('Penerbit    : ');
        final penerbit = stdin.readLineSync()?.trim() ?? '';
        stdout.write('Tahun Terbit: ');
        final tahun = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;
        stdout.write('Stok        : ');
        final stok = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;

        await service.tambahBuku(Buku(
          kodeBuku: kode,
          judul: judul,
          penulis: penulis,
          penerbit: penerbit,
          tahunTerbit: tahun,
          stok: stok,
        ));
        print('Buku berhasil ditambahkan!');
      } else if (pilihan == '3') {
        stdout.write('ID Buku yang diubah: ');
        final id = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;
        stdout.write('Stok Baru          : ');
        final stok = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;

        await service.ubahStok(id, stok);
        print('Stok berhasil diperbarui!');
      } else if (pilihan == '4') {
        stdout.write('ID Buku yang dihapus: ');
        final id = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;

        await service.hapusBuku(id);
        print('Buku berhasil dihapus!');
      } else if (pilihan == '0') {
        print('Keluar dari aplikasi...');
        break;
      } else {
        print('Pilihan tidak valid.');
      }
    }
  } catch (e) {
    print('Terjadi kesalahan: $e');
  } finally {
    await db?.close();
  }
}