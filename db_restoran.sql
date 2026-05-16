-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 16, 2026 at 04:03 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_restoran`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `harga_satuan` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id`, `pesanan_id`, `produk_id`, `quantity`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 4, 1, 20000.00, 20000.00),
(2, 2, 3, 1, 20000.00, 20000.00),
(3, 3, 3, 1, 20000.00, 20000.00),
(4, 4, 2, 1, 22000.00, 22000.00),
(5, 5, 2, 1, 22000.00, 22000.00),
(6, 6, 2, 1, 22000.00, 22000.00),
(7, 7, 2, 1, 22000.00, 22000.00),
(8, 8, 4, 1, 20000.00, 20000.00),
(9, 9, 2, 1, 22000.00, 22000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`) VALUES
(1, 'Makanan'),
(2, 'Minuman'),
(3, 'Kue & Roti');

-- --------------------------------------------------------

--
-- Table structure for table `meja`
--

CREATE TABLE `meja` (
  `id` int(11) NOT NULL,
  `nomor_meja` char(10) NOT NULL,
  `pengguna_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meja`
--

INSERT INTO `meja` (`id`, `nomor_meja`, `pengguna_id`) VALUES
(1, '1', NULL),
(2, '2', NULL),
(3, '3', NULL),
(4, '4', NULL),
(5, '5', NULL),
(6, '6', NULL),
(7, '7', NULL),
(8, '8', NULL),
(9, '9', NULL),
(10, '10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `nama_pengguna` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('pelanggan','admin','kasir') NOT NULL DEFAULT 'pelanggan',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id`, `nama_pengguna`, `password`, `role`, `created_at`) VALUES
(4, 'admin', '$2b$10$r0SjrBXocJKKCa18oNrcQOkUavtkAJpf8OLsJZMB9Rdzp917d7f.q', 'admin', '2026-05-06 07:15:12');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` int(11) NOT NULL,
  `nomor_pesanan` varchar(20) NOT NULL,
  `total_harga` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('menunggu','siap','menunggu_kasir','selesai','batal') NOT NULL DEFAULT 'menunggu',
  `catatan` text DEFAULT NULL,
  `meja_id` int(11) NOT NULL,
  `pengguna_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id`, `nomor_pesanan`, `total_harga`, `status`, `catatan`, `meja_id`, `pengguna_id`, `created_at`, `updated_at`) VALUES
(1, 'ORD-20260506-4402', 20000.00, 'menunggu', 'sadasd', 1, NULL, '2026-05-06 07:21:10', '2026-05-06 07:21:10'),
(2, 'ORD-20260506-3630', 20000.00, 'batal', 'sadads', 1, NULL, '2026-05-06 12:05:42', '2026-05-09 23:30:46'),
(3, 'ORD-20260509-5133', 20000.00, 'selesai', 'bhjghjgjg', 10, NULL, '2026-05-09 23:28:17', '2026-05-09 23:30:42'),
(4, 'ORD-20260511-2172', 22000.00, 'menunggu', NULL, 1, NULL, '2026-05-11 02:51:42', '2026-05-11 02:51:42'),
(5, 'ORD-20260511-1207', 22000.00, 'menunggu', NULL, 1, NULL, '2026-05-11 02:54:46', '2026-05-11 02:54:46'),
(6, 'ORD-20260511-2512', 22000.00, 'menunggu', 'dsadsa', 1, NULL, '2026-05-11 03:02:03', '2026-05-11 03:02:03'),
(7, 'ORD-20260511-7086', 22000.00, 'menunggu', NULL, 1, NULL, '2026-05-11 03:07:24', '2026-05-11 03:07:24'),
(8, 'ORD-20260511-8925', 20000.00, 'menunggu', NULL, 5, NULL, '2026-05-11 09:24:24', '2026-05-11 09:24:24'),
(9, 'ORD-20260511-2833', 22000.00, 'selesai', NULL, 5, NULL, '2026-05-11 09:25:10', '2026-05-11 09:26:34');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id` int(11) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `gambar_produk` varchar(255) DEFAULT NULL,
  `harga_produk` decimal(10,2) NOT NULL,
  `harga_modal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `deskripsi_produk` text DEFAULT NULL,
  `status_produk` enum('tersedia','kosong') NOT NULL DEFAULT 'tersedia',
  `kategori_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id`, `nama_produk`, `gambar_produk`, `harga_produk`, `harga_modal`, `deskripsi_produk`, `status_produk`, `kategori_id`) VALUES
(2, 'Ayam Lalapan', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371290/ayamLalapan_mv6niq.jpg', 22000.00, 11000.00, 'Ayam lalapan segar dengan sambal khas', 'tersedia', 1),
(3, 'Soto Ayam', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371472/sotoAyam_fa8iqy.jpg', 20000.00, 10000.00, 'Soto ayam kuah bening yang menyegarkan', 'tersedia', 1),
(4, 'Nasi Goreng Kampung', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371470/nasiGoreng_gwcz6u.jpg', 20000.00, 10000.00, 'Nasi goreng kampung dengan cita rasa tradisional', 'tersedia', 1),
(5, 'Mie Pangsit', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371469/miePangsit_i6jtmx.jpg', 20000.00, 10000.00, 'Mie pangsit dengan kuah kaldu yang gurih', 'tersedia', 1),
(6, 'Jus Jeruk', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371468/jusJeruk_rwgtxq.jpg', 15000.00, 7000.00, 'Jus jeruk peras segar', 'tersedia', 2),
(7, 'Cendol', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371468/cendol_assmxl.jpg', 15000.00, 7000.00, 'Cendol segar dengan santan dan gula merah', 'tersedia', 2),
(8, 'Teripang', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371469/kueTeripang_mgr8al.jpg', 20000.00, 10000.00, 'Kue teripang khas tradisional', 'tersedia', 3),
(9, 'Lumpur Labu', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371469/kueLumpur_cz6klm.jpg', 3000.00, 1500.00, 'Kue lumpur labu yang lembut dan manis', 'tersedia', 3),
(10, 'Roti Keju', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371471/rotiKeju_wfo00a.jpg', 5000.00, 2500.00, 'Roti keju lembut dengan topping keju melimpah', 'tersedia', 3),
(11, 'Roti Coklat', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371470/rotiCoklat_qgyqpl.jpg', 5000.00, 2500.00, 'Roti coklat lembut dengan topping coklat', 'tersedia', 3),
(12, 'Roti Pisang', 'https://res.cloudinary.com/drp1dgzyq/image/upload/v1778371471/rotiPisang_zfb6qz.jpg', 5000.00, 2500.00, 'Roti pisang lembut dengan isian pisang', 'tersedia', 3);

-- --------------------------------------------------------

--
-- Table structure for table `profit`
--

CREATE TABLE `profit` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) NOT NULL,
  `total_penjualan` decimal(10,2) NOT NULL,
  `total_modal` decimal(10,2) NOT NULL,
  `keuntungan_bersih` decimal(10,2) GENERATED ALWAYS AS (`total_penjualan` - `total_modal`) STORED,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profit`
