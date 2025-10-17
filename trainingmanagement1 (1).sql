-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 02, 2024 at 11:43 PM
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
-- Database: `trainingmanagement1`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int(11) NOT NULL,
  `id_training` int(11) DEFAULT NULL,
  `id_test` varchar(255) DEFAULT NULL,
  `nip_pegawai` varchar(50) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `StatusTest_Done` tinyint(1) DEFAULT NULL,
  `jumlah_test` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id_absensi`, `id_training`, `id_test`, `nip_pegawai`, `tanggal`, `StatusTest_Done`, `jumlah_test`, `created_at`, `updated_at`) VALUES
(1, 1, '1', '1', '2023-01-02', 1, 3, '2024-07-09 14:36:44', '2024-07-09 14:36:44'),
(2, 2, '2', '2', '2023-02-02', 0, 2, '2024-07-09 14:36:44', '2024-07-09 14:36:44'),
(3, 3, '3', '3', '2023-03-02', 1, 1, '2024-07-09 14:36:44', '2024-07-09 14:36:44');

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
-- Table structure for table `generate_sertifikat`
--

CREATE TABLE `generate_sertifikat` (
  `id_sertifikat` int(11) NOT NULL,
  `id_absensi` int(11) DEFAULT NULL,
  `date_generate` datetime DEFAULT NULL,
  `no_sertifikat` varchar(50) DEFAULT NULL,
  `date_sertifikat` date DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `generate_sertifikat`
--

INSERT INTO `generate_sertifikat` (`id_sertifikat`, `id_absensi`, `date_generate`, `no_sertifikat`, `date_sertifikat`, `created_at`) VALUES
(1, 1, '2024-07-09 14:37:30', 'Sertifikat-001', '2023-01-03', '2024-07-09 14:37:30'),
(2, 2, '2024-07-09 14:37:30', 'Sertifikat-002', '2023-02-03', '2024-07-09 14:37:30'),
(3, 3, '2024-07-09 14:37:30', 'Sertifikat-003', '2023-03-03', '2024-07-09 14:37:30');

-- --------------------------------------------------------

--
-- Table structure for table `materi`
--

CREATE TABLE `materi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pelatihan_id` bigint(20) UNSIGNED NOT NULL,
  `judul_materi` varchar(255) NOT NULL,
  `nama_pemateri` varchar(255) NOT NULL,
  `jam` time NOT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `materi`
--

INSERT INTO `materi` (`id`, `pelatihan_id`, `judul_materi`, `nama_pemateri`, `jam`, `file`, `created_at`, `updated_at`) VALUES
(1, 1, 'Kepemimpinan', 'Purnama Anaking', '19:31:00', 'materi_files/zcKLXR0xRPDUAZuQFcoeqnJjqsdR2GkNi3rVuQd2.pdf', '2024-08-03 04:32:59', '2024-08-03 04:32:59'),
(2, 2, 'Web Development', 'Purnama Anaking', '20:45:00', 'materi_files/eNwsnfWniuKgJz4BJSPJZ0klbXjEJCD1pUlp7MWE.pdf', '2024-08-03 04:40:01', '2024-08-03 04:40:01');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_07_23_042122_pegawai', 2),
(6, '2024_07_23_060700_materi', 2),
(7, '2024_07_25_024657_test', 2),
(8, '2024_07_31_154354_create_pelatihan_table', 3),
(9, '2024_07_31_175808_create_pelatihan_table', 4),
(10, '2024_08_01_164655_create_materi_table', 5),
(11, '2024_08_01_174511_create_materi_table', 6),
(12, '2024_08_02_162157_create_materi_table', 7),
(13, '2024_08_02_165114_create_materi_table', 8),
(14, '2024_08_02_173602_create_pelatihan_table', 9),
(15, '2024_08_02_175800_create_pelatihan_table', 10),
(16, '2024_08_02_182124_create_materi_table', 11),
(17, '2024_08_02_182352_create_materi_table', 12),
(18, '2024_08_02_212637_create_materi_table', 13),
(19, '2024_08_02_212617_create_pelatihan_table', 14);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nip_pegawai` varchar(255) NOT NULL,
  `nama_pegawai` varchar(255) NOT NULL,
  `jabatan_pegawai` varchar(255) NOT NULL,
  `unit_kerja` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id`, `nip_pegawai`, `nama_pegawai`, `jabatan_pegawai`, `unit_kerja`, `created_at`, `updated_at`) VALUES
(1, '12345678', 'puput', 'Back End developer', 'SUB A', NULL, '2024-07-31 01:16:19'),
(2, '987654321', 'dita', 'UI/UX', 'SUB B', NULL, NULL),
(8, '76889780043', 'puput', 'web developer', 'sub c', '2024-07-31 00:28:44', '2024-07-31 00:28:44'),
(9, '654900008765', 'anisha', 'sekretaris', 'kesekretariatan', '2024-07-31 00:33:12', '2024-07-31 00:33:12'),
(11, '2567448988', 'fufut', 'back end developer', 'sub A', '2024-07-31 23:52:44', '2024-07-31 23:52:44');

-- --------------------------------------------------------

--
-- Table structure for table `pelatihan`
--

CREATE TABLE `pelatihan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_materi` varchar(255) NOT NULL,
  `judul_training` varchar(255) NOT NULL,
  `tanggal_training` date NOT NULL,
  `jenis_training` varchar(255) NOT NULL,
  `tempat_training` varchar(255) NOT NULL,
  `pelaksanaan_training` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelatihan`
