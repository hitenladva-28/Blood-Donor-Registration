-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2025 at 10:22 AM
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
-- Database: `blood_donation`
--

-- --------------------------------------------------------

--
-- Table structure for table `camp`
--

CREATE TABLE `camp` (
  `id` int(10) NOT NULL,
  `name` varchar(30) DEFAULT NULL,
  `date` varchar(10) NOT NULL,
  `address` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `camp`
--

INSERT INTO `camp` (`id`, `name`, `date`, `address`) VALUES
(3, 'Donate Blo', '2025-10-20', '78 Oak Avenue, CityC'),
(4, 'Blood Dono', '2025-10-22', '12 Pine Road, CityD'),
(5, 'Healthy Loin', '2025-10-25', '34 Maple Lane, CityE'),
(6, 'Save Lives', '2025-10-28', '56 Cedar Street, CityF'),
(8, 'lio group', '2025-10-31', 'lio garden 80 feet road'),
(10, 'samantha', '2025-10-29', 'swami venukuti aashram'),
(12, 'ramya camp', '2025-11-28', 'jamnager road'),
(13, 'avpti', '2025-10-23', 'avpti campus');

-- --------------------------------------------------------

--
-- Table structure for table `donors`
--

CREATE TABLE `donors` (
  `id` int(10) NOT NULL,
  `name` varchar(25) DEFAULT NULL,
  `blood_group` varchar(10) NOT NULL,
  `camp` varchar(10) NOT NULL,
  `contact` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donors`
--

INSERT INTO `donors` (`id`, `name`, `blood_group`, `camp`, `contact`) VALUES
(15, 'niraj ladva', 'O+', 'Save Lives', '9428125326'),
(16, 'niru ben', 'O+', 'Save Lives', '9428125326'),
(17, 'ramaswe', 'B+', 'Donate Blo', '8155901427'),
(18, 'nisha', 'AB+', 'Donate Blo', '1212312123'),
(19, 'vimal bhai', 'O+', 'Community ', '2323332322'),
(20, 'bhnau ben', 'B-', 'Community', '6355946181'),
(21, 'Ladva Hiten', 'O-', 'Donate Blo', '8155901427'),
(22, 'ramakant', 'B+', 'Save Lives', '1234567898'),
(24, 'Aryan gohel', 'B+', 'Community', '9428125326'),
(25, 'vasu', 'B-', 'Community', '1111122222'),
(26, 'china swami', 'O-', 'rama camp', '8155211427'),
(27, 'hiten', 'A+', 'ramya camp', '1212312124'),
(28, 'Aasib mansuri', 'B-', 'Blood Dono', '1231212313'),
(29, 'abc', 'B+', 'lio group', '6767867679'),
(30, 'pravin', 'O+', 'Save Lives', '1212312124');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `password`) VALUES
(1, 'HITEN LADVA P', 'Hiten', 'hit2811'),
(2, 'Asib mansuri ', 'aasib', 'aasib');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `camp`
--
ALTER TABLE `camp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donors`
--
ALTER TABLE `donors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `camp`
--
ALTER TABLE `camp`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `donors`
--
ALTER TABLE `donors`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