--

INSERT INTO `profit` (`id`, `pesanan_id`, `total_penjualan`, `total_modal`, `tanggal`) VALUES
(1, 3, 20000.00, 10000.00, '2026-05-10'),
(2, 9, 22000.00, 11000.00, '2026-05-11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pesanan_id` (`pesanan_id`),
  ADD KEY `produk_id` (`produk_id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meja`
--
ALTER TABLE `meja`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_meja` (`nomor_meja`),
  ADD KEY `pengguna_id` (`pengguna_id`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_pesanan` (`nomor_pesanan`),
  ADD KEY `meja_id` (`meja_id`),
  ADD KEY `pengguna_id` (`pengguna_id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `profit`
--
ALTER TABLE `profit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pesanan_id` (`pesanan_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `meja`
--
ALTER TABLE `meja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `profit`
--
ALTER TABLE `profit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `detail_pesanan_ibfk_1` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_pesanan_ibfk_2` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`);

--
-- Constraints for table `meja`
--
ALTER TABLE `meja`
  ADD CONSTRAINT `meja_ibfk_1` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`meja_id`) REFERENCES `meja` (`id`),
  ADD CONSTRAINT `pesanan_ibfk_2` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `profit`
--
ALTER TABLE `profit`
  ADD CONSTRAINT `profit_ibfk_1` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