--

INSERT INTO `pelatihan` (`id`, `id_materi`, `judul_training`, `tanggal_training`, `jenis_training`, `tempat_training`, `pelaksanaan_training`, `created_at`, `updated_at`) VALUES
(1, '1', 'Leadership', '2024-08-02', 'Boothcamp', 'Mojokerto', 'Hybrid', '2024-08-03 04:33:36', '2024-08-03 04:33:36'),
(2, '2', 'Web Development', '2024-08-05', 'Pre-Test', 'Zoom', 'Daring', '2024-08-03 04:39:38', '2024-08-03 04:39:38');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `question`
--

CREATE TABLE `question` (
  `id_question` int(11) NOT NULL,
  `id_test` varchar(255) DEFAULT NULL,
  `question` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `question`
--

INSERT INTO `question` (`id_question`, `id_test`, `question`, `created_at`, `updated_at`) VALUES
(1, '1', 'Pertanyaan 1 untuk Test 1', '2024-07-09 14:36:57', '2024-07-09 14:36:57'),
(2, '1', 'Pertanyaan 2 untuk Test 1', '2024-07-09 14:36:57', '2024-07-09 14:36:57'),
(3, '2', 'Pertanyaan 1 untuk Test 2', '2024-07-09 14:36:57', '2024-07-09 14:36:57'),
(4, '3', 'Pertanyaan 1 untuk Test 3', '2024-07-09 14:36:57', '2024-07-09 14:36:57');

-- --------------------------------------------------------

--
-- Table structure for table `respons`
--

CREATE TABLE `respons` (
  `id_respons` int(11) NOT NULL,
  `id_test` varchar(255) DEFAULT NULL,
  `id_question` int(11) DEFAULT NULL,
  `respons_answer` tinyint(4) DEFAULT NULL CHECK (`respons_answer` between 1 and 5),
  `date_start` datetime DEFAULT NULL,
  `date_end` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `respons`
--

INSERT INTO `respons` (`id_respons`, `id_test`, `id_question`, `respons_answer`, `date_start`, `date_end`, `created_at`, `updated_at`) VALUES
(1, '1', 1, 3, '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08'),
(2, '1', 2, 4, '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08'),
(3, '2', 3, 5, '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08'),
(4, '3', 4, 2, '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08', '2024-07-09 14:37:08');

-- --------------------------------------------------------

--
-- Table structure for table `test`
--

CREATE TABLE `test` (
  `id_test` varchar(255) NOT NULL,
  `jenis_test` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `id_training` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test`
--

INSERT INTO `test` (`id_test`, `jenis_test`, `created_at`, `updated_at`, `id_training`, `id`) VALUES
('1', 'Test 1', '2024-07-09 14:36:32', '2024-07-09 14:36:32', 1, 1),
('2', 'Test 2', '2024-07-09 14:36:32', '2024-07-09 14:36:32', 1, 2),
('3', 'Test 3', '2024-07-09 14:36:32', '2024-07-09 14:36:32', 1, 3),
('T004', 'Knowledge Test', '2024-07-28 21:15:17', '2024-07-28 21:15:17', 2, 4),
('T005', 'Introduce Test', '2024-07-28 21:15:17', '2024-07-28 21:15:17', 2, 5),
('T006', 'Practical Test', '2024-07-28 21:15:17', '2024-07-28 21:15:17', 2, 6),
('T007', 'Final Assessment', '2024-07-28 21:15:17', '2024-07-28 21:15:17', 2, 7);

-- --------------------------------------------------------

--
-- Stand-in structure for view `test_view`
-- (See below for the actual view)
--
CREATE TABLE `test_view` (
`id_test` varchar(255)
,`jenis_test` varchar(100)
);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'user', 'user@gmail.com', NULL, '$2y$10$f6KRI3nE5sbn0oP.SbJjT.XsqjINUN1aOJqoW1siU2xnDj3TH0ok2', NULL, '2024-07-23 00:58:22', '2024-07-23 00:58:22'),
(2, 'puput', 'puput@gmail.com', NULL, '$2y$10$CP94z2Erx7hd2CoQ59I15etLIW0zzpkJgpK5xty2v3HcvVwhEHlPi', NULL, '2024-07-30 23:29:15', '2024-07-30 23:29:15');

-- --------------------------------------------------------

--
-- Structure for view `test_view`
--
DROP TABLE IF EXISTS `test_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `test_view`  AS SELECT `test`.`id_test` AS `id_test`, `test`.`jenis_test` AS `jenis_test` FROM `test` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_training` (`id_training`),
  ADD KEY `id_test` (`id_test`),
  ADD KEY `nip_pegawai` (`nip_pegawai`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `generate_sertifikat`
--
ALTER TABLE `generate_sertifikat`
  ADD PRIMARY KEY (`id_sertifikat`),
  ADD KEY `id_absensi` (`id_absensi`);

--
-- Indexes for table `materi`
--
ALTER TABLE `materi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pegawai_nip_pegawai_unique` (`nip_pegawai`);

--
-- Indexes for table `pelatihan`
--
ALTER TABLE `pelatihan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `question`
--
ALTER TABLE `question`
  ADD PRIMARY KEY (`id_question`),
  ADD KEY `id_test` (`id_test`);

--
-- Indexes for table `respons`
--
ALTER TABLE `respons`
  ADD PRIMARY KEY (`id_respons`),
  ADD KEY `id_test` (`id_test`),
  ADD KEY `id_question` (`id_question`);

--
-- Indexes for table `test`
--
ALTER TABLE `test`
  ADD PRIMARY KEY (`id_test`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `materi`
--
ALTER TABLE `materi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pelatihan`
--
ALTER TABLE `pelatihan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `test`
--
ALTER TABLE `test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_training`) REFERENCES `training` (`id_training`),
  ADD CONSTRAINT `absensi_ibfk_2` FOREIGN KEY (`id_test`) REFERENCES `test` (`id_test`);

--
-- Constraints for table `generate_sertifikat`
--
ALTER TABLE `generate_sertifikat`
  ADD CONSTRAINT `generate_sertifikat_ibfk_1` FOREIGN KEY (`id_absensi`) REFERENCES `absensi` (`id_absensi`);

--
-- Constraints for table `question`
--
ALTER TABLE `question`
  ADD CONSTRAINT `question_ibfk_1` FOREIGN KEY (`id_test`) REFERENCES `test` (`id_test`);

--
-- Constraints for table `respons`
--
ALTER TABLE `respons`
  ADD CONSTRAINT `respons_ibfk_1` FOREIGN KEY (`id_test`) REFERENCES `test` (`id_test`),
  ADD CONSTRAINT `respons_ibfk_2` FOREIGN KEY (`id_question`) REFERENCES `question` (`id_question`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
