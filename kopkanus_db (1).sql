-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 21, 2025 at 04:42 AM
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
-- Database: `kopkanus_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_06_162155_create_profiles_table', 1),
(5, '2025_08_06_162204_create_products_table', 1),
(6, '2025_08_06_162210_create_stock_in_transactions_table', 1),
(7, '2025_08_06_162215_create_stock_out_transactions_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`) VALUES
('muhammadriosofiella@gmail.com', '$2y$12$TObsDB2ND1eENATinNu6Ueqh67Bx4UNeNf9pUA2VputMGcfthKDDu', '2025-08-08 05:44:18');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `kode_sku` varchar(50) NOT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga_beli` decimal(10,2) NOT NULL,
  `harga_jual` decimal(10,2) NOT NULL,
  `stok_saat_ini` int(11) NOT NULL DEFAULT 0,
  `stok_minimum` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `nama_barang`, `kode_sku`, `kategori`, `harga_beli`, `harga_jual`, `stok_saat_ini`, `stok_minimum`, `created_at`, `updated_at`) VALUES
(1, 'Beras Merah 5kg', 'B001', 'Pokok', 28000.00, 65000.00, 81, 10, '2025-08-06 17:21:11', '2025-08-11 04:25:02'),
(3, 'Minyak Goreng Sawit 2L', 'M003', 'Pokok', 112000.00, 35000.00, 81, 15, '2025-08-06 17:21:11', '2025-08-11 10:00:17'),
(4, 'Gula Aren Asli 1kg', 'G004', 'Pokok', 2400.00, 25000.00, 715, 10, '2025-08-06 17:21:11', '2025-08-11 11:11:10'),
(5, 'Tepung Terigu Serbaguna 1kg', 'T005', 'Pokok', 11875.00, 13000.00, 336, 30, '2025-08-06 17:21:11', '2025-08-11 12:13:05'),
(6, 'Garam Meja Beryodium 500g', 'G006', 'Pokok', 5000.00, 6000.00, 294, 40, '2025-08-06 17:21:11', '2025-08-11 12:08:39'),
(7, 'Kopi Bubuk Murni 250g', 'K007', 'Pokok', 18000.00, 20000.00, 89, 10, '2025-08-06 17:21:11', '2025-08-11 11:11:31'),
(8, 'Susu UHT Cokelat 1L', 'S008', 'Pokok', 5416.67, 18000.00, 140, 25, '2025-08-06 17:21:11', '2025-08-11 10:27:08'),
(9, 'Kentang Dieng 1kg', 'K009', 'Pokok', 15000.00, 17000.00, 110, 15, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(10, 'Bawang Merah Brebes 500g', 'B010', 'Pokok', 20000.00, 22000.00, 120, 20, '2025-08-06 17:21:11', '2025-08-11 10:35:00'),
(11, 'Mie Instan Rasa Soto', 'M011', 'Sekunder', 2650.00, 4000.00, 600, 50, '2025-08-06 17:21:11', '2025-08-11 10:01:17'),
(12, 'Sarden Kaleng 155g', 'S012', 'Sekunder', 10000.00, 12000.00, 250, 30, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(13, 'Kecap Manis Botol 600ml', 'K013', 'Sekunder', 18000.00, 20000.00, 180, 25, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(14, 'Saos Sambal Botol 340ml', 'S014', 'Sekunder', 12000.00, 14000.00, 220, 25, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(15, 'Kerupuk Udang 250g', 'K015', 'Sekunder', 15000.00, 17000.00, 160, 20, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(16, 'Teh Celup Kotak Isi 25', 'T016', 'Sekunder', 8000.00, 9500.00, 300, 35, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(17, 'Biskuit Marie 250g', 'B017', 'Sekunder', 11000.00, 12500.00, 210, 30, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(18, 'Sereal Gandum 250g', 'S018', 'Sekunder', 25000.00, 28000.00, 100, 15, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(19, 'Pasta Gigi Anak 50g', 'P019', 'Sekunder', 7000.00, 8500.00, 400, 50, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(20, 'Sabun Mandi Batang', 'S020', 'Sekunder', 4000.00, 5000.00, 350, 40, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(21, 'Sabun Cuci Piring 800ml', 'S021', 'Primer', 15000.00, 17000.00, 130, 20, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(22, 'Deterjen Bubuk 1kg', 'D022', 'Primer', 20000.00, 22000.00, 180, 25, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(23, 'Pembersih Lantai 800ml', 'P023', 'Primer', 14000.00, 16000.00, 110, 15, '2025-08-06 17:21:11', '2025-08-11 04:25:10'),
(24, 'Tisu Dapur Gulung', 'T024', 'Primer', 18000.00, 20000.00, 200, 30, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(25, 'Pembersih Kaca', 'P025', 'Primer', 3400.00, 14000.00, 150, 10, '2025-08-06 17:21:11', '2025-08-11 06:05:05'),
(26, 'Kapas Kecantikan', 'K026', 'Primer', 8000.00, 9500.00, 250, 30, '2025-08-06 17:21:11', '2025-08-06 10:37:13'),
(27, 'Sikat Gigi Dewasa', 'S027', 'Primer', 6000.00, 7500.00, 300, 40, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(28, 'Pasta Gigi Pencerah 120g', 'P028', 'Primer', 15000.00, 17000.00, 170, 20, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(29, 'Shampo Anti Ketombe', 'S029', 'Primer', 20000.00, 32000.00, 164, 25, '2025-08-06 17:21:11', '2025-08-11 11:40:43'),
(30, 'Conditioner Pelembut', 'C030', 'Primer', 26000.00, 30000.00, 150, 25, '2025-08-06 17:21:11', '2025-08-06 17:21:11'),
(32, 'mie goreng', '1933', 'pokok', 2650.00, 2000.00, 196, 100, '2025-08-07 04:49:15', '2025-08-11 10:53:10'),
(38, 'aneka kue putri', '5011', 'titipan', 1750.00, 120000.00, 130, 50, '2025-08-09 16:40:18', '2025-08-11 08:51:38'),
(39, 'aneka kue putri/risol', '5012', 'titipan', 100000.00, 120000.00, 100000, 50, '2025-08-09 16:47:16', '2025-08-10 01:27:24'),
(40, 'aneka kue putri/nugget', '5013', 'titipan', 50000.00, 60000.00, 0, 100, '2025-08-10 01:11:43', '2025-08-10 06:36:32'),
(41, 'abc', 'abc001', 'pokok', 6000.00, 12000.00, 25, 100, '2025-08-10 05:34:20', '2025-08-11 05:43:39'),
(42, 'aspro', 'aspro123', 'rokok', 17000.00, 30.00, 20, 20, '2025-08-11 05:45:14', '2025-08-11 05:49:01'),
(43, 'garpit', 'garpi123', 'rokok', 25000.00, 30.00, 20, 115, '2025-08-11 06:00:16', '2025-08-11 06:01:16'),
(44, 'autan', 'aut12', 'titipan', 12000.00, 123.00, 31, 32, '2025-08-11 06:07:36', '2025-08-11 07:17:18'),
(49, 'nabati', 'enb', 'makanan', 2500.00, 0.00, 0, 20, '2025-08-11 07:24:44', '2025-08-11 08:36:34'),
(50, 'teh pucuk', 'nb', 'makanan', 2208.33, 0.00, 1200, 20, '2025-08-11 07:27:02', '2025-08-11 08:40:24'),
(51, 'kopi', 'fgh', 'makanan', 2000.00, 0.00, 500, 20, '2025-08-11 07:42:45', '2025-08-11 07:44:31'),
(52, 'aspro1', 'aspro1', 'rokik1', 29166.67, 0.00, 1080, 50, '2025-08-11 08:17:28', '2025-08-11 09:14:57'),
(53, 'fanta', 'aft', 'rokik1', 20000.00, 0.00, 60, 50, '2025-08-11 09:26:59', '2025-08-11 09:54:19'),
(54, 'mie rendang', 'mie01', 'makanan', 2675.00, 3000.00, 1600, 100, '2025-08-11 10:06:03', '2025-08-11 10:06:56'),
(55, 'RISOL', '112', 'MAKANAN', 2187.50, 3000.00, 40, 10, '2025-08-11 10:10:15', '2025-08-11 10:26:48'),
(56, 'STT', 'SD', 'S', 3000.00, 5000.00, 100, 90, '2025-08-11 10:40:38', '2025-08-11 10:40:38');

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `departemen` varchar(50) DEFAULT NULL,
  `nomor_telepon` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`id`, `user_id`, `nama_lengkap`, `departemen`, `nomor_telepon`, `created_at`, `updated_at`) VALUES
(1, 1, 'Admin Kopkanus', 'Manajemen', '081234567890', '2025-08-06 10:12:06', '2025-08-06 10:12:06'),
(2, 2, 'Staf Gudang Kopkanus', 'Gudang', '089876543210', '2025-08-06 10:12:06', '2025-08-06 10:12:06');

-- --------------------------------------------------------

--
-- Table structure for table `stock_in_transactions`
--

CREATE TABLE `stock_in_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `jumlah_kemasan` int(11) NOT NULL,
  `harga_per_kemasan` decimal(10,2) NOT NULL,
  `isi_per_kemasan` int(11) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `supplier` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_in_transactions`
--

INSERT INTO `stock_in_transactions` (`id`, `product_id`, `jumlah_kemasan`, `harga_per_kemasan`, `isi_per_kemasan`, `tanggal_masuk`, `supplier`, `created_at`, `updated_at`) VALUES
(29, 48, 20, 200000.00, 20, '2025-08-11', 'ss', '2025-08-11 07:23:19', '2025-08-11 07:23:19'),
(32, 51, 5, 200000.00, 100, '2025-08-11', 'pt indofood cbp', '2025-08-11 07:44:31', '2025-08-11 07:44:31'),
(39, 50, 50, 53000.00, 24, '2025-08-11', 'sd', '2025-08-11 08:40:24', '2025-08-11 08:40:24'),
(42, 38, 5, 35000.00, 20, '2025-08-11', 'putri', '2025-08-11 08:51:38', '2025-08-11 08:51:38'),
(47, 52, 90, 350000.00, 12, '2025-08-11', 'dfg', '2025-08-11 09:14:57', '2025-08-11 09:14:57'),
(54, 32, 1, 106000.00, 40, '2025-08-11', 'pt baja', '2025-08-11 09:44:43', '2025-08-11 09:44:43'),
(56, 53, 5, 240000.00, 12, '2025-08-11', 'dfg', '2025-08-11 09:54:19', '2025-08-11 09:54:19'),
(57, 5, 15, 95000.00, 8, '2025-08-11', 'putri', '2025-08-11 09:56:48', '2025-08-11 09:56:48'),
(58, 3, 1, 112000.00, 1, '2025-08-11', 'pt indofood cbp', '2025-08-11 10:00:17', '2025-08-11 10:00:17'),
(59, 11, 5, 106000.00, 40, '2025-08-12', 'indoofood', '2025-08-11 10:01:17', '2025-08-11 10:01:17'),
(60, 54, 40, 107000.00, 40, '2025-08-11', 'pt indofood cbp', '2025-08-11 10:06:56', '2025-08-11 10:06:56'),
(64, 55, 5, 17500.00, 8, '2025-08-12', 'PERSONALIA', '2025-08-11 10:26:48', '2025-08-11 10:26:48'),
(65, 29, 4, 120000.00, 6, '2025-08-12', 'dfg', '2025-08-11 11:40:43', '2025-08-11 11:40:43');

-- --------------------------------------------------------

--
-- Table structure for table `stock_out_transactions`
--

CREATE TABLE `stock_out_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_harga` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tanggal_keluar` date NOT NULL,
  `tujuan_keluar` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_out_transactions`
--

INSERT INTO `stock_out_transactions` (`id`, `product_id`, `jumlah`, `harga_satuan`, `total_harga`, `tanggal_keluar`, `tujuan_keluar`, `created_at`, `updated_at`) VALUES
(14, 6, 1, 0.02, 0.02, '2025-08-09', 'SAD', '2025-08-11 12:08:39', '2025-08-11 12:08:39'),
(15, 5, 1, 13000.00, 13000.00, '2025-08-11', 'koperasi', '2025-08-11 12:13:05', '2025-08-11 12:13:05');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','staf_gudang') NOT NULL DEFAULT 'staf_gudang',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'adminkopkanus', 'muhammadriosofiella@gmail.com', '$2y$12$YGVY.Q4duiQrx9hiikzkHeVvUYq/N4/zuwgkcFoJc1jRZg5DprRjW', 'admin', NULL, '2025-08-06 10:12:05', '2025-08-06 10:12:05'),
(2, 'stafkopkanus', 'muhammadriosofillaputra@gmail.com', '$2y$12$hCnHo9ldJsGjOY2Y6I7l2eqrZElNCX/NCqifBGB0/6x.Y2EfRo/tq', 'staf_gudang', NULL, '2025-08-06 10:12:06', '2025-08-06 10:12:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`),
  ADD KEY `password_resets_token_index` (`token`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_kode_sku_unique` (`kode_sku`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `stock_in_transactions`
--
ALTER TABLE `stock_in_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_out_transactions`
--
ALTER TABLE `stock_out_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_out_transactions_product_id_foreign` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stock_in_transactions`
--
ALTER TABLE `stock_in_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `stock_out_transactions`
--
ALTER TABLE `stock_out_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_out_transactions`
--
ALTER TABLE `stock_out_transactions`
  ADD CONSTRAINT `stock_out_transactions_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
