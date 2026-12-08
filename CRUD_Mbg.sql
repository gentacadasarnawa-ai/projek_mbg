-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 11:39 PM
-- Server version: 10.4.6-MariaDB
-- PHP Version: 8.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `CRUD_Mbg`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_mbg`
--

CREATE TABLE `tb_mbg` (
  `id_mbg` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `status_terima` enum('diterima','tidak diterima') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_mbg`
--

INSERT INTO `tb_mbg` (`id_mbg`, `id_siswa`, `tanggal`, `status_terima`) VALUES
(3, 3, '2026-10-19', 'diterima'),
(12, 6, '2026-11-22', 'diterima');

-- --------------------------------------------------------

--
-- Table structure for table `tb_menu_mbg`
--

CREATE TABLE `tb_menu_mbg` (
  `id_menu` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_menu` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tb_siswa`
--

CREATE TABLE `tb_siswa` (
  `id_siswa` int(10) NOT NULL,
  `nis` varchar(15) DEFAULT NULL,
  `nama` varchar(20) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_siswa`
--

INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama`, `kelas`) VALUES
(5, '1002130789', 'Genta', 'XI RPL 2'),
(6, '0109827', 'Bono', 'XI BR 3'),
(7, '9929821', 'WILDANNN', 'XII MPLB 4'),
(8, '123456789', 'Setiawan', '11 rpl 3');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_mbg`
--
ALTER TABLE `tb_mbg`
  ADD PRIMARY KEY (`id_mbg`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `tb_menu_mbg`
--
ALTER TABLE `tb_menu_mbg`
  ADD PRIMARY KEY (`id_menu`);

--
-- Indexes for table `tb_siswa`
--
ALTER TABLE `tb_siswa`
  ADD PRIMARY KEY (`id_siswa`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_mbg`
--
ALTER TABLE `tb_mbg`
  MODIFY `id_mbg` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tb_menu_mbg`
--
ALTER TABLE `tb_menu_mbg`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_siswa`
--
ALTER TABLE `tb_siswa`
  MODIFY `id_siswa` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
