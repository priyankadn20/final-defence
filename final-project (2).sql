-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 04, 2026 at 10:20 AM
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
-- Database: `final-project`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `subject`, `message`) VALUES
(1, 'preyanka', 'preyanka@gmail.com', 'amijani na', 'ami jani na');

-- --------------------------------------------------------

--
-- Table structure for table `histry`
--

CREATE TABLE `histry` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `caption` text DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `histry`
--

INSERT INTO `histry` (`id`, `user_id`, `filename`, `caption`, `created_at`) VALUES
(1, 1, '8025.jpg', 'একজন মেয়ে তাকিয়ে আছে', '2026-01-16 18:50:59'),
(2, 1, '8025.jpg', 'একজন মেয়ে তাকিয়ে আছে', '2026-01-16 19:55:15'),
(23, 4, 'download_-_Copy_2_-_Copy.jpeg', 'একটি মেয়ে আছে', '2026-02-04 12:55:59'),
(24, 4, 'download_-_Copy_2_-_Copy.jpeg', 'একটি মেয়ে আছে', '2026-02-04 13:02:15'),
(25, 4, 'imageDATA.png', 'কিছু মানুষ আছে', '2026-02-04 13:03:08'),
(26, 4, 'imageDATA.png', 'কিছু মানুষ আছে', '2026-02-04 13:03:08'),
(27, 4, '1005.jpg', 'একটি আটোরিক্সা', '2026-02-04 13:49:13'),
(31, 5, '1004.jpg', 'একজন পুরুষ ও একজন নারী দাড়িয়ে আছে', '2026-02-04 13:59:30');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `theme` varchar(50) DEFAULT 'system',
  `accent_color` varchar(50) DEFAULT 'purple',
  `language` varchar(5) DEFAULT 'bn'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `fullname`, `email`, `password`, `mobile`, `dob`, `profile_image`, `theme`, `accent_color`, `language`) VALUES
(1, 'preyanka', 'preyanka@gmail.com', 'scrypt:32768:8:1$o8AdTY9Dr7GPC5np$0b8a38f7ca78b065c331f11e2542e1d00cca2f48dc8615fd5f97a61eb618ba210bb07c02e9c60203632e6a39faba4f6f451468e38d266a1603960574b5307ac7', '01753669221', '2026-01-22', 'profiles/1_8025.jpg', 'light', 'yellow', 'en'),
(2, 'preyanka', 'preynak@gmail.com', 'scrypt:32768:8:1$MbrFoyijfZCLZYH5$b2a4f6a157f15446886cdd62b275344b88e75bb5b47ca0eeeff4fdd7c423583726b28c98eacc53df5c1d18684e9e65827556b82cb0ed2faa329bf92aab5d080a', '01753669221', '2026-01-30', NULL, 'system', 'purple', 'bn'),
(3, 'preyanka debnath', 'preyankadebnath@gmail.com', 'scrypt:32768:8:1$eb39ohVDOSq6Qh2y$7d1cd3cdfdf46eb60356bc768f2b620a576e823fe45f0ff457184631b4053b18465cde29b6a22fbe2d8bc698ebf4418b328beb7cb176f1c65c00fce989edb008', '01753669221', '2026-02-21', NULL, 'system', 'purple', 'bn'),
(4, 'amul dey', 'amul@gmail.com', 'scrypt:32768:8:1$6xiwfkXDVIyusy6F$c55159febe6fe4f1df838e8aa2bc88b13ffd71319b7dbb867bf7d4b5d0d9e605edb9209046623936bf54352343594e92912130169a9464ac0c278272a3b56f2b', '12365478963', '2026-02-19', 'profiles/4_download_-_Copy_2_-_Copy.jpeg', 'light', 'green', 'bn'),
(5, 'ok', 'ok@gmail.com', 'scrypt:32768:8:1$VtCMQEMZZweirQ1M$5bda0e1dc447d5ad10b63c91520f16da98975b1516c00cc1177cc5b842999e3b0a7603e6357637080b59c8a1c5da704ee9260997156b0db8915280f4cdbdc29f', '12345678909', '2026-03-09', 'profiles/5_6.jpg', 'dark', 'purple', 'bn');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `histry`
--
ALTER TABLE `histry`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `histry`
--
ALTER TABLE `histry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `histry`
--
ALTER TABLE `histry`
  ADD CONSTRAINT `histry_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
