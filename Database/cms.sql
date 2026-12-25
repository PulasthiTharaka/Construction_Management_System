-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 23, 2020 at 04:27 PM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.4.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `adId` int(11) NOT NULL,
  `adName` varchar(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`adId`, `adName`, `email`, `password`) VALUES
(1, 'Demo Admin', 'admin@example.com', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `coustomer`
--

CREATE TABLE `coustomer` (
  `cusId` int(5) NOT NULL,
  `firstName` text NOT NULL,
  `lastName` text NOT NULL,
  `mobileNumber` int(11) NOT NULL,
  `nicNumber` varchar(15) NOT NULL,
  `email` text NOT NULL,
  `address` text NOT NULL,
  `password` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `coustomer`
--

INSERT INTO `coustomer` (`cusId`, `firstName`, `lastName`, `mobileNumber`, `nicNumber`, `email`, `address`, `password`) VALUES
(1, 'Demo', 'Client', 700000001, '000000001V', 'client@example.com', '1 Sample Street, Colombo', 'client123'),
(2, 'Sample', 'Customer', 700000002, '000000002V', 'customer@example.com', '2 Sample Street, Kandy', 'client456');

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `prId` int(11) NOT NULL,
  `cusId` int(11) NOT NULL,
  `prName` varchar(50) NOT NULL,
  `prType` varchar(20) NOT NULL,
  `location` varchar(30) NOT NULL,
  `prDetails` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`prId`, `cusId`, `prName`, `prType`, `location`, `prDetails`) VALUES
(1, 1, 'Demo House', 'house', 'Colombo', 'Two-storey house with a garden and three bedrooms.'),
(2, 2, 'Sample Apartments', 'apartments', 'Kandy', 'Small apartment block with four units.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`adId`);

--
-- Indexes for table `coustomer`
--
ALTER TABLE `coustomer`
  ADD PRIMARY KEY (`cusId`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`prId`),
  ADD KEY `cusId` (`cusId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `adId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `coustomer`
--
ALTER TABLE `coustomer`
  MODIFY `cusId` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `project`
--
ALTER TABLE `project`
  MODIFY `prId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `project`
--
ALTER TABLE `project`
  ADD CONSTRAINT `project_ibfk_1` FOREIGN KEY (`cusId`) REFERENCES `coustomer` (`cusId`) ON DELETE CASCADE ON UPDATE CASCADE;

-- --------------------------------------------------------

--
-- Table structure for table `faq`
--

CREATE TABLE `faq` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `question` text NOT NULL,
  `answer` text DEFAULT NULL,
  `view_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `faq`
--

INSERT INTO `faq` (`id`, `name`, `email`, `question`, `answer`, `view_status`) VALUES
(26, 'Sample User 1', 'user1@example.com', ' What kind of resourses and experience do you have serving as the construction manager on projects similar to mine?', '   In construction, reputation is everything. Please look our recent experience,samples of work,products like cost opinions and progress reports,and contacts at some of our completed projects.', 1),
(27, 'Sample User 2', 'user2@example.com', 'What kind of communication should I expect with your team?', 'Please expect regular, open, and transparent communication from our construction manager on how the project isd going and what we will be doing to address project-related issues.\r\n\r\n', 1),
(28, 'Sample User 3', 'user3@example.com', 'How involved will I need to be in my project?', '   Our company will handle the majority of the work involved with completing your project,but there will be some aspects of the process in which our team will need to be involved.\r\n', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `faq`
--
ALTER TABLE `faq`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `faq`
--
ALTER TABLE `faq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
