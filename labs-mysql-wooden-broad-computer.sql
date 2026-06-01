-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: labs-mysql-wooden-broad-computer:3306
-- Generation Time: May 27, 2026 at 07:43 AM
-- Server version: 8.0.37
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Mysql_Learners`
--
CREATE DATABASE IF NOT EXISTS `Mysql_Learners` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `Mysql_Learners`;

-- --------------------------------------------------------

--
-- Table structure for table `MEDICAL_DEPARTMENTS`
--

CREATE TABLE `MEDICAL_DEPARTMENTS` (
  `DEPT_ID` char(9) NOT NULL,
  `DEPT_NAME` varchar(15) DEFAULT NULL,
  `MANAGER_ID` char(9) DEFAULT NULL,
  `LOCATION_ID` char(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `MEDICAL_HISTORY`
--

CREATE TABLE `MEDICAL_HISTORY` (
  `MEDICAL_HISTORY_ID` char(9) NOT NULL,
  `PATIENT_ID` char(9) NOT NULL,
  `DIAGNOSIS_DATE` date DEFAULT NULL,
  `DIAGNOSIS_CODE` varchar(10) DEFAULT NULL,
  `MEDICAL_CONDITION` varchar(100) DEFAULT NULL,
  `DEPT_ID` char(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `MEDICAL_LOCATIONS`
--

CREATE TABLE `MEDICAL_LOCATIONS` (
  `LOCATION_ID` char(9) NOT NULL,
  `DEPT_ID` char(9) NOT NULL,
  `LOCATION_NAME` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `MEDICAL_PROCEDURES`
--

CREATE TABLE `MEDICAL_PROCEDURES` (
  `PROCEDURE_ID` char(9) NOT NULL,
  `PROCEDURE_NAME` varchar(30) DEFAULT NULL,
  `PROCEDURE_DATE` date DEFAULT NULL,
  `PATIENT_ID` char(9) NOT NULL,
  `DEPT_ID` char(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `PATIENTS`
--

CREATE TABLE `PATIENTS` (
  `PATIENT_ID` char(9) NOT NULL,
  `FIRST_NAME` varchar(15) NOT NULL,
  `LAST_NAME` varchar(15) NOT NULL,
  `SSN` char(9) DEFAULT NULL,
  `BIRTH_DATE` date DEFAULT NULL,
  `SEX` char(1) DEFAULT NULL,
  `ADDRESS` varchar(30) DEFAULT NULL,
  `DEPT_ID` char(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `PETSALE`
--

CREATE TABLE `PETSALE` (
  `ID` int NOT NULL,
  `ANIMAL` varchar(20) DEFAULT NULL,
  `SALEPRICE` decimal(6,2) DEFAULT NULL,
  `SALEDATE` date DEFAULT NULL,
  `QUANTITY` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `PETSALE`
--

INSERT INTO `PETSALE` (`ID`, `ANIMAL`, `SALEPRICE`, `SALEDATE`, `QUANTITY`) VALUES
(1, 'Cat', 450.09, '2018-05-29', 9),
(2, 'Dog', 666.66, '2018-06-01', 3),
(3, 'Parrot', 50.00, '2018-06-04', 2),
(4, 'Hamster', 60.60, '2018-06-11', 6),
(5, 'Goldfish', 48.48, '2018-06-14', 24),
(1, 'Cat', 450.09, '2018-05-29', 9),
(2, 'Dog', 666.66, '2018-06-01', 3),
(3, 'Parrot', 50.00, '2018-06-04', 2),
(4, 'Hamster', 60.60, '2018-06-11', 6),
(5, 'Goldfish', 48.48, '2018-06-14', 24);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `MEDICAL_DEPARTMENTS`
--
ALTER TABLE `MEDICAL_DEPARTMENTS`
  ADD PRIMARY KEY (`DEPT_ID`);

--
-- Indexes for table `MEDICAL_HISTORY`
--
ALTER TABLE `MEDICAL_HISTORY`
  ADD PRIMARY KEY (`MEDICAL_HISTORY_ID`);

--
-- Indexes for table `MEDICAL_LOCATIONS`
--
ALTER TABLE `MEDICAL_LOCATIONS`
  ADD PRIMARY KEY (`LOCATION_ID`,`DEPT_ID`);

--
-- Indexes for table `MEDICAL_PROCEDURES`
--
ALTER TABLE `MEDICAL_PROCEDURES`
  ADD PRIMARY KEY (`PROCEDURE_ID`);

--
-- Indexes for table `PATIENTS`
--
ALTER TABLE `PATIENTS`
  ADD PRIMARY KEY (`PATIENT_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
