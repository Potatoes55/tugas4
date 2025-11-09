-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 09, 2025 at 02:10 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_dosen` varchar(6) NOT NULL,
  `nama_dosen` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `nama_dosen`) VALUES
('AN1235', 'ari budi setiadi'),
('HA1234', 'herjuna ardi s.kom m.kom'),
('HS1234', 'hasirun s.kom m.kom'),
('SN1239', 'siti nasiroh s.kom m.kom');

-- --------------------------------------------------------

--
-- Table structure for table `matkul`
--

CREATE TABLE `matkul` (
  `kode_mk` varchar(6) NOT NULL,
  `nama_mk` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matkul`
--

INSERT INTO `matkul` (`kode_mk`, `nama_mk`) VALUES
('JK1237', 'jaringan komputer'),
('MP1234', 'metopen'),
('PA1234', 'pengenalan ai'),
('SEO123', 'SEO');

-- --------------------------------------------------------

--
-- Table structure for table `mhs`
--

CREATE TABLE `mhs` (
  `nim` int(15) NOT NULL,
  `nama_mhs` varchar(30) NOT NULL,
  `prodi` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mhs`
--

INSERT INTO `mhs` (`nim`, `nama_mhs`, `prodi`) VALUES
(2304044, 'sidiq ali mustofa', 'informatika'),
(2304045, 'abdul nur fansyah', 'informatika'),
(2305088, 'ridho pangestu', 'teknik mesin'),
(2305099, 'rafi sayhputra rinaldi', 'agribisnis');

-- --------------------------------------------------------

--
-- Table structure for table `perkuliahan`
--

CREATE TABLE `perkuliahan` (
  `id` int(11) NOT NULL,
  `id_dosen` varchar(6) NOT NULL,
  `kode_mk` varchar(6) NOT NULL,
  `nim` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perkuliahan`
--

INSERT INTO `perkuliahan` (`id`, `id_dosen`, `kode_mk`, `nim`) VALUES
(15, 'HA1234', 'JK1237', 2304044),
(17, 'AN1235', 'JK1237', 2304045),
(18, 'HA1234', 'MP1234', 2304044),
(19, 'SN1239', 'MP1234', 2304045),
(21, 'SN1239', 'PA1234', 2304045),
(22, 'SN1239', 'PA1234', 2304044),
(23, 'AN1235', 'MP1234', 2305088),
(24, 'HS1234', 'SEO123', 2304044),
(25, 'SN1239', 'SEO123', 2305099),
(26, 'SN1239', 'SEO123', 2304045),
(27, 'SN1239', 'MP1234', 2305099),
(28, 'SN1239', 'PA1234', 2305099);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_id` varchar(15) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `role` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `user_id`, `pass`, `role`) VALUES
(1, 'admin', '$2y$10$SkK4wDvZPNkmUU0z0mb2zOKJcOLVdKZKhC54Y3qTrlw9ThtzB55IG', 'admin'),
(4, '2304045', '$2y$10$AnSMQpnIhD8IPjnfo6G0Z.ZPXeEl4.q6rJbwyKajRDH46OlcGJhTm', 'mahasiswa'),
(6, 'SN1239', '$2y$10$6lEo4wzWvzW4jr8wofh46e4l5MDXzgyBoFuvC/GHP4KfEvto9cmiK', 'dosen');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_dosen`),
  ADD UNIQUE KEY `unique_dosen` (`id_dosen`,`nama_dosen`);

--
-- Indexes for table `matkul`
--
ALTER TABLE `matkul`
  ADD PRIMARY KEY (`kode_mk`),
  ADD UNIQUE KEY `unique_matkul` (`kode_mk`,`nama_mk`);

--
-- Indexes for table `mhs`
--
ALTER TABLE `mhs`
  ADD PRIMARY KEY (`nim`);

--
-- Indexes for table `perkuliahan`
--
ALTER TABLE `perkuliahan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_perkuliahan` (`nim`,`kode_mk`),
  ADD KEY `id_dosen` (`id_dosen`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `nim` (`nim`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `perkuliahan`
--
ALTER TABLE `perkuliahan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `perkuliahan`
--
ALTER TABLE `perkuliahan`
  ADD CONSTRAINT `perkuliahan_ibfk_1` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`),
  ADD CONSTRAINT `perkuliahan_ibfk_2` FOREIGN KEY (`nim`) REFERENCES `mhs` (`nim`),
  ADD CONSTRAINT `perkuliahan_ibfk_3` FOREIGN KEY (`kode_mk`) REFERENCES `matkul` (`kode_mk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
