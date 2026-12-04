-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Des 2026 pada 11.41
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_pratikum`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `matakuliah`
--

CREATE TABLE `matakuliah` (
  `kode_mk` varchar(10) NOT NULL,
  `nama_mk` varchar(100) NOT NULL,
  `sks` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `jenis` enum('wajib','pilihan') NOT NULL,
  `dosen_pengampu` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `matakuliah`
--

INSERT INTO `matakuliah` (`kode_mk`, `nama_mk`, `sks`, `semester`, `jenis`, `dosen_pengampu`) VALUES
('IF101', 'Algoritma Pemrograman', 3, 1, 'wajib', 'Budi Santoso'),
('IF102', 'Matematika Diskrit', 3, 1, 'wajib', 'Andi Wijaya'),
('IF201', 'Basis Data', 3, 2, 'wajib', 'Siti Aminah'),
('IF202', 'Pemrograman Web', 3, 2, 'wajib', 'Rudi Hartono'),
('IF301', 'Kecerdasan Buatan', 3, 3, 'pilihan', 'Dewi Lestari'),
('IF302', 'Jaringan Komputer', 3, 3, 'wajib', 'Agus Setiawan'),
('IF303', 'Multimedia', 2, 3, 'pilihan', 'Rina Putri'),
('IF304', 'Sistem Operasi', 3, 3, 'wajib', 'Dedi Kurniawan');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`kode_mk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
