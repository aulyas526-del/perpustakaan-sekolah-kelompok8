CREATE DATABASE IF NOT EXISTS db_perpustakaan_sekolah;
USE db_perpustakaan_sekolah;

CREATE TABLE IF NOT EXISTS buku (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(20) NOT NULL UNIQUE,
    judul VARCHAR(150) NOT NULL,
    penulis VARCHAR(100) NOT NULL,
    penerbit VARCHAR(100),
    tahun_terbit INT,
    stok INT NOT NULL DEFAULT 0
);

INSERT INTO buku (kode_buku, judul, penulis, penerbit, tahun_terbit, stok) VALUES
('BK001', 'Pemrograman Dart Dasar', 'Budi Santoso', 'Informatika Press', 2024, 5),
('BK002', 'Basis Data MySQL', 'Siti Aminah', 'Pustaka Teknologi', 2023, 3);