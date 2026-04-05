-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 05, 2026 at 06:54 PM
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
-- Database: `word`
--

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `ID` int(11) NOT NULL,
  `Name` char(35) NOT NULL,
  `CountryCode` char(3) NOT NULL,
  `District` char(20) NOT NULL,
  `Population` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`ID`, `Name`, `CountryCode`, `District`, `Population`) VALUES
(1, 'Kabul', 'AFG', 'Kabol', 1780000),
(2, 'Bangkok', 'THA', 'Bangkok', 6355144),
(3, 'Nonthaburi', 'THA', 'Central', 264132),
(4, 'Brussels', 'BEL', 'Bruxelles', 133859),
(5, 'Antwerpen', 'BEL', 'Antwerpen', 446525),
(6, 'Thon Buri', 'THA', 'Bangkok', 441335);

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `Code` char(3) NOT NULL,
  `Name` char(52) DEFAULT NULL,
  `Continent` enum('Asia','Europe','North America','Africa','Oceania','Antarctica','South America') DEFAULT NULL,
  `Region` char(26) DEFAULT NULL,
  `Population` int(11) DEFAULT NULL,
  `LifeExpectancy` float(3,1) DEFAULT NULL,
  `IndepYear` smallint(6) DEFAULT NULL,
  `GNP` float(10,2) DEFAULT NULL,
  `GNPOld` float(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`Code`, `Name`, `Continent`, `Region`, `Population`, `LifeExpectancy`, `IndepYear`, `GNP`, `GNPOld`) VALUES
('ATA', 'Antarctica', 'Antarctica', 'Antarctica', 0, NULL, NULL, 0.00, NULL),
('BEL', 'Belgium', 'Europe', 'Western Europe', 10239000, 77.8, 1830, 249704.00, 243948.00),
('JPN', 'Japan', 'Asia', 'Eastern Asia', 126714000, 80.7, -660, 3787042.00, 4192638.00),
('SGP', 'Singapore', 'Asia', 'Southeast Asia', 3567000, 79.3, 1965, 92730.00, 73003.00),
('THA', 'Thailand', 'Asia', 'Southeast Asia', 61000000, 69.9, 1238, 197838.00, 183000.00),
('USA', 'United States', 'North America', 'North America', 278357000, 77.1, 1776, 8510700.00, 8110900.00);

-- --------------------------------------------------------

--
-- Table structure for table `countrylanguage`
--

CREATE TABLE `countrylanguage` (
  `CountryCode` char(3) NOT NULL,
  `Language` char(30) NOT NULL,
  `IsOfficial` enum('T','F') DEFAULT NULL,
  `Percentage` float(4,1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `countrylanguage`
--

INSERT INTO `countrylanguage` (`CountryCode`, `Language`, `IsOfficial`, `Percentage`) VALUES
('BEL', 'Dutch', 'T', 59.2),
('BEL', 'French', 'T', 32.6),
('THA', 'Thai', 'T', 99.0),
('USA', 'English', 'T', 86.2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`Code`);

--
-- Indexes for table `countrylanguage`
--
ALTER TABLE `countrylanguage`
  ADD PRIMARY KEY (`CountryCode`,`Language`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `city`
--
ALTER TABLE `city`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
