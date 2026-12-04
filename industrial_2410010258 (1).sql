-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 04, 2026 at 04:48 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `industrial_2410010258`
--

-- --------------------------------------------------------

--
-- Table structure for table `buyer`
--

CREATE TABLE `buyer` (
  `supplier` varchar(100) NOT NULL,
  `keterangan_supplier` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_barang`
--

CREATE TABLE `tabel_barang` (
  `kode_barang` int NOT NULL,
  `nama_barang` text NOT NULL,
  `spesifikasi1` text NOT NULL,
  `spesifikasi2` text NOT NULL,
  `satuan` text NOT NULL,
  `jenis_barang` text NOT NULL,
  `stok_minimum` int NOT NULL,
  `stok` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_barang_keluar`
--

CREATE TABLE `tabel_barang_keluar` (
  `nomor_permintaan` varchar(11) NOT NULL,
  `NIK` varchar(5) NOT NULL,
  `kode_organisasi` int NOT NULL,
  `id_user` int NOT NULL,
  `tanggal_keluar` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_barang_masuk`
--

CREATE TABLE `tabel_barang_masuk` (
  `po/sp` varchar(11) NOT NULL,
  `id_user` int NOT NULL,
  `supplier` varchar(100) NOT NULL,
  `surat_perjanjian` text NOT NULL,
  `tanggal_masuk` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_detail_barang_keluar`
--

CREATE TABLE `tabel_detail_barang_keluar` (
  `nomor_permintaan` int NOT NULL,
  `kode_barang` int NOT NULL,
  `jumlah_keluar` int NOT NULL,
  `keterangan_keluar` text NOT NULL,
  `jumlah_permintaan` int NOT NULL,
  `permintaan_keluar` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_detail_barang_masuk`
--

CREATE TABLE `tabel_detail_barang_masuk` (
  `po/sp` int NOT NULL,
  `kode_barang` varchar(6) NOT NULL,
  `jumlah_masuk` int NOT NULL,
  `keterangan_masuk` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_karyawan`
--

CREATE TABLE `tabel_karyawan` (
  `NIK` varchar(5) NOT NULL,
  `kode_organisasi` int NOT NULL,
  `nama_karyawan` text NOT NULL,
  `jenis_kelamin` text NOT NULL,
  `keterangan_karyawan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_organisasi`
--

CREATE TABLE `tabel_organisasi` (
  `kode_organisasi` int NOT NULL,
  `divisi` text NOT NULL,
  `nama_organisasi` text NOT NULL,
  `no_telephone` int NOT NULL,
  `keterangan_organisasi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tabel_user`
--

CREATE TABLE `tabel_user` (
  `id_user` int NOT NULL,
  `password` text NOT NULL,
  `keterangan_user` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tabel_user`
--

INSERT INTO `tabel_user` (`id_user`, `password`, `keterangan_user`) VALUES
(1, 'admin123', 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buyer`
--
ALTER TABLE `buyer`
  ADD PRIMARY KEY (`supplier`);

--
-- Indexes for table `tabel_barang`
--
ALTER TABLE `tabel_barang`
  ADD PRIMARY KEY (`kode_barang`);

--
-- Indexes for table `tabel_barang_keluar`
--
ALTER TABLE `tabel_barang_keluar`
  ADD PRIMARY KEY (`nomor_permintaan`),
  ADD KEY `NIK` (`NIK`),
  ADD KEY `kode_organisasi` (`kode_organisasi`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `tabel_barang_masuk`
--
ALTER TABLE `tabel_barang_masuk`
  ADD PRIMARY KEY (`po/sp`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `supplier` (`supplier`);

--
-- Indexes for table `tabel_detail_barang_keluar`
--
ALTER TABLE `tabel_detail_barang_keluar`
  ADD PRIMARY KEY (`nomor_permintaan`),
  ADD UNIQUE KEY `kode_barang` (`kode_barang`),
  ADD UNIQUE KEY `jumlah_keluar` (`jumlah_keluar`);

--
-- Indexes for table `tabel_detail_barang_masuk`
--
ALTER TABLE `tabel_detail_barang_masuk`
  ADD PRIMARY KEY (`po/sp`),
  ADD KEY `kode_barang` (`kode_barang`),
  ADD KEY `jumlah_masuk` (`jumlah_masuk`);

--
-- Indexes for table `tabel_karyawan`
--
ALTER TABLE `tabel_karyawan`
  ADD PRIMARY KEY (`NIK`),
  ADD KEY `kode_organisasi` (`kode_organisasi`);

--
-- Indexes for table `tabel_organisasi`
--
ALTER TABLE `tabel_organisasi`
  ADD PRIMARY KEY (`kode_organisasi`);

--
-- Indexes for table `tabel_user`
--
ALTER TABLE `tabel_user`
  ADD PRIMARY KEY (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
