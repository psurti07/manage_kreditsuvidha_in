-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 24, 2026 at 06:53 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kreditsuvidha`
--

-- --------------------------------------------------------

--
-- Table structure for table `administrations`
--

DROP TABLE IF EXISTS `administrations`;
CREATE TABLE IF NOT EXISTS `administrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `fullname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dob` date DEFAULT NULL,
  `mobile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `emailid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `staff_code` varchar(99) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` varchar(299) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` int NOT NULL DEFAULT '1' COMMENT '0=Admin,1=OfficeStaff, 2=Hire-Support-Staff,3=ItStaff,4=Accounting, 5=Self-Support-Staff, 7=Assistant-Support-Staff\r\n',
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '0 = No, 1 = Yes',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0 = No, 1 = Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `administrations`
--

INSERT INTO `administrations` (`id`, `rec_date`, `fullname`, `dob`, `mobile`, `emailid`, `password`, `staff_code`, `position`, `role`, `isActive`, `isDelete`) VALUES
(1, '2023-10-12 05:03:22', 'Verloop Web', NULL, '9408881214', 'info@verloopweb.com', '$2y$12$AtHPRdt423jA6LZ5N6HlDOrt1KsygyAhbAHnlbP9ePRV.0a2eFhGe', NULL, NULL, 6, 1, 0),
(2, '2026-03-11 10:10:09', 'Admin', NULL, '9983933307', 'info@kreditsuvidha.in', '$2y$12$ae7HMdoOu6ZigC8qVfZ6qumvdACgxKUixxZVs5O2mtspDf/7elgc6', '7130', NULL, 0, 1, 0),
(3, '2026-03-30 16:52:55', 'Self Apply Staff', NULL, '9983933307', 'staff@kreditsuvidha.in', '$2y$12$kJerJ5pyEJKy4ujqaFWze.LGJw9U956aHGun826WSf56GolvGCj1e', '3721', NULL, 5, 1, 0),
(4, '2026-03-30 16:54:17', 'Loan Agent Staff', NULL, '9983933307', 'support@kreditsuvidha.in', '$2y$12$vahFz2qTqgrGozEmpSktt.6NZwkICwh5Ou7E7BAZ0XszkPCbZHX3G', '1984', NULL, 2, 1, 0),
(5, '2026-04-20 14:29:06', 'indiakarobar', NULL, '9998841926', 'admin@indiakarobar.com', '$2y$12$oDZH3efFN/eRKd7EaAYMWuaai8Sd29qsOyNNukqANBBodYg9lAIYa', '7920', NULL, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `adscontent`
--

DROP TABLE IF EXISTS `adscontent`;
CREATE TABLE IF NOT EXISTS `adscontent` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ad_type` tinyint NOT NULL DEFAULT '1' COMMENT '1=text, 2=image',
  `ad_content` longtext NOT NULL,
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=no, 1=yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `adscontent`
--

INSERT INTO `adscontent` (`id`, `rec_date`, `ad_type`, `ad_content`, `isDelete`) VALUES
(1, '2025-03-01 19:12:31', 1, '<p>&nbsp;</p>\r\n\r\n<div id=\"gtx-trans\" style=\"left:-173px; position:absolute; top:-6px\">\r\n<div class=\"gtx-trans-icon\">&nbsp;</div>\r\n</div>', 0),
(3, '2025-03-01 19:18:03', 1, '<p>hello</p>', 0),
(4, '2025-03-01 19:28:20', 2, '1740837532.png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `airpay_entry`
--

DROP TABLE IF EXISTS `airpay_entry`;
CREATE TABLE IF NOT EXISTS `airpay_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '1=Customer, 2=Channel, 11=Digital PL, 12=Digital BL',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `statuscode` varchar(256) DEFAULT NULL,
  `transactionid` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aisensy_settings`
--

DROP TABLE IF EXISTS `aisensy_settings`;
CREATE TABLE IF NOT EXISTS `aisensy_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `product` varchar(55) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'SA, LA, LAT',
  `type` varchar(99) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'remarketing, buy now, pgsuccess, pgfailed',
  `api_key` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `campaign_name` varchar(99) COLLATE utf8mb4_unicode_ci NOT NULL,
  `media_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `media_filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aisensy_settings`
--

INSERT INTO `aisensy_settings` (`id`, `rec_date`, `product`, `type`, `api_key`, `campaign_name`, `media_url`, `media_filename`) VALUES
(1, '2025-08-19 18:13:52', 'SA', 'remarketing', '#', '#', '#', '#'),
(2, '2025-08-19 18:13:52', 'LA', 'remarketing', '#', '#', '#', '#'),
(3, '2025-08-19 18:15:10', 'LAT', 'remarketing', '#', '#', '#', '#'),
(4, '2025-08-19 19:21:03', 'LA', 'getoffer', '#', '#', '#', '#'),
(5, '2025-08-19 19:34:15', 'LAT', 'getoffer', '#', '#', '#', '#');

-- --------------------------------------------------------

--
-- Table structure for table `application_remarks`
--

DROP TABLE IF EXISTS `application_remarks`;
CREATE TABLE IF NOT EXISTS `application_remarks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entry_at` datetime DEFAULT NULL,
  `service` tinyint DEFAULT NULL,
  `subject` varchar(256) NOT NULL,
  `notes` longtext,
  `application_id` int NOT NULL,
  `staff_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `loan_application_id` (`application_id`),
  KEY `administration_id` (`staff_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `applylink_criteria`
--

DROP TABLE IF EXISTS `applylink_criteria`;
CREATE TABLE IF NOT EXISTS `applylink_criteria` (
  `id` int NOT NULL AUTO_INCREMENT,
  `applylink_id` int NOT NULL,
  `criteria_id` int NOT NULL,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bankapplylink`
--

DROP TABLE IF EXISTS `bankapplylink`;
CREATE TABLE IF NOT EXISTS `bankapplylink` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bankid` int NOT NULL,
  `roi` float(10,2) DEFAULT NULL,
  `tenures` tinyint DEFAULT NULL,
  `status_type` int DEFAULT NULL,
  `option1` varchar(599) DEFAULT NULL,
  `option2` varchar(599) DEFAULT NULL,
  `option3` varchar(599) DEFAULT NULL,
  `option4` varchar(599) DEFAULT NULL,
  `option5` varchar(599) DEFAULT NULL,
  `title` varchar(256) NOT NULL,
  `applyurl` varchar(256) NOT NULL,
  `is_recommended` tinyint NOT NULL DEFAULT '0' COMMENT '0=false,1=true',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bankapplylink`
--

INSERT INTO `bankapplylink` (`id`, `rec_date`, `bankid`, `roi`, `tenures`, `status_type`, `option1`, `option2`, `option3`, `option4`, `option5`, `title`, `applyurl`, `is_recommended`, `isDelete`) VALUES
(1, '2025-05-01 20:23:29', 17, 10.50, 60, NULL, '100% Online Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(2, '2025-05-01 20:37:10', 15, 11.00, 60, NULL, '100% Online Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'You\'re Eligible For Pre-Approved Offer | Easy Application', '#', 0, 1),
(3, '2025-05-01 20:41:21', 18, 11.50, 60, NULL, '100% Online Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Profile Matches The Criteria | Easy Digital Process', '#', 0, 1),
(4, '2025-05-01 21:18:20', 13, 10.50, 60, NULL, '100% Online Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Pre-Approved Loan Offer | Digital Process', '#', 0, 1),
(5, '2025-05-03 15:52:03', 20, 11.00, 48, NULL, '100% Online Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'Your Criteria Matched For Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(6, '2025-05-03 15:55:27', 36, 11.50, 48, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Criteria Matched For Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(7, '2025-05-03 15:57:46', 38, 10.50, 60, NULL, 'Simple Online Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 0),
(8, '2025-05-03 16:01:29', 21, 11.50, 36, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(9, '2025-05-03 16:04:55', 22, 11.00, 60, NULL, '100% Online Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'You’re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 1),
(10, '2025-05-03 16:08:34', 37, 10.50, 48, NULL, 'Simple Online Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'Your Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(11, '2025-05-03 16:10:24', 23, 11.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(12, '2025-05-03 16:15:21', 24, 10.50, 48, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'You’re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 1),
(13, '2025-05-03 16:23:55', 13, 11.00, 60, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Criteria Matched For Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(14, '2025-05-03 16:26:05', 14, 10.50, 60, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(15, '2025-05-03 16:31:00', 27, 10.00, 60, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'You’re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 1),
(16, '2025-05-03 17:04:30', 11, 10.50, 60, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 1, 0),
(17, '2025-05-03 17:13:29', 28, 11.50, 48, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Criteria Matched For Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(18, '2025-05-03 17:15:19', 29, 11.00, 36, NULL, 'Simple Online Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'You’re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 0),
(19, '2025-05-03 17:17:31', 39, 11.50, 48, NULL, 'Simple Online Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(20, '2025-05-03 17:19:02', 40, 10.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 0),
(21, '2025-05-03 17:23:18', 30, 11.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(22, '2025-05-03 17:27:31', 31, 10.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(23, '2025-05-03 17:29:46', 32, 11.50, 48, NULL, 'Simple Online Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(24, '2025-05-03 17:32:08', 33, 10.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(25, '2025-05-03 17:34:11', 41, 11.50, 48, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'Your Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(26, '2025-05-03 17:42:28', 34, 11.00, 48, NULL, '100% Digital Process', 'Convenient EMI Options', 'Min. Documentation', NULL, NULL, 'You’re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 1),
(27, '2025-05-03 17:44:15', 42, 10.50, 48, NULL, 'Simple Online Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Criteria Matched For Pre-Approved Loan Offer | Quick Process', '#', 0, 1),
(28, '2025-05-03 17:52:25', 35, 10.50, 60, NULL, '100% Online Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 1),
(29, '2025-06-05 12:49:55', 8, 10.50, 60, NULL, '100% Online Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'You\'re Eligible For Pre-Approved Loan Offer | Quick Process', '#', 1, 0),
(30, '2025-06-07 20:56:34', 45, 10.50, 60, NULL, '100% Digital Process', 'Low EMI Options', 'Min. Paperwork', NULL, NULL, 'You\'re Eligible For Pre-Approved Loan Offer | Simple Process', '#', 0, 0),
(31, '2025-06-07 20:58:24', 46, 11.00, 48, NULL, '100% Online Process', 'Low EMI Options', 'Min. Documentation', NULL, NULL, 'Your Eligibility Matches The Criteria | Instant Process', '#', 0, 0),
(32, '2025-06-28 16:05:55', 13, 10.50, 60, NULL, '100% Online Process', 'Convenient EMI Options', 'Min. Paperwork', NULL, NULL, 'Your Eligibility Matches The Criteria | Easy & Quick Process', '#', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

DROP TABLE IF EXISTS `banks`;
CREATE TABLE IF NOT EXISTS `banks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bank_name` varchar(100) NOT NULL,
  `bank_image` varchar(255) NOT NULL,
  `order_no` int NOT NULL DEFAULT '0',
  `isActive` int NOT NULL DEFAULT '1',
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`id`, `rec_date`, `bank_name`, `bank_image`, `order_no`, `isActive`, `isDelete`) VALUES
(1, '2025-03-30 16:20:24', 'Moneyview', '1706270037.png', 1, 0, 1),
(2, '2024-01-26 09:47:04', 'Cashe', '1706262434.png', 2, 0, 0),
(4, '2024-06-17 10:30:11', 'prayosha', '1718600399.png', 0, 0, 1),
(5, '2024-06-27 18:13:13', 'sef', '1719492202.jpg', 0, 1, 1),
(6, '2025-01-07 14:33:41', 'InvestKraft', '1736240636.jpg', 3, 1, 1),
(7, '2025-01-07 14:34:23', 'InvestKraft', '1736240673.jpg', 3, 1, 1),
(8, '2025-02-04 13:03:49', 'Prfer', '1738654938.png', 0, 1, 0),
(9, '2025-02-04 13:03:49', 'Prfer', '1738654938.png', 0, 1, 1),
(10, '2025-02-04 13:03:49', 'Prfer', '1738654938.png', 0, 1, 1),
(11, '2025-05-02 12:46:54', 'Werize', '1746170219.png', 0, 1, 0),
(12, '2025-02-04 13:14:07', 'Fibe', '1738655067.png', 0, 0, 0),
(13, '2025-05-02 12:46:14', 'Faircent', '1746170179.png', 0, 1, 0),
(14, '2025-02-04 13:15:16', 'Finnable', '1738655142.png', 0, 1, 0),
(15, '2025-05-02 12:46:01', 'Deals Of Loan', '1746170165.png', 0, 0, 1),
(16, '2025-05-02 12:46:46', 'Urbanmoney', '1746170211.png', 0, 1, 0),
(17, '2025-05-02 12:45:31', 'Cholamandalam', '1746170140.png', 0, 1, 0),
(18, '2025-05-02 12:46:26', 'My Mudra', '1746170191.png', 0, 0, 1),
(19, '2025-05-02 13:50:22', 'IIFL', '1746174044.png', 0, 0, 0),
(20, '2025-05-02 17:15:59', 'Hero Fincorp', '1746186387.png', 0, 0, 0),
(21, '2025-05-02 17:16:48', 'Axis Bank', '1746186577.png', 0, 0, 0),
(22, '2025-05-02 17:19:51', 'Bajaj Finserv', '1746186617.png', 0, 0, 0),
(23, '2025-05-02 17:20:45', 'SBI', '1746186746.png', 0, 0, 0),
(24, '2025-05-02 17:22:43', 'IDBI Bank', '1746186780.png', 0, 0, 0),
(25, '2025-05-02 17:23:20', 'Finnable', '1746186824.png', 0, 0, 0),
(26, '2025-05-02 17:24:03', 'PaySense', '1746186861.png', 0, 0, 1),
(27, '2025-05-02 17:33:31', 'LendingKart', '1746187457.png', 0, 0, 0),
(28, '2025-05-02 17:34:40', 'Upwards', '1746187511.png', 0, 0, 0),
(29, '2025-05-02 17:35:25', 'MoneyView', '1746187540.png', 0, 0, 0),
(30, '2025-05-02 17:35:58', 'IndusInd Bank', '1746187764.png', 0, 0, 0),
(31, '2025-05-02 17:39:40', 'HDFC Bank', '1746187798.png', 0, 0, 0),
(32, '2025-05-02 17:49:42', 'Tata Capital', '1746188400.png', 0, 0, 0),
(33, '2025-05-02 17:50:15', 'Aditya Birla Capital', '1746188435.png', 0, 0, 0),
(34, '2025-05-02 17:50:48', 'ICICI Bank', '1746188529.png', 0, 0, 0),
(35, '2025-05-02 17:52:23', 'Yes Bank', '1746188633.png', 0, 0, 0),
(36, '2025-05-02 17:55:06', 'Piramal Finance', '1746188726.png', 0, 0, 0),
(37, '2025-05-02 17:55:27', 'Ujjivan Small Finance', '1746188745.png', 0, 0, 0),
(38, '2025-05-02 18:30:43', 'InCred Finance', '1746190862.png', 0, 0, 0),
(39, '2025-05-02 18:31:26', 'SMFG India Credit', '1746191024.png', 0, 0, 0),
(40, '2025-05-02 18:34:00', 'Fibe', '1746191054.png', 0, 0, 0),
(41, '2025-05-02 18:34:35', 'Federal Bank', '1746191097.png', 0, 0, 0),
(42, '2025-05-02 18:35:15', 'Poonawalla Fincorp', '1746191145.png', 0, 0, 0),
(43, '2025-06-05 12:07:07', 'MoneyTap', '1749105801.png', 0, 0, 0),
(44, '2025-06-05 12:13:24', 'Ram Fincorp', '1749105817.png', 0, 0, 0),
(45, '2025-06-07 18:22:41', 'Freo (by MoneyTap)', '1749300818.png', 0, 0, 0),
(46, '2025-06-07 18:23:51', 'Ram Fincorp', '1749300844.png', 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `bulksms`
--

DROP TABLE IF EXISTS `bulksms`;
CREATE TABLE IF NOT EXISTS `bulksms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fullname` varchar(250) NOT NULL,
  `mobile` varchar(80) NOT NULL,
  `email` varchar(80) DEFAULT NULL,
  `isDnd` tinyint NOT NULL DEFAULT '0' COMMENT '0=no dnd, 1 = dnd',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=not delete, 1 = delete',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cardoffer`
--

DROP TABLE IF EXISTS `cardoffer`;
CREATE TABLE IF NOT EXISTS `cardoffer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL DEFAULT '0',
  `offerpage` int NOT NULL DEFAULT '1' COMMENT '1 - la offer 1,\r\n2 - la offer 2,\r\n3 - la offer 3,\r\n4 - sa offer 1,\r\n5 - sa offer 2,\r\n6 - sa offer 3,\r\n7 - sa offer 4,\r\n8 - la offer 4,\r\n9 - sa offer 5,\r\n10 - la offer 5',
  `first_name` varchar(55) NOT NULL,
  `last_name` varchar(55) NOT NULL,
  `mobile` varchar(256) NOT NULL,
  `emailid` varchar(256) NOT NULL,
  `card_number` varchar(256) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `amount` float(11,2) NOT NULL,
  `paymentid` varchar(50) DEFAULT NULL,
  `isCustomer` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  `isActive` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No. 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cardoffer`
--

INSERT INTO `cardoffer` (`id`, `rec_date`, `user_id`, `offerpage`, `first_name`, `last_name`, `mobile`, `emailid`, `card_number`, `registration_date`, `expiry_date`, `amount`, `paymentid`, `isCustomer`, `isActive`, `isDelete`) VALUES
(1, '2026-04-17 15:37:28', 0, 2, 'verloop', 'web', '9408881214', 'verloop.dev4@gmail.com', NULL, NULL, NULL, 1.00, NULL, 0, 0, 0),
(2, '2026-04-15 14:37:49', 0, 7, 'test', 'loan', '7265993958', 'kreditsuvidha@gmail.com', NULL, NULL, NULL, 234.82, NULL, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `careers`
--

DROP TABLE IF EXISTS `careers`;
CREATE TABLE IF NOT EXISTS `careers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `slug` varchar(225) NOT NULL,
  `title` varchar(225) NOT NULL,
  `descriptions` longtext NOT NULL,
  `isActive` int NOT NULL DEFAULT '1',
  `isDelete` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `careers`
--

INSERT INTO `careers` (`id`, `rec_date`, `slug`, `title`, `descriptions`, `isActive`, `isDelete`) VALUES
(1, '2024-07-10 14:41:58', 'MF9XQ0', 'We’re Hiring Video Editor | Adajan, Surat', '<p>We&rsquo;re Hiring Video Editor | Adajan, Surat<br />\r\n<br />\r\n✅ Eligibility:<br />\r\n&bull; Min. Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 2 Years<br />\r\n&bull; Should create motion graphic videos<br />\r\n&bull; Create Animation videos<br />\r\n&bull; Should Create and Edit Vectors using video editing software<br />\r\n&bull; Must be proficient in video editing tools: Adobe After Effects, Premiere Pro, Illustrator, and Photoshop.<br />\r\n<br />\r\n✅ Job Role:<br />\r\n&bull; Create motion graphic explainer videos, slideshow videos, presentation videos, informational videos, and animated social media posts and reels.<br />\r\n&bull; Collaborate with the creative team to understand the requirements and present unique concepts.<br />\r\n<br />\r\n✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n<br />\r\n&bull; Job Timing &ndash; 9:30 AM to 6:30 PM (Monday to Saturday).<br />\r\n<br />\r\n✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.<br />\r\n<br />\r\nShare your CV at hr@kreditsuvidha.in&nbsp;| +91 97125 63577</p>', 0, 0),
(6, '2024-02-22 11:23:15', 'Es9hV2', 'test', '<p>test test</p>\r\n\r\n<div id=\"gtx-trans\" style=\"left:-201px; position:absolute; top:38px\">\r\n<div class=\"gtx-trans-icon\">&nbsp;</div>\r\n</div>', 1, 1),
(7, '2025-04-04 12:02:42', 'Q805yt', 'We’re Hiring | Telecaller | Dabholi, Surat', '<p>✅ Eligibility:</p>\r\n\r\n<p>&bull; Qualification &ndash;&nbsp;12th Pass</p>\r\n\r\n<p>&bull; Experience &ndash; 6 months to 1 Year</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Job Role:</p>\r\n\r\n<p>&bull; Calling Customers and Informing them about the Company&#39;s Products/Services.</p>\r\n\r\n<p>&bull; Receive Calls and Solve Queries.</p>\r\n\r\n<p>&bull; Must use clear speech while communicating.</p>\r\n\r\n<p>&bull; Implement good communication skills for effective interactions.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Note:</p>\r\n\r\n<p>&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.</p>\r\n\r\n<p>&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:</p>\r\n\r\n<p>&bull;&nbsp;245, Unique Square, Causeway Dabholi Link Road, Singanpore Shubham K Mart, Katargam, Surat, Gujarat, India - 395004</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91&nbsp;99988 43612</p>', 1, 0),
(8, '2024-05-24 16:36:45', 'N4bzu0', 'We\'re Hiring | Video Editor | Adajan Surat', '<p>We&rsquo;re Hiring Video Editor | Adajan Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Min. Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 2 Years<br />\r\n&bull; Should create motion graphic videos<br />\r\n&bull; Create Animation videos<br />\r\n&bull; Should Create and Edit Vectors using video editing software<br />\r\n&bull; Must be proficient in video editing tools: Adobe After Effects, Premiere Pro, Illustrator, and Photoshop.</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Create motion graphic explainer videos, slideshow videos, presentation videos, informational videos, and animated social media posts and reels.<br />\r\n&bull; Collaborate with the creative team to understand the requirements and present unique concepts.</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM to 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.<br />\r\nShare your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 1, 1),
(9, '2024-05-24 16:47:40', 'N4bzu0', 'We\'re Hiring | Video Editor | Adajan Surat', '<p>We&rsquo;re Hiring Video Editor | Adajan Surat</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Min. Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 2 Years<br />\r\n&bull; Should create motion graphic videos<br />\r\n&bull; Create Animation videos<br />\r\n&bull; Should Create and Edit Vectors using video editing software<br />\r\n&bull; Must be proficient in video editing tools: Adobe After Effects, Premiere Pro, Illustrator, and Photoshop.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Create motion graphic explainer videos, slideshow videos, presentation videos, informational videos, and animated social media posts and reels.<br />\r\n&bull; Collaborate with the creative team to understand the requirements and present unique concepts.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM to 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.<br />\r\nShare your CV at hr@kreditsuvidha.in | +91 97125 63577</p>\r\n\r\n<p>&nbsp;</p>', 1, 1),
(10, '2024-05-24 16:52:59', '5L84x7', 'We’re Hiring | Content Writer | Adajan Surat', '<p>We&rsquo;re Hiring Content Writer | Adajan, Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 6 Months To 1 Year</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Use SEO best practices to generate traffic to our site.<br />\r\n&bull; Regularly produce various content types, including emailers, social media posts, blogs, website content, etc.<br />\r\n&bull; Generate Error-Free Original Content<br />\r\n&bull; Collaborate with other departments to create innovative content ideas.<br />\r\n&bull; Write content as per the company&rsquo;s requirements (under strict deadlines).</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 0, 0),
(11, '2024-07-09 11:51:38', '9EWPtu', 'We’re Hiring | SEO Expert | Adajan Surat', '<p>We&rsquo;re Hiring SEO Expert | Adajan, Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 1 Year</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Using Google Analytics to conduct performance reports regularly.<br />\r\n&bull; Ensuring high-quality SEO content.<br />\r\n&bull; Creating Backlink, articles and directory posting, press releases, etc.<br />\r\n&bull; Apply knowledge of PPC programs and optimize data gathered from both organic and paid sources.</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 1, 1),
(12, '2024-07-09 11:51:38', '9EWPtu', 'We’re Hiring | SEO Expert | Adajan Surat', '<p>We&rsquo;re Hiring SEO Expert | Adajan, Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 1 Year</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Using Google Analytics to conduct performance reports regularly.<br />\r\n&bull; Ensuring high-quality SEO content.<br />\r\n&bull; Creating Backlink, articles and directory posting, press releases, etc.<br />\r\n&bull; Apply knowledge of PPC programs and optimize data gathered from both organic and paid sources.</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 1, 1),
(13, '2024-07-09 11:51:38', '9EWPtu', 'We’re Hiring | SEO Expert | Adajan Surat', '<p>We&rsquo;re Hiring SEO Expert | Adajan, Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 1 Year</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Using Google Analytics to conduct performance reports regularly.<br />\r\n&bull; Ensuring high-quality SEO content.<br />\r\n&bull; Creating Backlink, articles and directory posting, press releases, etc.<br />\r\n&bull; Apply knowledge of PPC programs and optimize data gathered from both organic and paid sources.</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 1, 1),
(14, '2024-07-09 11:51:38', '9EWPtu', 'We’re Hiring | SEO Expert | Adajan Surat', '<p>We&rsquo;re Hiring SEO Expert | Adajan, Surat</p>\r\n\r\n<p>✅ Eligibility:<br />\r\n&bull; Qualification &ndash; Graduate<br />\r\n&bull; Experience &ndash; 1 Year</p>\r\n\r\n<p>✅ Job Role:<br />\r\n&bull; Using Google Analytics to conduct performance reports regularly.<br />\r\n&bull; Ensuring high-quality SEO content.<br />\r\n&bull; Creating Backlink, articles and directory posting, press releases, etc.<br />\r\n&bull; Apply knowledge of PPC programs and optimize data gathered from both organic and paid sources.</p>\r\n\r\n<p>✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 0, 0),
(15, '2024-09-10 15:57:17', 'tYN93i', 'We\'re Hiring | Chartered Accountant | Adajan Surat', '<p>We&rsquo;re Hiring Chartered Accountant | Adajan, Surat<br />\r\n<br />\r\n✅ Eligibility:<br />\r\n&bull; Qualified Chartered Accountant<br />\r\n&bull; Experience &ndash; 30-50k per month<br />\r\n<br />\r\n✅ Required Knowledge:<br />\r\n&bull;&nbsp;TDS<br />\r\n&bull;&nbsp;Taxation<br />\r\n&bull;&nbsp;GST<br />\r\n&bull;&nbsp;Accounting<br />\r\n&bull;&nbsp;Management Reporting<br />\r\n<br />\r\n✅ Note:<br />\r\n&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday)..<br />\r\n<br />\r\n✅ Company Location:<br />\r\n128, 1st Floor Green Elina Complex, Opp. Varun Circle, Anand Mahal Road, Adajan, Surat, Gujarat - 395009.<br />\r\nShare your CV at hr@kreditsuvidha.in&nbsp;| +91 97125 63577</p>', 0, 0),
(16, '2024-09-10 16:45:14', 'hDN5K0', 'We’re Hiring | Google Ads | Adajan Surat', '<p>We&rsquo;re Hiring | Google Ads | Adajan Surat</p>\r\n\r\n<p>✅ Eligibility:</p>\r\n\r\n<p>&bull; Min. Qualification &ndash; Graduate.<br />\r\n&bull;&nbsp;Experience &ndash; 2 Years.<br />\r\n&nbsp;</p>\r\n\r\n<p>✅ Job Role:</p>\r\n\r\n<p>&bull; Plan, create and manage PPC campaigns..<br />\r\n&bull; Be involved in keyword selection and audience targeting.<br />\r\n&bull; Generating leads and sales using Google Adwords.<br />\r\n&bull; Manage the strategy and setup of all paid campaigns.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Note:</p>\r\n\r\n<p>&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.<br />\r\n&bull; Job Timing &ndash; 9:30 AM to 6:30 PM (Monday to Saturday).<br />\r\n&nbsp;</p>\r\n\r\n<p>✅ Company Location:</p>\r\n\r\n<p>&bull; 128, Green Elina, 1st Floor, Anand Mahal Road, Adajan, Surat, Gujarat, India - 395009<br />\r\nShare your CV at hr@kreditsuvidha.in | +91 97125 63577</p>', 0, 0),
(17, '2025-04-10 14:20:45', 'xhdG2a', 'We’re Hiring  Back Office Executive Dabholi, Surat', '<p>✅ Eligibility:</p>\r\n\r\n<p>&bull; Qualification &ndash;&nbsp;12th Pass</p>\r\n\r\n<p>&bull; Experience &ndash; 6 months to 1 Year</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Job Role:</p>\r\n\r\n<p>&bull; Handle login work by submitting files to the NBFC/Bank.</p>\r\n\r\n<p>&bull; Manage back-office operations.<br />\r\n<br />\r\n&bull; Maintain proper data on the computer</p>\r\n\r\n<p>&bull; Must use clear speech while communicating.</p>\r\n\r\n<p>&bull; Implement good communication skills for effective interactions.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>✅ Note:</p>\r\n\r\n<p>&bull; Final Selection depends on the candidate&rsquo;s skill &ndash; judged by the company once the interview is done.</p>\r\n\r\n<p>&bull; Job Timing &ndash; 9:30 AM To 6:30 PM (Monday to Saturday).</p>\r\n\r\n<p>✅ Company Location:</p>\r\n\r\n<p>&bull;&nbsp;245, Unique Square, Causeway Dabholi Link Road, Singanpore Shubham K Mart, Katargam, Surat, Gujarat, India - 395004</p>\r\n\r\n<p>Share your CV at hr@kreditsuvidha.in | +91&nbsp;99988 43612</p>', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `career_enquiries`
--

DROP TABLE IF EXISTS `career_enquiries`;
CREATE TABLE IF NOT EXISTS `career_enquiries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `applyfor` varchar(255) NOT NULL,
  `resume` varchar(255) NOT NULL,
  `qualifications` varchar(255) NOT NULL,
  `experience` varchar(255) NOT NULL,
  `keyskills` longtext NOT NULL,
  `city` varchar(256) DEFAULT NULL,
  `server_ip` varchar(256) DEFAULT NULL,
  `isDelete` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cashfree_entry`
--

DROP TABLE IF EXISTS `cashfree_entry`;
CREATE TABLE IF NOT EXISTS `cashfree_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '1=Customer,2=Channel,11=SelfApply,12=Loan Agent, 3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4,21=SA_Offer_5,22=LA_Offer_5,31=SA_OFFER_6,32=LA_OFFER_6,41=SA_OFFER_7,42=LA_OFFER_7	',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `referenceid` varchar(256) DEFAULT NULL,
  `txstatus` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `channel_partners`
--

DROP TABLE IF EXISTS `channel_partners`;
CREATE TABLE IF NOT EXISTS `channel_partners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime DEFAULT NULL,
  `first_name` varchar(155) NOT NULL,
  `last_name` varchar(155) NOT NULL,
  `mobile` varchar(99) NOT NULL,
  `email` varchar(99) NOT NULL,
  `password` text NOT NULL,
  `company_code` varchar(99) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `vat_gst_no` varchar(99) DEFAULT NULL,
  `phone` varchar(99) NOT NULL,
  `website` varchar(155) NOT NULL,
  `address` longtext,
  `city` varchar(99) DEFAULT NULL,
  `state` varchar(99) DEFAULT NULL,
  `pincode` varchar(99) DEFAULT NULL,
  `country` varchar(99) NOT NULL DEFAULT 'IN',
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '1=active,0=deactive',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=no, 1=yes',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cipherpayentry`
--

DROP TABLE IF EXISTS `cipherpayentry`;
CREATE TABLE IF NOT EXISTS `cipherpayentry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL COMMENT '1=Customer,2=Channel,11=SelfApply,12=Loan Agent, 3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4',
  `userid` int NOT NULL,
  `orderid` varchar(99) COLLATE utf8mb3_unicode_ci NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `referenceid` varchar(256) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `txstatus` varchar(99) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `paymentmode` varchar(99) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `click_counts`
--

DROP TABLE IF EXISTS `click_counts`;
CREATE TABLE IF NOT EXISTS `click_counts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `applylink_id` int NOT NULL,
  `counts` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `click_counts`
--

INSERT INTO `click_counts` (`id`, `rec_date`, `user_id`, `applylink_id`, `counts`) VALUES
(1, '2026-04-13 15:09:58', 28, 16, 1),
(2, '2026-04-16 11:48:56', 36, 32, 1),
(3, '2026-04-16 12:05:45', 36, 32, 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact_enquiry`
--

DROP TABLE IF EXISTS `contact_enquiry`;
CREATE TABLE IF NOT EXISTS `contact_enquiry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fullname` varchar(225) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` longtext NOT NULL,
  `server_ip` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_enquiry`
--

INSERT INTO `contact_enquiry` (`id`, `rec_date`, `fullname`, `email`, `mobile`, `subject`, `message`, `server_ip`) VALUES
(1, '2026-03-12 10:14:15', 'santosh', 'santosh123@gmailcom', '9898345467', 'Ok', 'hii', '171.61.165.233'),
(2, '2026-04-07 10:19:58', 'test', 'kreditsuvidha@gmail.com', '6358141826', 'Payent Issue', 'testing kfkjvmcvndnvfvnv', '171.61.161.161'),
(3, '2026-04-08 10:57:29', 'Anita', 'kreditsuvidha@gmail.com', '6358141826', 'Payent Issue', 'testing test', '171.61.161.161');

-- --------------------------------------------------------

--
-- Table structure for table `criteria_list`
--

DROP TABLE IF EXISTS `criteria_list`;
CREATE TABLE IF NOT EXISTS `criteria_list` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `criteria` varchar(99) NOT NULL,
  `isDelete` tinyint NOT NULL DEFAULT '0',
  `isActive` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `criteria_list`
--

INSERT INTO `criteria_list` (`id`, `rec_date`, `criteria`, `isDelete`, `isActive`) VALUES
(1, '2025-04-05 14:14:35', '0-15k (Salaried)', 0, 1),
(2, '2025-04-05 14:14:35', '0-15k (Self Employed)', 0, 1),
(3, '2025-04-05 14:15:41', '15-25k (Salaried)', 0, 1),
(4, '2025-04-05 14:15:41', '15-25k (Self Employed)', 0, 1),
(5, '2025-04-05 14:15:41', '25k Above (Salaried)', 0, 1),
(6, '2025-04-05 14:15:41', '25k Above (Self Employed)', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `enroll_services`
--

DROP TABLE IF EXISTS `enroll_services`;
CREATE TABLE IF NOT EXISTS `enroll_services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `serviceid` int NOT NULL,
  `purchase_date` date NOT NULL,
  `valid_upto` date NOT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `paymentid` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `serviceid` (`serviceid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fb_ads_entry`
--

DROP TABLE IF EXISTS `fb_ads_entry`;
CREATE TABLE IF NOT EXISTS `fb_ads_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int DEFAULT NULL,
  `fbclid` varchar(299) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `send_data` longtext COLLATE utf8mb4_unicode_ci,
  `received_data` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `important_update`
--

DROP TABLE IF EXISTS `important_update`;
CREATE TABLE IF NOT EXISTS `important_update` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tags` varchar(256) NOT NULL,
  `descriptions` longtext NOT NULL,
  `isActive` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `important_update`
--

INSERT INTO `important_update` (`id`, `rec_date`, `tags`, `descriptions`, `isActive`, `isDelete`) VALUES
(1, '2025-02-28 15:58:45', 'hello', '<p><span style=\"font-family:Arial,Helvetica,sans-serif\"><span style=\"font-size:22px\"><strong>Hello Worlds</strong></span></span></p>', 0, 1),
(2, '2025-02-28 17:02:52', 'hello', '<p><span style=\"font-size:22px\"><strong>Hello World</strong></span></p>', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `info_pages`
--

DROP TABLE IF EXISTS `info_pages`;
CREATE TABLE IF NOT EXISTS `info_pages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  `content` longtext,
  `rec_date` datetime NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `info_pages`
--

INSERT INTO `info_pages` (`id`, `slug`, `content`, `rec_date`, `status`) VALUES
(1, 'privacy-policy', '<p dir=\"ltr\">The privacy of every user of kreditsuvidha.in is extremely important to us. This Privacy Policy explains what data and information we collect, how we process and use it, with whom it may be shared, and how we protect and maintain it.</p>\r\n\r\n<p dir=\"ltr\">In the normal course of operating kreditsuvidha.in, personal information may be collected through various sources, including:</p>\r\n\r\n<hr />\r\n<h3 dir=\"ltr\"><strong><span style=\"font-size:20px\">1.Information Provided by You</span></strong><br />\r\n&nbsp;</h3>\r\n\r\n<p>This includes details provided when filling out forms or interacting with the website, such as:</p>\r\n\r\n<ol>\r\n	<li>Name</li>\r\n	<li>Address</li>\r\n	<li>Marital status</li>\r\n	<li>Employment information</li>\r\n	<li>Income details</li>\r\n	<li>Asset information</li>\r\n	<li>Contact details<br />\r\n	&nbsp;</li>\r\n</ol>\r\n\r\n<hr />\r\n<h3 dir=\"ltr\"><span style=\"font-size:18px\"><strong>2.Information Received from Other Sources</strong></span><br />\r\n&nbsp;</h3>\r\n\r\n<p dir=\"ltr\">We may also receive information about you, your accounts, and transactions from third parties such as:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Financial institutions</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Banks or lending partners</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Account custodians</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Brokers or other financial service providers<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">We are committed to protecting all users of kreditsuvidha.in by addressing potential privacy concerns and maintaining appropriate data protection standards.</p>\r\n\r\n<p dir=\"ltr\">This Privacy Policy applies to all information relating to the operations of kreditsuvidha.in, and to any information handled by us in connection with organizations or service providers working with us. It also applies to the use of IT systems, email, internet services, and communication technologies used to operate the platform.</p>\r\n\r\n<p dir=\"ltr\">This policy applies to all users, clients, and employees associated with kreditsuvidha.in (collectively referred to as &ldquo;individuals&rdquo;).</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>3.Jurisdiction</strong></span><br />\r\n&nbsp;</h1>\r\n\r\n<p dir=\"ltr\">Subject to arbitration, the courts and tribunals of Jodhpur shall have exclusive jurisdiction over any disputes, claims, or legal proceedings arising out of the use of kreditsuvidha.in or related services.</p>\r\n\r\n<p dir=\"ltr\">Nothing contained in this clause restricts the right of any lending partner or service provider to initiate legal proceedings in any other competent jurisdiction if required under applicable laws.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>4.How kreditsuvidha.in Protects Your Personal Information</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">kreditsuvidha.in does not sell or trade personal information of its users.</p>\r\n\r\n<p dir=\"ltr\">However, personal information may be shared when necessary to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Process or facilitate services requested by the user</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Assist in evaluating or processing financial service applications</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Maintain or manage user accounts</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Enforce agreements or platform policies<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Personal information may also be disclosed to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Technology or consulting service providers working with us</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Authorized representatives such as legal advisors or trustees</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Regulatory authorities or government bodies when required by law</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Service partners involved in providing requested services</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Access to personal information is restricted only to authorized personnel or permitted third parties who require the information to perform their duties.</p>\r\n\r\n<p dir=\"ltr\">To safeguard personal information, we maintain administrative, technical, and physical security measures consistent with applicable laws in India. These include secured systems, controlled access protocols, and internal confidentiality procedures.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>5.How We Use Your Personal Information</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">The personal information collected through kreditsuvidha.in may be used for purposes including:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Reviewing applications for services or accounts</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Providing and administering services requested by users</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Carrying out internal business operations</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Enforcing agreements and collecting outstanding dues</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Complying with applicable laws and regulatory requirements</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Preventing fraud, financial crime, or misuse of services</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Managing sanctions or regulatory compliance obligations</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Monitoring and improving services offered through the platform</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Providing information about services that may be relevant to you<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Users may opt out of receiving promotional communications by contacting us in writing at info@kreditsuvidha.in.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>6.Sharing Information with Third Parties</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">kreditsuvidha.in does not sell, rent, or trade personally identifiable information to third parties.</p>\r\n\r\n<p dir=\"ltr\">However, information may be shared with trusted third-party partners who assist in:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Operating the website</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Processing service requests</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Supporting business operations<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">These third parties are required to maintain the confidentiality of such information.</p>\r\n\r\n<p dir=\"ltr\">Information may also be disclosed when necessary to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Comply with legal obligations</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Enforce platform policies</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Protect the rights, safety, or property of users or the company<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Non-personally identifiable information may be used for marketing analytics, advertising insights, or general platform improvements.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>7.Security and Confidentiality</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Protecting personal information is a priority for kreditsuvidha.in. We use industry-standard security tools and internal processes to prevent unauthorized access, misuse, or data leakage.</p>\r\n\r\n<p dir=\"ltr\">However, no transmission method over the internet or electronic storage system can guarantee absolute security. While we implement commercially reasonable safeguards, we cannot ensure complete protection against every possible risk.</p>\r\n\r\n<p dir=\"ltr\">If you identify any security vulnerability or suspected data breach, please notify us immediately at: info@kreditsuvidha.in.&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Our team will review and take appropriate action to address the issue.</p>\r\n\r\n<p dir=\"ltr\">Access to user information within the organization is granted strictly on a need-to-know basis, and employees are bound by confidentiality obligations.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>8.Data Accuracy</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Personal data must remain accurate and up to date. Users are encouraged to verify and update their information periodically.</p>\r\n\r\n<p dir=\"ltr\">If any personal information is incorrect or outdated, reasonable steps should be taken to correct or remove it.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>9.Limitation of Liability</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">kreditsuvidha.in shall not be liable for any confusion or loss resulting from actions taken by users based on information available on the platform.</p>\r\n\r\n<p dir=\"ltr\">While efforts are made to maintain uninterrupted website access, we are not responsible for interruptions, delays, or technical issues beyond our control.</p>\r\n\r\n<p dir=\"ltr\">In any event, the total liability related to the use of services shall not exceed the amount paid by the user for the specific service associated with the claim.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>10.Usage of Advertising Identifiers</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">When accessing services through mobile applications or integrated services, certain anonymous advertising identifiers may be collected for analytics or advertising purposes. These may include:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Google Advertising ID (Android devices)</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Apple Advertising Identifier (IDFA for iOS devices)</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">&nbsp;</p>\r\n\r\n<p dir=\"ltr\">These identifiers help improve advertising performance and user analytics.</p>\r\n\r\n<p dir=\"ltr\">Users may reset or disable advertising identifiers through their device settings if they prefer not to receive targeted advertisements.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>11.Compliance with Regulations</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">We periodically review this Privacy Policy to ensure compliance with applicable laws and data protection regulations in India.</p>\r\n\r\n<p dir=\"ltr\">We remain committed to cooperating with regulatory authorities and adhering to legal requirements related to data protection and data transfer.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>12.User Consent</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">By using kreditsuvidha.in, users acknowledge that they have read, understood, and agreed to the terms outlined in this Privacy Policy.</p>\r\n\r\n<p dir=\"ltr\">Continued use of the website constitutes acceptance of the policy.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>13.Grievances</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">For any complaints, questions, or concerns regarding this Privacy Policy, users may contact us at: info@kreditsuvidha.in</p>\r\n\r\n<p dir=\"ltr\">All grievances will be reviewed, and reasonable efforts will be made to resolve them promptly.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>14.Policy Modifications</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">kreditsuvidha.in reserves the right to modify or update this Privacy Policy at any time.</p>\r\n\r\n<p dir=\"ltr\">If significant changes are made, reasonable efforts will be taken to notify users through the website or via communication channels where applicable.</p>\r\n\r\n<p dir=\"ltr\">Users are encouraged to review the policy periodically.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>15.Cookies Policy</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Cookies are small files placed on a user&#39;s device through their web browser with permission. These cookies help recognize browsers and remember certain preferences.</p>\r\n\r\n<p dir=\"ltr\">We use cookies to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Understand user preferences</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Improve website functionality</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Track advertising performance</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Analyze website traffic and interaction<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Cookies help us enhance the overall experience and improve services offered on kreditsuvidha.in.</p>', '2024-01-26 12:27:05', 1),
(2, 'terms-conditions', '<p dir=\"ltr\">In these Terms &amp; Conditions, the words &ldquo;we&rdquo;, &ldquo;our&rdquo;, &ldquo;us&rdquo;, or &ldquo;company&rdquo; refer to Kreditsuvidha and its systems, platforms, and services.<br />\r\nThe words &ldquo;you&rdquo;, &ldquo;your&rdquo;, or &ldquo;user&rdquo; refer to any individual accessing, registering, or using the website kreditsuvidha.in.</p>\r\n\r\n<p dir=\"ltr\">These Terms &amp; Conditions apply to customers, users, referral partners, employees, and visitors accessing the website kreditsuvidha.in. By accessing or using this website, you agree to comply with these Terms &amp; Conditions.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>1. Acceptance of Terms</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">By accessing or using kreditsuvidha.in, you confirm that:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">You have read and understood these Terms &amp; Conditions.</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">You agree to comply with all policies mentioned on the website.</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">You accept that the company may update or modify these terms at any time.</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Continued use of the website will be considered acceptance of updated terms.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>2. Information Provided by Users</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Users may provide personal and financial information, including but not limited to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Name</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Address</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Contact details</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Employment information</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Income details</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Financial and banking information<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">This information may be used for:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Evaluating eligibility</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Processing loan-related services</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Communication regarding services</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Compliance and verification purposes<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Users must ensure that all information provided is accurate and authentic.</p>\r\n\r\n<p dir=\"ltr\">Providing false or misleading information may lead to service rejection or legal action.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>3. Loan Services Disclaimer</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Kreditsuvidha is a digital financial services platform that assists users in applying for loans through partnered financial institutions or NBFCs.</p>\r\n\r\n<p dir=\"ltr\">Important points:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Kreditsuvidha does not guarantee loan approval.<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Loan approval depends entirely on:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Customer profile</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Documents submitted</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Credit score</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Bank/NBFC policies<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">The company only facilitates the loan application and consultation process.</p>\r\n\r\n<p dir=\"ltr\">Final decisions regarding loan sanction, approval, interest rate, tenure, and disbursement are made solely by the bank or NBFC.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>4. Pre-Approved Loan Offers</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">The Pre-Approved Loan Offers displayed on kreditsuvidha.in are tentative and system-generated based on information entered by the user.</p>\r\n\r\n<p dir=\"ltr\">These offers are:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Indicative only</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Not a final loan approval</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Subject to verification by financial institutions<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Final loan approval depends on:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Customer documentation</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Credit evaluation</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Bank or NBFC policies<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Example:</p>\r\n\r\n<p dir=\"ltr\">If a user enters:</p>\r\n\r\n<p dir=\"ltr\">Monthly Income: ₹1,00,000<br />\r\nExisting EMI: ₹35,000</p>\r\n\r\n<p dir=\"ltr\">The system may estimate a tentative loan eligibility based on financial ratios used by lenders.</p>\r\n\r\n<p dir=\"ltr\">However, the final loan amount and approval may differ after lender verification.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>5. Service Scope</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Kreditsuvidha provides services including but not limited to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Loan eligibility assessment</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Loan consultation support</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Online loan application facilitation</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Communication with financial partners</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Process updates via portal or communication channels<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">The company may submit loan applications to multiple financial institutions where the user profile meets eligibility criteria.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>6. Responsibilities of the User</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Users agree to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Provide correct and genuine information</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Submit authentic documents</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Respond to verification calls or requests</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Follow lender requirements and procedures<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Failure to comply may result in:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Application rejection</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Account suspension</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Service termination</p>\r\n	</li>\r\n</ol>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>7. Fraudulent Documents</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">If any user submits:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Fake documents</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Misleading information</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Fraudulent financial details<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">The company reserves the right to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Terminate the service</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Report the issue to financial institutions</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Initiate legal action if required</p>\r\n	</li>\r\n</ol>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>8. Third-Party Payment and Services</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Payments made through the website may be processed using third-party payment gateways.</p>\r\n\r\n<p dir=\"ltr\">The company will activate services only after successful payment confirmation.</p>\r\n\r\n<p dir=\"ltr\">If payment is:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Deducted but not received by the company due to gateway issues</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Delayed due to bank processing<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Then resolution will depend on payment gateway or bank rules and timelines.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>9. Communication and Support</strong></span></h1>\r\n\r\n<p dir=\"ltr\">Users may contact the company for support via:</p>\r\n\r\n<p>&nbsp; &nbsp; &nbsp; ● Email: info@kreditsuvidha.in</p>\r\n\r\n<p>&nbsp; &nbsp; &nbsp; ● Contact Number: +91-9983933307</p>\r\n\r\n<p dir=\"ltr\">Customer support is available during business hours.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>10. Marketing and Promotional Content</strong></span></h1>\r\n\r\n<p dir=\"ltr\">&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Promotional messages, advertisements, and website content may include statements such as:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Fast loan processing</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Instant loan eligibility</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Quick approvals<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">These messages are promotional in nature.</p>\r\n\r\n<p dir=\"ltr\">Actual loan processing time and approval depend on:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Lender policies</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Document verification</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Customer profile</p>\r\n	</li>\r\n</ol>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>11. Intellectual Property</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">All content on kreditsuvidha.in, including:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Website design</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Business processes</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Logos</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Content</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Software systems<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">are the intellectual property of the company.</p>\r\n\r\n<p dir=\"ltr\">Unauthorized copying, reproduction, or misuse may result in legal action.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>12. Limitation of Liability</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Kreditsuvidha shall not be responsible for:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Loan rejection by lenders</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Misuse of information by third parties</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Fraud conducted outside the platform</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Delays caused by banks or financial institutions</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Technical interruptions or website downtime<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">Users access and use the website at their own discretion and risk.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>13. Jurisdiction</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Any legal disputes related to the services or website shall fall under the exclusive jurisdiction of courts located in Jodhpur.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>14. Eligibility</strong></span></h1>\r\n\r\n<p dir=\"ltr\">&nbsp;</p>\r\n\r\n<p dir=\"ltr\">Users must be 18 years or older to access and use the services offered on <a href=\"http://kreditsuvidha.in\">kreditsuvidha.in</a>.</p>\r\n\r\n<p dir=\"ltr\">By using the website, you confirm that you meet this requirement.</p>\r\n\r\n<p dir=\"ltr\">&nbsp;</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>15. Changes to Terms</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">The company reserves the right to:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Modify</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Update</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">Revise<br />\r\n	&nbsp;</p>\r\n	</li>\r\n</ol>\r\n\r\n<p dir=\"ltr\">these Terms &amp; Conditions at any time.</p>\r\n\r\n<p dir=\"ltr\">Users are responsible for reviewing the latest version available on the website.</p>\r\n\r\n<hr />\r\n<h1 dir=\"ltr\"><span style=\"font-size:18px\"><strong>16. Final Agreement</strong></span></h1>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p dir=\"ltr\">By accessing, registering, or using kreditsuvidha.in, you confirm that:</p>\r\n\r\n<ol>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">You have read and understood the Terms &amp; Conditions</p>\r\n	</li>\r\n	<li dir=\"ltr\">\r\n	<p dir=\"ltr\">You accept them without limitation</p>\r\n	</li>\r\n</ol>\r\n\r\n<p>You agree to comply with all policies mentioned on the website</p>', '2024-01-26 12:27:05', 1),
(3, 'disclaimer', '<p dir=\"ltr\">The website <strong>Kreditsuvidha </strong>available at <a href=\"http://kreditsuvidha.in\">kreditsuvidha.in</a>&nbsp;is operated and presented for<strong> general informational and service facilitation purposes only</strong>. By accessing or using the Website, users acknowledge and agree to the terms outlined in this disclaimer.</p>\r\n\r\n<p dir=\"ltr\"><strong>Kreditsuvidha </strong>does not provide any guarantee or representation, whether express or implied, regarding the <strong>accuracy, reliability, completeness, suitability, or timeliness</strong> of the information, services, or content displayed on the Website. All information and materials are provided on an<strong> &ldquo;as available&rdquo; </strong>basis and may be modified or updated without prior notice.</p>\r\n\r\n<p dir=\"ltr\">Nothing on the <strong>Kreditsuvidha </strong>Website should be interpreted as<strong> legal, financial, tax, investment, or professional advice.</strong> Users are encouraged to independently assess the information provided and exercise their own judgment before making any financial or transactional decisions.</p>\r\n\r\n<p dir=\"ltr\">By using the <strong>Kreditsuvidha </strong>Website, you acknowledge that you are accessing and utilizing the services <strong>at your own discretion and risk</strong>. Kreditsuvidha shall not be responsible for any outcomes, losses, or decisions made based on the information available on the Website.</p>\r\n\r\n<p dir=\"ltr\">The content available on the Website must <strong>not be interpreted as a solicitation, recommendation, endorsement, or offer</strong> by <strong>Kreditsuvidha </strong>to purchase, sell, or deal in any financial product or instrument in any jurisdiction where such activity may be restricted or unlawful.</p>\r\n\r\n<p dir=\"ltr\"><strong>Kreditsuvidha </strong>operates as a <strong>service facilitation platform</strong> and does not assume ownership, responsibility, or liability for any transactions, agreements, or arrangements that may occur between users and third-party financial institutions or lenders.</p>\r\n\r\n<p dir=\"ltr\">Users further acknowledge that after submitting their details on the <strong>Kreditsuvidha </strong>Website for any purpose, the company will <strong>not be responsible for any misuse of such information caused by external or unauthorized factors beyond its control</strong>.</p>\r\n\r\n<p>Users are advised to review the<strong> Terms &amp; Conditions, Privacy Policy, and other applicable policies </strong>available on the Website before using the services offered by <strong>Kreditsuvidha</strong>.</p>', '2024-01-26 12:27:54', 1),
(4, 'refund-policy', '<h3 dir=\"ltr\"><span style=\"font-size:18px\"><strong>Eligibility for Refund Requests</strong></span></h3>\r\n\r\n<p>Customers may request a refund under the following conditions:<br />\r\n&nbsp;</p>\r\n\r\n<p dir=\"ltr\"><strong>1. Refund Request Within 48 Hours</strong><br />\r\nA refund request must be submitted within 48 hours of purchasing the subscription plan by sending an email from the registered email address to <a href=\"mailto:info@kreditsuvidha.in?subject=Refund%20Regarding\">info@kreditsuvidha.in</a>.</p>\r\n\r\n<p dir=\"ltr\">Once the request is verified and approved, the refund will be initiated using the same payment method used during the original transaction. Depending on the banking network or payment gateway timelines, the refunded amount may take 7&ndash;8 working days to reflect in the customer&rsquo;s account.</p>\r\n\r\n<hr />\r\n<p dir=\"ltr\"><strong>2. Language Communication Limitation</strong><br />\r\nIf a customer is unable to communicate with the company in English, Hindi, or Gujarati, they may request cancellation and apply for a refund within 48 hours of purchasing the subscription plan.</p>\r\n\r\n<hr />\r\n<p dir=\"ltr\"><strong>3. Service Availability Limitation</strong><br />\r\nIn certain regions or locations, the company&rsquo;s services may not be operational. If a customer from such a location has purchased a subscription plan, they may submit a refund request within 48 hours of the purchase.</p>\r\n\r\n<hr />\r\n<h3 dir=\"ltr\"><span style=\"font-size:18px\"><strong>Need Assistance?</strong></span></h3>\r\n\r\n<p dir=\"ltr\">For any questions or clarification regarding this policy, customers may reach out to our support team:</p>\r\n\r\n<p>● By email: <a href=\"mailto:info@kreditsuvidha.in?subject=Refund%20Regarding\">info@kreditsuvidha.in</a><br />\r\n● By call: <a href=\"tel:+919983933304\">+91 99839 33304</a><br />\r\n● Support Hours<strong>: </strong>10:00 AM &ndash; 5:00 PM (Business Days Only)</p>', '2024-01-26 12:27:54', 1),
(5, 'welcome-message', '<h1 dir=\"ltr\">&nbsp;</h1>\r\n\r\n<h4 dir=\"ltr\" style=\"text-align:center\"><span style=\"font-size:16px\"><strong>Happy Ganesh Visarjan</strong></span></h4>\r\n\r\n<h4 dir=\"ltr\" style=\"text-align:center\"><br />\r\n<span style=\"font-size:14px\">Hello, Our Office will Remain closed on 06/09/2025 due to Ganesh Visarjan&nbsp;Thanks, kreditsuvidha</span></h4>', '2024-02-23 06:00:52', 2),
(6, 'account-message', '<p style=\"text-align:center\"><strong>Happy Holi</strong><strong> </strong><br />\r\nHello, our Office will remain closed on 14/03/2025 due to Holi Thanks,kreditsuvidha</p>', '2024-02-23 06:50:30', 1),
(7, 'sa_facebookdomain', '#', '2024-02-23 07:10:20', 1),
(8, 'sa_facebookpixelkey', '#', '2024-02-23 07:10:20', 1),
(9, 'sa_facebookaccesstoken', '#', '2024-02-23 07:10:45', 1),
(10, 'sa_facebookeventname', '#', '2024-02-23 07:11:04', 1),
(11, 'sa_facebookeventid', '#', '2024-02-23 07:11:19', 1),
(12, 'la_facebookdomain', '#', '2024-11-21 08:37:01', 1),
(13, 'la_facebookpixelkey', '#', '2024-11-21 08:37:01', 1),
(14, 'la_facebookaccesstoken', '#', '2024-11-21 08:37:01', 1),
(15, 'la_facebookeventname', '#', '2024-11-21 08:37:01', 1),
(16, 'la_facebookeventid', '#', '2024-11-21 08:37:01', 1),
(17, 'sa-wp-remarketing', '#', '2025-02-27 20:11:42', 1),
(18, 'sa-wp-getoffer', '#', '2025-02-27 20:11:42', 1),
(19, 'sa-wp-payment-success', '#', '2025-02-27 20:11:42', 1),
(20, 'sa-wp-username-password', '#', '2025-02-27 20:11:42', 1),
(21, 'la-wp-remarketing', '#', '2025-02-27 20:11:42', 1),
(22, 'la-wp-getoffer', '#', '2025-02-27 20:11:42', 1),
(23, 'la-wp-payment-success', '#', '2025-02-27 20:11:42', 1),
(24, 'la-wp-username-password', '#', '2025-02-27 20:11:42', 1),
(25, 'self-apply', NULL, '2025-03-13 22:20:08', 1),
(26, 'loan-agent', NULL, '2025-03-13 22:20:08', 1),
(27, 'sa-senderid', '#', '2025-05-21 20:29:37', 1),
(28, 'la-senderid', '#', '2025-05-21 20:29:37', 1),
(29, 'common-senderid', '#', '2025-05-21 20:31:39', 1),
(30, 'sa-senderid-otp', '#', '2025-05-21 20:29:37', 1),
(31, 'la-senderid-otp', '#', '2025-05-21 20:29:37', 1),
(32, 'lat-senderid', '#', '2025-07-24 09:49:41', 1),
(33, 'lat-senderid-otp', '#', '2025-07-24 09:49:41', 1),
(34, 'lat_facebookdomain', '#', '2025-08-02 10:51:01', 1),
(35, 'lat_facebookpixelkey', '#', '2025-08-02 10:50:51', 1),
(36, 'lat_facebookaccesstoken', '#', '2025-08-02 10:51:50', 1),
(37, 'lat_facebookeventname', '#', '2025-08-02 10:52:00', 1),
(38, 'lat_facebookeventid', '#', '2025-08-02 10:53:20', 1);

-- --------------------------------------------------------

--
-- Table structure for table `interakt_settings`
--

DROP TABLE IF EXISTS `interakt_settings`;
CREATE TABLE IF NOT EXISTS `interakt_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `product` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'SA, LA',
  `type` varchar(199) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'remarketing, getoffer, pgsuccess,pgfailed',
  `template_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `img_url` text COLLATE utf8mb4_unicode_ci,
  `api_key` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `interakt_settings`
--

INSERT INTO `interakt_settings` (`id`, `rec_date`, `product`, `type`, `template_name`, `img_url`, `api_key`) VALUES
(1, '2025-06-24 18:09:01', 'SA', 'remarketing', '#', '#', '#'),
(2, '2025-06-24 18:09:01', 'LA', 'remarketing', '#', '#', '#'),
(3, '2025-06-24 18:13:32', 'SA', 'getoffer', '#', '#', '#'),
(4, '2025-06-24 18:14:15', 'LA', 'getoffer', '#', '#', '#'),
(5, '2025-07-18 20:59:04', 'SA', 'blog', '#', '#', '#'),
(6, '2025-07-24 18:24:58', 'LAT', 'getoffer', '#', '#', '#'),
(7, '2025-08-07 18:28:24', 'LAT', 'remarketing', '#', '#', '#');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
CREATE TABLE IF NOT EXISTS `invoices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `userid` int NOT NULL,
  `cardid` int NOT NULL,
  `inv_prefix` varchar(55) DEFAULT NULL,
  `inv_number` int DEFAULT NULL,
  `inv_date` date NOT NULL,
  `inv_price` double NOT NULL DEFAULT '0',
  `inv_cgst` double NOT NULL DEFAULT '0',
  `inv_sgst` double NOT NULL DEFAULT '0',
  `inv_igst` double NOT NULL DEFAULT '0',
  `inv_grandtotal` double NOT NULL DEFAULT '0',
  `remarks` longtext,
  `is_refund` tinyint NOT NULL DEFAULT '0' COMMENT '0=not, 1=refund',
  `isdelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=active,1=delete',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loanstatus`
--

DROP TABLE IF EXISTS `loanstatus`;
CREATE TABLE IF NOT EXISTS `loanstatus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `statusname` varchar(256) NOT NULL,
  `priorityno` int NOT NULL DEFAULT '1',
  `colorclass` varchar(50) NOT NULL,
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `loanstatus`
--

INSERT INTO `loanstatus` (`id`, `rec_date`, `statusname`, `priorityno`, `colorclass`, `isDelete`) VALUES
(1, '2020-10-13 19:30:40', 'Approved', 2, 'success', 0),
(2, '2020-10-13 19:30:40', 'Rejected', 3, 'danger', 0),
(3, '2020-10-13 19:30:40', 'In Process', 1, 'info', 0),
(4, '2021-08-28 08:03:33', 'Query Process', 4, 'warning', 0),
(5, '2021-10-29 05:37:03', 'File Reopen', 5, 'info', 0),
(6, '2022-06-03 09:50:19', 'Verification', 1, 'success', 0),
(7, '2025-05-19 14:00:40', 'Service Calls', 1, 'info', 0),
(8, '2025-05-19 14:00:40', 'Initiated Calls', 1, 'primary', 0),
(9, '2025-05-19 14:00:51', 'Other Calls', 1, 'warning', 0),
(10, '2025-05-19 14:01:49', 'Closed', 1, 'danger', 0),
(11, '2025-07-18 15:04:21', 'Account Closed', 1, 'danger', 0);

-- --------------------------------------------------------

--
-- Table structure for table `loanstatus_remarks`
--

DROP TABLE IF EXISTS `loanstatus_remarks`;
CREATE TABLE IF NOT EXISTS `loanstatus_remarks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `title` varchar(256) NOT NULL,
  `remarks` longtext NOT NULL,
  `statusid` int NOT NULL DEFAULT '0',
  `isDelete` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `loanstatus_remarks`
--

INSERT INTO `loanstatus_remarks` (`id`, `rec_date`, `title`, `remarks`, `statusid`, `isDelete`) VALUES
(1, '2025-05-19 14:04:13', 'Other Calls', '<p>Dear Customer,&nbsp;</p>\r\n\r\n<p>We deeply thank you for calling us and letting us offer our services to you!&nbsp;</p>\r\n\r\n<p>We hope you will follow the guidance offered by our Loan Agent and apply for a personal loan seamlessly!&nbsp;</p>\r\n\r\n<p>In case you need any further assistance, please reach out to your Consultant by calling on {var_consultant_number} from Monday-Saturday (between 10 am to 5 pm &ndash; only business days).&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Thanks,&nbsp;<br />\r\nkreditsuvidha</p>\r\n', 0, 0),
(2, '2026-03-26 15:29:18', 'Customer Initiated Call', 'Dear Customer,\r\n\r\nThank you for contacting Kreditsuvidha and giving us the opportunity to assist you.\r\n\r\nWe hope the information and guidance provided by our consultant will help you move forward smoothly with your loan application.\r\n\r\nIf you have any further questions, please contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 8, 0),
(3, '2026-03-26 15:42:15', 'Consultation Provided', 'Dear Customer,\r\n\r\nThank you for taking the time to speak with our loan consultant.\r\n\r\nWe hope the guidance shared during the conversation will assist you in proceeding smoothly with your loan application process.\r\n\r\nIf you require any additional assistance, please feel free to contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 7, 0),
(4, '2026-03-26 15:30:42', 'Call Back Later', 'Dear Customer,\r\n\r\nOur loan consultant attempted to connect with you today as part of the service process. As you mentioned that you were unavailable at the time and requested a callback, we have scheduled a follow-up call as per your preferred availability.\r\n\r\nWe look forward to assisting you further.\r\n\r\nIf you have any questions in the meantime, you may contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 9, 0),
(5, '2026-03-26 15:30:58', 'Language Issue', 'Dear Customer,\r\n\r\nOur loan consultant attempted to contact you as part of the service process; however, the discussion could not continue due to communication or language difficulties.\r\n\r\nWe request that a trusted person or representative contact us on your behalf within 24–48 hours at +91-9983933307, between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).', 9, 0),
(6, '2025-05-19 14:11:14', 'Not Interested / Do Not Disturb', '<p>Dear Customer,&nbsp;</p>\r\n\r\n<p>Greetings from kreditsuvidha!&nbsp;</p>\r\n\r\n<p>As part of our service, our Loan Agent called you today, but you conveyed to us that you are not very much interested in taking our services and don&rsquo;t want us to disturb you.&nbsp;</p>\r\n\r\n<p>Though we acknowledge that you don&rsquo;t want us to call you to offer our services, it would have been great for us if we were given the opportunity to serve you!&nbsp;</p>\r\n\r\n<p>Nevertheless, in case you have a query, you can easily reach out to your Consultant by calling on {var_consultant_number} from Monday-Saturday (between 10 am to 5 pm &ndash; only business days).&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Thanks,&nbsp;<br />\r\nkreditsuvidha</p>\r\n', 7, 0),
(7, '2025-05-19 14:11:14', 'Login Process Done (by customer)', '<p>Dear Customer,&nbsp;</p>\r\n\r\n<p>It was amazing conversing with you!&nbsp;</p>\r\n\r\n<p>We always take pride in offering effective services to our customers! Hence, we&rsquo;re super-glad today that with the help of our consultation and guidance, you were able to apply for a loan in our affiliated NBFC(s)!&nbsp;</p>\r\n\r\n<p>We look forward to serving you even further.&nbsp;</p>\r\n\r\n<p>In case you have a query, you can easily reach out to your Consultant by calling on {var_consultant_number} from Monday-Saturday (between 10 am to 5 pm &ndash; only business days).&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Thanks,<br />\r\nkreditsuvidha</p>', 7, 0),
(8, '2026-03-26 15:36:50', 'No Reply / Not Reachable', 'Dear Customer,\r\n\r\nOur loan consultant attempted to reach you; however, your phone number was either switched off or not reachable at the time.\r\n\r\nKindly contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only) so that we can continue assisting you.\r\n\r\nThank you,\r\n Kreditsuvidha', 9, 0),
(9, '2025-05-20 13:16:04', 'Creditworthiness Improvement Guidelines pdf sent.', '<p>Creditworthiness Improvement Guidelines pdf sent.</p>', 0, 0),
(10, '2026-03-26 15:41:50', 'Pleasure Serving You!', '<p>Dear Customer, We hope our services guided you well. If you\'ve any queries, kindly call on 9983933307 Monday-Saturday between 10 am - 5 pm on business days. Thanks, kreditsuvidha</p>', 10, 0),
(11, '2026-03-26 15:42:35', 'Looking forward to serving you!', '<p>Dear Customer, it would have been great if you would have given us the opportunity to serve you. Nevertheless, we really hope you will avail our services in future. If you\'ve any queries, kindly call on 9983933307Monday-Saturday between 10 am - 5 pm on business days. Thanks, kreditsuvidha</p>', 10, 0),
(12, '2025-07-18 15:09:04', 'Successful Customer Verification', '<p>Dear Customer,\nIt was great speaking with you!\n\nWe’re glad to inform you that you’ve successfully inched closer towards making the most of our services!\n\nWe really wish our services help you abundantly!\n\nThanks,\nkreditsuvidha</p>', 6, 0),
(13, '2026-03-26 15:43:48', 'Login Process Done (by customer)', 'Dear Customer,\r\n\r\nIt was a pleasure speaking with you.\r\n\r\nWe are glad to have assisted you with the consultation and application process through our partnered lending institutions. Thank you for choosing our platform.\r\n\r\nIf you require any further assistance, please feel free to contact your consultant at +91-{#VAR#} between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 6, 0),
(14, '2026-03-26 15:41:07', 'Customer Initiated Call', '<p>Dear Customer,\r\nThanks for calling us and allowing us to serve you!\r\n\r\nWe hope you will follow the guidance offered by our Loan Expert and apply for a personal loan seamlessly!\r\n\r\nIn case you need any further assistance, please reach out to our Loan Expert by calling on +91 9983933307 from Monday-Saturday (between 10 am to 5 pm – only business days).\r\n\r\nThanks,\r\nkreditsuvidha</p>', 6, 0),
(15, '2025-07-18 16:25:25', 'Documents Pending. Kindly Submit.', '<p>Dear Customer,</p>\n<p>Hope you’re doing well.</p>\n \n<p>As per our previous conversation, you requested us to login your file to apply for a loan – for which you were to share the required documents with us.</p>\n \n<p>We request you to share the required documents at the earliest (preferably within 3 days) so that we can take your loan application forward.</p>\n \n<p>Please share the documents through WhatsApp on {var_consultant_number}.</p>\n \n<p>Thanks,\nkreditsuvidha</p>', 9, 0),
(16, '2025-07-18 16:35:30', 'Service Provision Period Ends', '<p>Dear Customer,\r\n\r\nIt would have been great if you had given us the opportunity to serve you.\r\n\r\nNevertheless, we really hope you will avail our services in future.\r\n\r\nIf you\'ve any queries, kindly call on 9724206519 Monday-Saturday between 10 am - 5 pm on business days.\r\n\r\nThanks,\r\nkreditsuvidha</p>', 11, 0),
(17, '2025-07-18 16:38:39', 'Consultation Provided To Customer', '<p>Dear Customer,\r\nIt was great speaking to you!\r\n\r\nWe hope you will follow the guidance offered by our Loan Expert and apply for a personal loan seamlessly!\r\n\r\nIn case you need any further assistance, please reach out to our Loan Expert by calling on +91 97242 06519 from Monday-Saturday (between 10 am to 5 pm – only business days).\r\n\r\nThanks,\r\nkreditsuvidha</p>', 11, 0),
(18, '2026-03-26 15:25:40', 'Customer Not Interested / Do Not Disturb Conveyed by Customer', 'Dear Customer,\r\n\r\nGreetings from Kreditsuvidha.\r\n\r\nOur loan consultant contacted you as part of our service process, and we understand that you are currently not interested in proceeding or receiving further communication.\r\n\r\nWe respect your preference. However, if you require assistance or wish to explore our services in the future, you may contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 11, 0),
(19, '2025-07-18 16:42:07', 'Customer Requested Call Back Later', '<p>Dear Customer,\r\nIt was so good to connect with you!\r\n\r\nOur Loan Expert called you today as part of our service. As you conveyed to us that you were busy/not able to talk at that moment, and wanted us to call you later; we would like to inform you that we have scheduled a call at your preferred time.\r\n\r\nLooking forward to assisting you very soon!\r\n\r\nIn case you have a query, you can easily reach out to our Loan Expert by calling on +91 97242 06519 from Monday-Saturday (between 10 am to 5 pm – only business days).\r\n\r\nThanks,\r\nkreditsuvidha</p>', 11, 0),
(20, '2026-03-26 15:40:46', 'Customer Language Barrier', '<p>Dear Customer,\r\nGreetings from kreditsuvidha!\r\n\r\nAs part of our service, our Loan Expert called you today, but things couldn’t go further as there was unclear or non-understandable communication/language from your end.\r\n\r\nNo worries! We kindly suggest you make a trusted person/third-party call on your behalf and communicate in an understandable language/manner. The call can be made on +91 9983933307 from Monday-Saturday (between 10 am to 5 pm – only business days).\r\n\r\nThanks,\r\nkreditsuvidha</p>', 11, 0),
(21, '2026-03-26 15:40:00', 'Customer Not Answering / Customer Not Reachable', '<p>Dear Customer,\r\n\r\nOur Loan Expert tried calling you today, but it seems either you were not reachable or were not able to answer our call.\r\n\r\nDon’t worry! You can easily reach out to our Loan Expert by calling on +91 9983933307 from Monday-Saturday (between 10 am to 5 pm – only business days).\r\n\r\nThanks,\r\nkreditsuvidha</p>', 11, 0),
(22, '2025-08-22 19:25:25', 'It’s Great To Help You!', '<p>Dear Customer,\nGreetings from kreditsuvidha!\nWhen our valuable customers benefit from our services, we truly feel the best!\nIt was amazing serving you and we hope that in the future, you will give us the opportunity to serve you again.\nThanks,\nkreditsuvidha</p>', 10, 0),
(23, '2025-08-22 19:25:25', 'It’s Great To Help You!', '<p>\nDear Customer,\nGreetings from kreditsuvidha!\n \nWhen our valuable customers benefit from our services, we truly feel the best!\n \nIt was amazing serving you and we hope that in the future, you will give us the opportunity to serve you again.\n \nThanks,\nkreditsuvidha\n</p>', 11, 0),
(24, '2026-03-26 15:31:43', 'Not Interested/Do Not Disturb', 'Dear Customer,\r\n\r\nGreetings from Kreditsuvidha.\r\n\r\nOur loan consultant contacted you as part of our service process, and we understand that you are currently not interested in proceeding or receiving further communication.\r\n\r\nWe respect your preference. However, if you require assistance or wish to explore our services in the future, you may contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 10, 0),
(25, '2026-03-26 15:31:27', 'Miss call', 'Dear Customer,\r\n\r\nWe noticed that you attempted to contact us. Thank you for reaching out to Kreditsuvidha.\r\n\r\nIf you still require assistance or wish to proceed with the application process, please contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 3, 0),
(26, '2026-03-26 15:34:00', 'Login process', 'Dear Customer,\r\n\r\nIt was a pleasure speaking with you.\r\n\r\nWe are glad to have assisted you with the consultation and application process through our partnered lending institutions. Thank you for choosing our platform.\r\n\r\nIf you require any further assistance, please feel free to contact your consultant at +91-9983933307 between 10:00 AM and 5:00 PM (Monday to Saturday – Business Days Only).\r\n\r\nThank you,\r\n Kreditsuvidha', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `loan_applications`
--

DROP TABLE IF EXISTS `loan_applications`;
CREATE TABLE IF NOT EXISTS `loan_applications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `userid` int NOT NULL DEFAULT '0',
  `loan_amount` bigint NOT NULL DEFAULT '0',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '0=none, 1=salaried, 2=selfemployed',
  `loan_type` tinyint NOT NULL DEFAULT '1' COMMENT '1 = personal loan, 2 = business loan',
  `monthly_income` varchar(255) NOT NULL DEFAULT '0',
  `cibilscore` int NOT NULL DEFAULT '0',
  `loan_purpose` varchar(255) NOT NULL DEFAULT 'Personal Use',
  `currentemi` bigint NOT NULL DEFAULT '0',
  `emibounce` tinyint NOT NULL DEFAULT '0' COMMENT '0=no, 1=yes',
  `application_number` varchar(99) DEFAULT NULL,
  `loantenure` int NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=New, 2=Approve, 3=Reject',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=active, 1=delete',
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_application_status`
--

DROP TABLE IF EXISTS `loan_application_status`;
CREATE TABLE IF NOT EXISTS `loan_application_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `applicationid` int NOT NULL,
  `statusid` int NOT NULL,
  `statusdate` date DEFAULT NULL,
  `bankid` int NOT NULL,
  `loanamount` int DEFAULT NULL,
  `loanroi` varchar(256) DEFAULT NULL,
  `loanterms` varchar(256) DEFAULT NULL,
  `processfees` int DEFAULT NULL,
  `insurance` varchar(256) DEFAULT NULL,
  `monthlyemi` int DEFAULT NULL,
  `remarks` longtext NOT NULL,
  `sanction_letter` longtext,
  `staffid` int NOT NULL,
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_applied_history`
--

DROP TABLE IF EXISTS `loan_applied_history`;
CREATE TABLE IF NOT EXISTS `loan_applied_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `userid` int NOT NULL,
  `bankid` int NOT NULL,
  `loan_amount` varchar(299) NOT NULL,
  `loan_tenure` varchar(255) NOT NULL,
  `loan_rate` varchar(255) NOT NULL,
  `loan_emi` varchar(255) NOT NULL,
  `isDelete` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lyra_entry`
--

DROP TABLE IF EXISTS `lyra_entry`;
CREATE TABLE IF NOT EXISTS `lyra_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '1=Customer,2=Channel,11=SelfApply,12=Loan Agent, 3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `transactionid` varchar(256) DEFAULT NULL,
  `statuscode` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `membership_orders`
--

DROP TABLE IF EXISTS `membership_orders`;
CREATE TABLE IF NOT EXISTS `membership_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int NOT NULL,
  `registration_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `card_number` varchar(256) NOT NULL,
  `amount` float(11,2) NOT NULL,
  `paymentid` varchar(256) NOT NULL,
  `isActive` int NOT NULL DEFAULT '1',
  `isDelete` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otp_verifications`
--

DROP TABLE IF EXISTS `otp_verifications`;
CREATE TABLE IF NOT EXISTS `otp_verifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` date NOT NULL,
  `mobile` varchar(99) NOT NULL,
  `email` varchar(99) DEFAULT NULL,
  `otp` mediumint NOT NULL,
  `acc_type` tinyint NOT NULL DEFAULT '0' COMMENT '0=none, 1=selfapply, 2=loanagent\r\n',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `partner_tasks`
--

DROP TABLE IF EXISTS `partner_tasks`;
CREATE TABLE IF NOT EXISTS `partner_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `assignees` int NOT NULL,
  `assign_to` varchar(199) NOT NULL,
  `task_title` varchar(199) NOT NULL,
  `task_desc` longtext NOT NULL,
  `attachment` varchar(199) DEFAULT NULL,
  `priority` varchar(99) NOT NULL DEFAULT 'Low',
  `task_module` varchar(255) NOT NULL,
  `task_status` varchar(55) NOT NULL DEFAULT 'Open',
  `completion_date` datetime DEFAULT NULL,
  `remarks` text,
  `project_name` varchar(255) NOT NULL,
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '1=active,0=deactive',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=no,1=yes',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paygic_entry`
--

DROP TABLE IF EXISTS `paygic_entry`;
CREATE TABLE IF NOT EXISTS `paygic_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '3 - la offer 1\r\n4 - la offer 2\r\n5 - la offer 3\r\n6 - sa offer 1\r\n7 - sa offer 2\r\n8 - sa offer 3\r\n9 - sa offer 4\r\n10 - la offer 4',
  `userid` int NOT NULL,
  `orderid` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `referenceid` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `txstatus` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `paymentmode` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phonepe_entry`
--

DROP TABLE IF EXISTS `phonepe_entry`;
CREATE TABLE IF NOT EXISTS `phonepe_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '3 - la offer 1\r\n4 - la offer 2\r\n5 - la offer 3\r\n6 - sa offer 1\r\n7 - sa offer 2\r\n8 - sa offer 3\r\n9 - sa offer 4\r\n10 - la offer 4',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `referenceid` varchar(256) DEFAULT NULL,
  `txstatus` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `productname` varchar(256) NOT NULL,
  `productslug` varchar(256) NOT NULL,
  `amount` float(11,2) NOT NULL,
  `offeramount` float(11,2) NOT NULL,
  `inOffer` tinyint NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `rec_date`, `productname`, `productslug`, `amount`, `offeramount`, `inOffer`) VALUES
(1, '2025-07-05 11:11:29', 'Self Apply', 'self-apply', 999.00, 199.00, 1),
(2, '2025-07-02 11:11:29', 'Hire Loan Agent', 'hire-loan-agent', 1999.00, 499.00, 1),
(3, '2025-07-02 11:11:29', 'LA Offer 1', 'la-offer-1', 1999.00, 499.00, 1),
(4, '2025-07-02 11:11:29', 'LA Offer 2', 'la-offer-2', 1999.00, 499.00, 1),
(5, '2025-07-02 11:11:29', 'LA Offer 3', 'la-offer-3', 1999.00, 499.00, 1),
(6, '2025-07-05 11:11:29', 'SA Offer 3', 'sa-offer-3', 999.00, 199.00, 1),
(7, '2025-07-05 11:11:29', 'SA Offer 2', 'sa-offer-2', 999.00, 199.00, 1),
(8, '2025-07-05 11:11:29', 'SA Offer 1', 'sa-offer-1', 999.00, 199.00, 1),
(9, '2025-07-05 11:11:29', 'SA Offer 4', 'sa-offer-4', 999.00, 199.00, 1),
(10, '2025-07-02 11:11:29', 'LA OFFER 4', 'la-offer-4', 1999.00, 499.00, 1),
(11, '2025-07-05 11:11:29', 'SA OFFER 5', 'sa-offer-5', 999.00, 199.00, 1),
(12, '2025-07-02 11:11:29', 'LA OFFER 5', 'la-offer-5', 1999.00, 499.00, 1),
(13, '2025-07-05 11:11:29', 'SA OFFER 6', 'sa-offer-6', 999.00, 199.00, 1),
(14, '2025-07-02 11:11:29', 'LA OFFER 6', 'la-offer-6', 1999.00, 499.00, 1),
(15, '2025-07-05 11:11:29', 'SA Offer 7', 'sa-offer-7', 999.00, 199.00, 1),
(16, '2025-07-31 14:42:50', 'Loan Assistant', 'loan-assistant', 1299.00, 299.00, 1),
(17, '2025-08-07 13:09:05', 'Top Offer', 'top-offer', 1299.00, 299.00, 1),
(18, '2025-08-07 13:09:44', 'Excel Offer', 'excel-offer', 1299.00, 299.00, 1),
(19, '2025-08-07 13:09:44', 'Special Offer', 'special-offer', 1299.00, 299.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `razorpayentry`
--

DROP TABLE IF EXISTS `razorpayentry`;
CREATE TABLE IF NOT EXISTS `razorpayentry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `referenceid` varchar(256) DEFAULT NULL,
  `txstatus` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
CREATE TABLE IF NOT EXISTS `refunds` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int NOT NULL,
  `invoiceid` int NOT NULL,
  `ref_date` date DEFAULT NULL,
  `ref_number` varchar(256) NOT NULL,
  `ref_price` float(11,2) NOT NULL,
  `ref_cgst` float(11,2) NOT NULL,
  `ref_sgst` float(11,2) NOT NULL,
  `ref_igst` float(11,2) NOT NULL,
  `ref_grandtotal` float(11,2) NOT NULL,
  `paymentid` varchar(256) DEFAULT NULL,
  `remarks` varchar(256) DEFAULT NULL,
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roipackages`
--

DROP TABLE IF EXISTS `roipackages`;
CREATE TABLE IF NOT EXISTS `roipackages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bankid` int NOT NULL,
  `roi` float(11,2) NOT NULL,
  `termsyears` float(11,2) NOT NULL,
  `termsmonths` int NOT NULL,
  `isDelete` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `roipackages`
--

INSERT INTO `roipackages` (`id`, `rec_date`, `bankid`, `roi`, `termsyears`, `termsmonths`, `isDelete`, `created_at`, `updated_at`) VALUES
(1, '2024-02-23 17:40:12', 1, 10.00, 4.00, 48, 0, '2024-02-23 12:10:12', '2024-02-23 12:48:56'),
(2, '2024-02-23 17:48:17', 2, 11.15, 3.00, 36, 0, '2024-02-23 12:18:17', '2024-02-23 12:48:34');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
CREATE TABLE IF NOT EXISTS `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `services_name` varchar(255) NOT NULL,
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '1 = active, 0 = no active',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0 = active, 1 = delete',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('eg0FbQZ9uCtsgm3Mii0UHTNkfrIq4RNSdPztLyST', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSzJGekphTmVJd014Y1RKbUFTS0Z6SnRQNnBpWklEQkVpNW5mNEZzMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zdGFmZi1hY2NvdW50Ijt9fQ==', 1771328009),
('mZvox0mNlmMnANgzIvPoPV8eTUe9ROoTbv4rpAJ2', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieGgwY3M3UEZCaWpabjlaNndUUXFEeHg2a3BqV2JKU3pkUWhCeHBPMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTM6Imh0dHA6Ly9sb2NhbGhvc3Qva3JlZGl0c3V2aWRoYV9tYW5hZ2Uvc21zL3Ntcy1tZXNzYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1795503217);

-- --------------------------------------------------------

--
-- Table structure for table `site_options`
--

DROP TABLE IF EXISTS `site_options`;
CREATE TABLE IF NOT EXISTS `site_options` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `option_key` varchar(255) NOT NULL,
  `option_value` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `site_options`
--

INSERT INTO `site_options` (`id`, `rec_date`, `option_key`, `option_value`) VALUES
(1, '2026-04-20 15:55:12', 'newinvoiceno', '1'),
(2, '2024-04-18 11:05:19', 'account-msg-customer', 'For the Customers who have given other customer referrals to the company, it would be compulsory for them to submit their kyc Documents to the company within 30 days. If not submitted, all the payouts of the Customer will be automatically cancelled To  get the cancelled payout, you can contact the company and discuss it.'),
(3, '2025-02-27 20:11:42', 'sa-wp-remarketing', '#'),
(4, '2025-02-27 20:11:42', 'sa-wp-getoffer', '#'),
(5, '2025-02-27 20:11:42', 'sa-wp-payment-success', '#'),
(6, '2025-02-27 20:11:42', 'sa-wp-username-password', '#'),
(7, '2025-02-27 20:11:42', 'la-wp-remarketing', '#'),
(8, '2025-02-27 20:11:42', 'la-wp-getoffer', '#'),
(9, '2025-02-27 20:11:42', 'la-wp-payment-success', '#'),
(10, '2025-02-27 20:11:42', 'la-wp-username-password', '#'),
(11, '2025-06-03 14:46:05', 'last_agent_id', '4'),
(12, '2025-07-07 13:16:51', 'last_self_agent_id', '3'),
(13, '2025-07-31 09:03:19', 'last_assistant_id', '0');

-- --------------------------------------------------------

--
-- Table structure for table `sms_list`
--

DROP TABLE IF EXISTS `sms_list`;
CREATE TABLE IF NOT EXISTS `sms_list` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `type` tinyint NOT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `title` varchar(256) NOT NULL,
  `message` mediumtext NOT NULL,
  `isActive` tinyint NOT NULL COMMENT '1=active, 0=not active',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sms_list`
--

INSERT INTO `sms_list` (`id`, `rec_date`, `type`, `slug`, `title`, `message`, `isActive`) VALUES
(1, '2026-04-04 14:32:06', 1, 'get_offer', 'Get Offer', 'You\'re eligible for a pre-approved loan of Rs.{#varamount#}. Get funds in just 30 minutes. Limited-time offer. Apply now: https://kbzp.in/EASYAI/hxjaq Kreditsuvidha', 1),
(2, '2026-04-04 12:38:30', 1, 'remarketing_sms', 'Remarketing SMS', 'You\'re eligible for a pre-approved loan of Rs.{#varamount#}. Get funds in just 30 minutes. Limited-time offer. Apply now: https://kbzp.in/EASYAI/hxjaq Kreditsuvidha', 1),
(3, '2026-04-08 14:18:39', 1, 'payment_unsuccessful', 'Payment Unsuccessful', 'Sorry, your payment for Kreditsuvidha Subscription was not successful. Try Another Payment Method here https://kbzp.in/EASYAI/cswck Kreditsuvidha', 1),
(4, '2026-04-04 11:22:41', 1, 'payment_successful', 'Payment Successful', 'Dear Customer, Your Payment for Self-Apply has been successful! Check your reg. email and login to customer portal to proceed ahead. Thanks, Kreditsuvidha', 1),
(6, '2026-04-04 14:32:39', 2, 'get_offer', 'Get Offer', 'You\'re eligible for a pre-approved loan of Rs.{#varamount#}. Get funds in just 30 minutes. Limited-time offer. Apply now: https://kbzp.in/EASYAI/hxjaq Kreditsuvidha', 1),
(5, '2026-04-18 15:59:58', 1, 'forgot_password', 'Forgot Password', 'Hello{#varamount#} Your Kreditsuvidha account\'s new password is {#varamount#}. Do not share it with anyone. Thanks, Kreditsuvidha', 1),
(7, '2026-04-04 14:26:33', 2, 'remarketing_sms', 'Remarketing SMS', 'Congrats! Your Rs.{#varamount#} pre-approved loan is processed. Get money in your bank A/C within 30 mins. Apply now: https://kbzp.in/EASYAI/waacr Kreditsuvidha', 1),
(8, '2026-04-08 14:17:55', 2, 'payment_unsuccessful', 'Payment Unsuccessful', 'Sorry, your payment for Kreditsuvidha Subscription was not successful. Try Another Payment Method here https://kbzp.in/EASYAI/fzyhi Kreditsuvidha', 1),
(9, '2026-04-04 11:21:33', 2, 'payment_successful', 'Payment Successful', 'Dear Customer, Your Payment for Hire Agent has been successful! Check your reg. email and login to customer portal to proceed ahead. Thanks, Kreditsuvidha', 1),
(10, '2026-04-18 15:56:48', 2, 'forgot_password', 'Forgot Password', 'Hello{#varamount#} Your Kreditsuvidha account\'s new password is {#varamount#}. Do not share it with anyone. Thanks, Kreditsuvidha', 1),
(11, '2026-04-07 15:35:03', 3, 'ticket_raised', 'Support Request  – Ticket Raised', 'Your request ticket has been raised in our system with the Ticket Id: {#varamount#}. We will contact you within 24-48 hours for a follow-up. Kreditsuvidha', 1),
(12, '2026-04-07 15:35:17', 3, 'ticket_underprocess', 'Support Request – Under Process', 'Hello, Your request with Ticket ID: {#varamount#} is under process. The query will be solved soon and it will be informed to you shortly. Thanks, Kreditsuvidha', 1),
(13, '2026-04-07 15:35:46', 3, 'ticket_noresponse', 'Support Request – No-response Closed', 'Hello, Your request with Ticket Id: {#varamount#} is closed as the company tried calling you for the last 3 days but got no response. Thanks, Kreditsuvidha', 1),
(14, '2026-04-07 15:36:12', 3, 'ticket_solved', 'Support Request – Solved', 'Hello, Your request with Ticket Id: {#varamount#} is Solved. We thank you for the opportunity to serve you. Thanks, Kreditsuvidha', 1),
(15, '2026-04-07 15:34:48', 3, 'ticket_closed', 'Support Request – Closed', 'Hello, Your request with Ticket Id: {#varamount#} is closed as the company tried calling you for the last 3 days but got no response. Thanks, Kreditsuvidha', 1),
(16, '2026-03-31 16:44:52', 1, 'sales_cycle_days', 'After Sales Cycle - 1,2,3,5 days', 'Dear Customer, We Hope You\'ve Utilised Loan Self Login links. If not, click https://kbzp.in/EASYAI/owpzx and check Pre-Approved Loan section. Thanks! Kreditsuvidha', 1),
(17, '2026-03-25 13:37:58', 1, 'sales_cycle_closed', 'After Sales Cycle - Closed', 'Dear Customer, We hope our services guided you well. If you\'ve any queries, kindly call on 9983933307 Mon-Sat 10am-5pm on business days. Thanks, Kreditsuvidha', 1),
(18, '2026-03-25 12:36:27', 2, 'sales_cycle_closed', 'After Sales Cycle - Closed', 'Dear Customer, We hope our services guided you well. If you\'ve any queries, kindly call on 9983933307 Mon-Sat 10am-5pm on business days. Thanks, Kreditsuvidha', 1),
(19, '2026-04-07 17:19:36', 2, 'app_remarks_add', 'Application Remarks Add', 'Dear Customer, the latest update of your loan file is displayed on your customer portal & sent to your email id. Check here https://kbzp.in/EASYAI/owpzx Kreditsuvidha', 1),
(20, '2026-04-04 12:58:01', 1, 'verified_customer', 'Verified Customer', 'Dear Customer, We hope you will make the most of the guidance provided by our Company Executive. For any further assistance, please call on 9983933307from Monday-Saturday between (10:00 AM to 5:00 PM) only business days. Thanks, Kreditsuvidha', 1),
(21, '2026-04-07 15:37:32', 4, 'get_offer_', 'Get Offer', 'Congrats! Your Rs.{#varamount#}/- Pre-Approved Loan Processed Successfully. Get Money in Your Bank A/C 30 minutes. Apply Now {#varamount#} Kreditsuvidha', 1),
(23, '2026-04-07 15:36:51', 4, 'get_offer', 'Get Offer', 'Congrats! Your Rs.{#varamount#}/- Pre-Approved Loan Processed Successfully. Get Money in Your Bank A/C 30 minutes. Apply Now {#varamount#} Kreditsuvidha', 1),
(24, '2026-03-24 14:07:29', 4, 'payment_unsuccessful', 'Payment Unsucessful', 'Sorry, your payment for Kreditsuvidha Subscription was not successful. Try Another Payment Method here {#var#} Kreditsuvidha', 1),
(25, '2026-03-23 16:20:55', 4, 'payment_successful', 'Payment Successful', 'Dear Customer, Your Payment for Loan Assistant Plan has been successful! Check your reg. email and login to customer portal to proceed ahead. Thanks,Kreditsuvidha', 1),
(26, '2026-04-07 16:54:37', 4, 'forgot_password', 'Forget Password', '#', 1),
(27, '2026-03-23 16:20:22', 4, 'pre_approved', 'Pre Approved', '#', 1),
(28, '2026-04-07 15:38:00', 4, 'remarketing_sms', 'Remarketing SMS', 'You\'re Eligible For Rs.{#varamount#}/- Pre-Approved Loan Offer. Disbursement in Just 30 minutes. Limited Time Offer Only. Apply Now {#varamount#} Kreditsuvidha', 1),
(29, '2026-03-23 15:59:13', 4, 'sales_cycle_closed', 'After Sales Cycle - Closed', '#', 1),
(30, '2026-03-31 15:59:53', 2, 'sales_cycle_days', 'After Sales Cycle - 1,2,3,5 days', 'Dear Customer, We Hope You\'ve Utilised Loan Self Login links. If not, click https://kbzp.in/EASYAI/owpzx and check Pre-Approved Loan section. Thanks! Kreditsuvidha', 1),
(31, '2026-03-23 16:28:19', 4, 'sales_cycle_days', 'After Sales Cycle - 1,2,3,5 days', '#', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sms_log`
--

DROP TABLE IF EXISTS `sms_log`;
CREATE TABLE IF NOT EXISTS `sms_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `crontype` varchar(50) NOT NULL,
  `parentid` int NOT NULL,
  `cronname` varchar(255) NOT NULL,
  `msgcount` int NOT NULL,
  `msgresponse` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `source_entry`
--

DROP TABLE IF EXISTS `source_entry`;
CREATE TABLE IF NOT EXISTS `source_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int DEFAULT NULL,
  `utm_source` varchar(125) DEFAULT NULL,
  `utm_campaign` varchar(255) DEFAULT NULL,
  `utm_medium` varchar(125) DEFAULT NULL,
  `source_id` varchar(299) DEFAULT NULL,
  `utm_referral` varchar(99) DEFAULT NULL,
  `client_ip` varchar(55) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `source_entry`
--

INSERT INTO `source_entry` (`id`, `rec_date`, `user_id`, `utm_source`, `utm_campaign`, `utm_medium`, `source_id`, `utm_referral`, `client_ip`) VALUES
(1, '2025-12-28 15:11:28', 1, 'web', '', 'direct', NULL, NULL, '127.0.0.1'),
(2, '2026-02-09 11:21:02', 1, 'web', '', 'direct', NULL, NULL, '127.0.0.1'),
(3, '2026-02-09 12:06:41', 2, 'web', '', 'direct', '', '', '127.0.0.1'),
(4, '2026-02-09 12:20:59', 2, 'web', '', 'direct', '', '', '127.0.0.1'),
(5, '2026-02-09 12:23:15', 3, 'web', '', 'direct', NULL, NULL, '127.0.0.1'),
(6, '2026-02-13 10:36:52', 4, 'web', '', 'direct', NULL, NULL, '127.0.0.1'),
(7, '2026-03-11 05:02:00', 1, 'web', '', 'direct', NULL, NULL, '116.73.198.183'),
(8, '2026-03-24 05:33:10', 2, 'web', '', 'direct', NULL, NULL, '171.61.164.215'),
(9, '2026-03-24 08:30:31', 3, 'web', '', 'direct', NULL, NULL, '171.61.164.215'),
(10, '2026-03-27 09:44:12', 4, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(11, '2026-03-27 10:09:00', 5, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(12, '2026-03-27 10:59:55', 6, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(13, '2026-03-27 11:11:37', 7, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(14, '2026-03-27 11:19:54', 8, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(15, '2026-03-27 11:26:45', 9, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(16, '2026-03-27 11:41:00', 10, 'web', '', 'direct', NULL, NULL, '116.72.35.17'),
(17, '2026-03-28 05:20:22', 2, 'web', '', 'direct', '', '', '171.61.163.130'),
(18, '2026-03-28 06:02:20', 2, 'web', '', 'direct', '', '', '122.168.83.211'),
(19, '2026-03-28 06:06:10', 11, 'web', '', 'direct', NULL, NULL, '122.168.83.211'),
(20, '2026-03-28 10:59:38', 12, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(21, '2026-03-30 10:47:02', 13, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(22, '2026-03-30 10:56:31', 4, 'web', '', 'direct', '', '', '116.72.153.165'),
(23, '2026-03-30 10:58:22', 14, 'web', '', 'direct', NULL, NULL, '202.179.159.194'),
(24, '2026-03-30 10:59:08', 14, 'web', '', 'direct', '', '', '202.179.159.194'),
(25, '2026-03-30 11:39:49', 10, 'web', '', 'direct', '', '', '116.72.153.165'),
(26, '2026-03-30 11:48:37', 10, 'web', '', 'direct', '', '', '116.72.153.165'),
(27, '2026-03-30 11:58:44', 15, 'web', '', 'direct', NULL, NULL, '116.72.153.165'),
(28, '2026-03-30 12:01:49', 16, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(29, '2026-03-31 06:09:54', 14, 'web', '', 'direct', '', '', '171.61.163.66'),
(30, '2026-03-31 06:19:29', 17, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(31, '2026-04-02 11:48:37', 18, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(32, '2026-04-06 09:57:00', 15, 'web', '', 'direct', '', '', '116.74.92.105'),
(33, '2026-04-06 10:00:34', 19, 'web', '', 'direct', NULL, NULL, '116.74.92.105'),
(34, '2026-04-07 06:17:18', 20, 'web', '', 'direct', NULL, NULL, '171.61.161.161'),
(35, '2026-04-07 06:54:59', 21, 'web', '', 'direct', NULL, NULL, '27.61.192.226'),
(36, '2026-04-07 07:02:47', 1, 'web', '', 'direct', '', '', '116.74.92.105'),
(37, '2026-04-07 07:13:54', 21, 'web', '', 'direct', '', '', '27.61.192.226'),
(38, '2026-04-07 07:17:45', 22, 'web', '', 'direct', NULL, NULL, '27.61.192.226'),
(39, '2026-04-07 07:18:27', 23, 'web', '', 'direct', NULL, NULL, '171.61.161.161'),
(40, '2026-04-07 07:18:33', 1, 'web', '', 'direct', '', '', '116.74.92.105'),
(41, '2026-04-08 11:01:12', 24, 'web', '', 'direct', NULL, NULL, '171.61.161.161'),
(42, '2026-04-09 11:09:19', 25, 'web', '', 'direct', NULL, NULL, '116.72.52.82'),
(43, '2026-04-09 11:12:29', 25, 'web', '', 'direct', '', '', '116.72.52.82'),
(44, '2026-04-10 08:59:27', 26, 'web', '', 'direct', NULL, NULL, '171.61.163.23'),
(45, '2026-04-10 09:44:05', 27, 'web', '', 'direct', NULL, NULL, '116.72.33.197'),
(46, '2026-04-10 09:47:58', 26, 'web', '', 'direct', '', '', '171.61.163.23'),
(47, '2026-04-11 10:09:08', 28, 'web', '', 'direct', NULL, NULL, '122.168.85.200'),
(48, '2026-04-13 06:17:02', 26, 'web', '', 'direct', '', '', '171.61.167.201'),
(49, '2026-04-13 09:36:39', 28, 'web', '', 'direct', '', '', '223.184.252.123'),
(50, '2026-04-13 09:37:45', 28, 'web', '', 'direct', '', '', '223.184.252.123'),
(51, '2026-04-13 10:24:47', 29, 'web', '', 'direct', NULL, NULL, '122.168.85.200'),
(52, '2026-04-13 10:26:00', 29, 'web', '', 'direct', '', '', '122.168.85.200'),
(53, '2026-04-13 12:47:04', 30, 'web', '', 'direct', NULL, NULL, '117.99.103.122'),
(54, '2026-04-13 15:00:55', 30, 'web', '', 'direct', '', '', '223.188.58.46'),
(55, '2026-04-14 12:25:12', 30, 'web', '', 'direct', '', '', '223.188.56.197'),
(56, '2026-04-14 18:39:47', 30, 'web', '', 'direct', '', '', '223.188.62.96'),
(57, '2026-04-15 06:21:43', 30, 'web', '', 'direct', '', '', '223.188.63.91'),
(58, '2026-04-15 07:33:32', 30, 'web', '', 'direct', '', '', '223.188.63.91'),
(59, '2026-04-15 08:50:07', 31, 'web', '', 'direct', NULL, NULL, '171.61.167.201'),
(60, '2026-04-15 09:06:46', 32, 'web', '', 'direct', NULL, NULL, '171.61.167.201'),
(61, '2026-04-15 09:27:49', 33, 'web', '', 'direct', NULL, NULL, '171.61.167.201'),
(62, '2026-04-15 09:55:00', 34, 'web', '', 'direct', NULL, NULL, '171.61.167.201'),
(63, '2026-04-15 11:04:40', 30, 'web', '', 'direct', NULL, NULL, '117.99.99.55'),
(64, '2026-04-15 11:30:51', 33, 'web', '', 'direct', '', '', '171.61.167.201'),
(65, '2026-04-15 11:43:17', 30, 'web', '', 'direct', '', '', '117.99.99.55'),
(66, '2026-04-15 12:52:54', 35, 'web', '', 'direct', NULL, NULL, '223.184.130.213'),
(67, '2026-04-15 13:00:36', 30, 'web', '', 'direct', '', '', '117.99.99.55'),
(68, '2026-04-16 03:59:25', 30, 'web', '', 'direct', '', '', '106.205.200.157'),
(69, '2026-04-16 06:05:19', 36, 'web', '', 'direct', NULL, NULL, '106.219.203.218'),
(70, '2026-04-17 06:04:25', 33, 'web', '', 'direct', '', '', '171.61.166.199'),
(71, '2026-04-17 07:45:22', 37, 'web', '', 'direct', NULL, NULL, '157.48.250.31'),
(72, '2026-04-17 07:45:32', 38, 'web', '', 'direct', NULL, NULL, '157.38.148.45'),
(73, '2026-04-18 02:58:08', 30, 'web', '', 'direct', NULL, NULL, '223.238.197.107'),
(74, '2026-04-18 06:47:06', 39, 'web', '', 'direct', NULL, NULL, '171.61.166.199'),
(75, '2026-04-18 07:04:10', 33, 'web', '', 'direct', '', '', '171.61.166.199'),
(76, '2026-04-18 07:06:22', 40, 'web', '', 'direct', NULL, NULL, '171.61.166.199'),
(77, '2026-04-18 07:12:05', 41, 'web', '', 'direct', NULL, NULL, '171.61.166.199'),
(78, '2026-04-18 07:18:02', 39, 'web', '', 'direct', '', '', '171.61.166.199'),
(79, '2026-04-18 10:14:38', 42, 'web', '', 'direct', NULL, NULL, '43.251.72.72'),
(80, '2026-04-18 10:16:04', 42, 'web', '', 'direct', '', '', '43.251.72.72'),
(81, '2026-04-20 10:23:05', 43, 'web', '', 'direct', NULL, NULL, '157.48.240.0');

-- --------------------------------------------------------

--
-- Table structure for table `staff_tasks`
--

DROP TABLE IF EXISTS `staff_tasks`;
CREATE TABLE IF NOT EXISTS `staff_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `assignee_id` int NOT NULL,
  `follower_id` int NOT NULL,
  `task_title` varchar(299) NOT NULL,
  `task_desc` longtext NOT NULL,
  `attachment` varchar(299) DEFAULT NULL,
  `priority` varchar(55) NOT NULL,
  `task_module` varchar(199) NOT NULL,
  `task_status` varchar(55) NOT NULL,
  `completion_date` datetime DEFAULT NULL,
  `remarks` text,
  `projects` varchar(299) NOT NULL,
  `task_goal` varchar(55) NOT NULL,
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '1 = active, 0= deactive',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0= no, 1= yes',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subpaisa_entry`
--

DROP TABLE IF EXISTS `subpaisa_entry`;
CREATE TABLE IF NOT EXISTS `subpaisa_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '1=Customer,2=Channel,11=SelfApply,12=Loan Agent, 3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `referenceid` varchar(256) DEFAULT NULL,
  `txstatus` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_requests`
--

DROP TABLE IF EXISTS `support_requests`;
CREATE TABLE IF NOT EXISTS `support_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `ticketno` varchar(50) NOT NULL,
  `usertype` int NOT NULL DEFAULT '1' COMMENT '1 = selfapply, 2 = guest user, 3 = loan agent',
  `firstname` varchar(125) NOT NULL,
  `lastname` varchar(125) NOT NULL,
  `mobile` varchar(99) NOT NULL,
  `email` varchar(99) NOT NULL,
  `issuetype` varchar(255) NOT NULL,
  `cardnumber` varchar(255) DEFAULT NULL,
  `message` longtext NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '0=No,1=Yes',
  `serverip` varchar(99) DEFAULT NULL,
  `isDelete` int NOT NULL DEFAULT '0' COMMENT '0=No,1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `support_requests`
--

INSERT INTO `support_requests` (`id`, `rec_date`, `ticketno`, `usertype`, `firstname`, `lastname`, `mobile`, `email`, `issuetype`, `cardnumber`, `message`, `status`, `serverip`, `isDelete`) VALUES
(1, '2026-03-12 15:45:46', '0312033627', 2, 'Santosh', 'P', '9898345467', 'santosh123@gmailcom', 'Other', NULL, 'hi', 1, '171.61.165.233', 0),
(2, '2026-04-13 11:45:48', '0413117895', 1, 'Tamanna', 'Vegada', '6358362869', 'indiakarobartrainner@gmail.com', 'Service Problem', NULL, 'Test', 1, '171.61.167.201', 0);

-- --------------------------------------------------------

--
-- Table structure for table `support_request_chat`
--

DROP TABLE IF EXISTS `support_request_chat`;
CREATE TABLE IF NOT EXISTS `support_request_chat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `requestid` int NOT NULL,
  `remarks` longtext NOT NULL,
  `staffid` int NOT NULL,
  `isDelete` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_documents`
--

DROP TABLE IF EXISTS `user_documents`;
CREATE TABLE IF NOT EXISTS `user_documents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int NOT NULL,
  `profilephoto` varchar(256) DEFAULT NULL,
  `aadharcard` varchar(256) DEFAULT NULL,
  `aadharcard_number` varchar(256) DEFAULT NULL,
  `pancard` varchar(256) DEFAULT NULL,
  `pancard_number` varchar(256) DEFAULT NULL,
  `cancelcheque` varchar(256) DEFAULT NULL,
  `lightbill` varchar(256) DEFAULT NULL,
  `bankstatement` varchar(256) DEFAULT NULL,
  `formsixteen` varchar(256) DEFAULT NULL,
  `salaryslip` varchar(256) DEFAULT NULL,
  `businessproof` varchar(256) DEFAULT NULL,
  `itreturn` varchar(256) DEFAULT NULL,
  `remarks` varchar(256) DEFAULT NULL,
  `isVerified` tinyint NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_offers`
--

DROP TABLE IF EXISTS `user_offers`;
CREATE TABLE IF NOT EXISTS `user_offers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int NOT NULL,
  `offerdata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_offers`
--

INSERT INTO `user_offers` (`id`, `rec_date`, `userid`, `offerdata`) VALUES
(1, '2025-12-28 15:11:45', 1, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":205716,\"is_recommended\":1},{\"apply_id\":7,\"rec_date\":\"2025-05-03 15:57:46\",\"bankid\":38,\"roi\":10.5,\"bank_name\":\"InCred Finance\",\"bank_image\":\"1746190862.png\",\"tenures\":60,\"option1\":\"Simple Online Process\",\"option2\":\"Low EMI Options\",\"option3\":\"Min. Documentation\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/www.incred.com\\/personal-loan\\/\",\"loanAmount\":205716,\"is_recommended\":0},{\"apply_id\":18,\"rec_date\":\"2025-05-03 17:15:19\",\"bankid\":29,\"roi\":11,\"bank_name\":\"MoneyView\",\"bank_image\":\"1746187540.png\",\"tenures\":36,\"option1\":\"Simple Online Process\",\"option2\":\"Low EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\\u2019re Eligible For Pre-Approved Loan Offer | Simple Process\",\"applyurl\":\"https:\\/\\/moneyview.in\\/personal-loan\",\"loanAmount\":205716,\"is_recommended\":0},{\"apply_id\":20,\"rec_date\":\"2025-05-03 17:19:02\",\"bankid\":40,\"roi\":10.5,\"bank_name\":\"Fibe\",\"bank_image\":\"1746191054.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Low EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/www.fibe.in\\/personal-loan\\/\",\"loanAmount\":205716,\"is_recommended\":0},{\"apply_id\":30,\"rec_date\":\"2025-06-07 20:56:34\",\"bankid\":45,\"roi\":10.5,\"bank_name\":\"Freo (by MoneyTap)\",\"bank_image\":\"1749300818.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Low EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Simple Process\",\"applyurl\":\"https:\\/\\/web.moneytap.com\\/\",\"loanAmount\":205716,\"is_recommended\":0}]'),
(2, '2026-02-09 12:10:07', 2, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(3, '2026-02-09 12:23:52', 3, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(4, '2026-02-13 10:40:05', 4, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":822909,\"is_recommended\":1}]'),
(5, '2026-03-27 15:39:26', 5, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(6, '2026-03-27 16:30:09', 6, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(7, '2026-03-27 16:41:48', 7, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(8, '2026-03-27 16:50:06', 8, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(9, '2026-03-27 16:56:56', 9, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(10, '2026-03-27 17:11:11', 10, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(11, '2026-03-28 11:37:00', 11, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(12, '2026-03-28 16:29:58', 12, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(13, '2026-03-30 16:17:15', 13, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(14, '2026-03-30 16:28:30', 14, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":617156,\"is_recommended\":1}]'),
(15, '2026-03-30 17:28:55', 15, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":617182,\"is_recommended\":1}]'),
(16, '2026-03-30 17:31:53', 16, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(17, '2026-04-02 17:18:45', 18, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(18, '2026-04-06 15:30:49', 19, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(19, '2026-04-07 11:47:30', 20, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(20, '2026-04-07 12:26:40', 21, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(21, '2026-04-07 12:48:25', 22, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":246872,\"is_recommended\":1}]'),
(22, '2026-04-07 12:49:03', 23, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(23, '2026-04-08 16:31:33', 24, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(24, '2026-04-09 16:40:07', 25, '[{\"apply_id\":29,\"rec_date\":\"2025-06-05 12:49:55\",\"bankid\":8,\"roi\":10.5,\"bank_name\":\"Prfer\",\"bank_image\":\"1738654938.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"You\'re Eligible For Pre-Approved Loan Offer | Quick Process\",\"applyurl\":\"https:\\/\\/www.prefr.com\\/personal-loan\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(25, '2026-04-10 14:29:51', 26, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(26, '2026-04-10 15:14:17', 27, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(27, '2026-04-11 15:39:31', 28, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(28, '2026-04-13 18:17:51', 30, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(29, '2026-04-15 14:20:28', 31, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(30, '2026-04-15 14:36:51', 32, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":468643,\"is_recommended\":1}]'),
(31, '2026-04-15 14:57:54', 33, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(32, '2026-04-15 15:25:14', 34, '[{\"apply_id\":16,\"rec_date\":\"2025-05-03 17:04:30\",\"bankid\":11,\"roi\":10.5,\"bank_name\":\"Werize\",\"bank_image\":\"1746170219.png\",\"tenures\":60,\"option1\":\"100% Digital Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Instant Process\",\"applyurl\":\"https:\\/\\/partner.werize.com\\/MyBusiness\\/KREDBAZ%20SERVICE%20INDIA%20PRIVATE%20LIMITED\\/d2266f89-d2b0-4956-ba75-e95eca9cd08a\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(33, '2026-04-15 18:24:51', 35, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(34, '2026-04-16 11:35:52', 36, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(35, '2026-04-17 13:16:04', 37, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":246862,\"is_recommended\":1}]'),
(36, '2026-04-17 13:17:53', 38, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(37, '2026-04-18 12:17:39', 39, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(38, '2026-04-18 12:36:42', 40, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(39, '2026-04-18 12:42:20', 41, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":875000,\"is_recommended\":1}]'),
(40, '2026-04-18 15:44:48', 42, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":195000,\"is_recommended\":1}]'),
(41, '2026-04-20 15:53:27', 43, '[{\"apply_id\":32,\"rec_date\":\"2025-06-28 16:05:55\",\"bankid\":13,\"roi\":10.5,\"bank_name\":\"Faircent\",\"bank_image\":\"1746170179.png\",\"tenures\":60,\"option1\":\"100% Online Process\",\"option2\":\"Convenient EMI Options\",\"option3\":\"Min. Paperwork\",\"option4\":null,\"option5\":null,\"title\":\"Your Eligibility Matches The Criteria | Easy & Quick Process\",\"applyurl\":\"https:\\/\\/in.faircentpro.com\\/?utm_source=wl&utm_medium=Mailer&campaign_name=Borrower_Partner&agf=WLA113767\",\"loanAmount\":255109,\"is_recommended\":1}]');

-- --------------------------------------------------------

--
-- Table structure for table `user_payout_documents`
--

DROP TABLE IF EXISTS `user_payout_documents`;
CREATE TABLE IF NOT EXISTS `user_payout_documents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `userid` int NOT NULL,
  `gstdoc` varchar(256) DEFAULT NULL,
  `gstdoc_number` varchar(256) DEFAULT NULL,
  `aadharcard` varchar(256) DEFAULT NULL,
  `aadharcard_number` varchar(256) DEFAULT NULL,
  `pancard` varchar(256) DEFAULT NULL,
  `pancard_number` varchar(256) DEFAULT NULL,
  `cancelcheque` varchar(256) DEFAULT NULL,
  `remarks` varchar(256) NOT NULL,
  `isVerified` tinyint NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_registrations`
--

DROP TABLE IF EXISTS `user_registrations`;
CREATE TABLE IF NOT EXISTS `user_registrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `offerpage` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 = none, 1 = la offer 1, 2 = la offer 2, 3 = la offer 3, 4 = sa offer 1, 5 = sa offer 2, 6 = sa offer 3, 7 = sa offer 4, 8 = la offer 4, 9 = sa offer 5, 10 = la offer 5',
  `rec_date` datetime NOT NULL,
  `update_date` datetime NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile` varchar(55) NOT NULL,
  `email` varchar(55) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `pancard` varchar(55) DEFAULT NULL,
  `pincode` varchar(55) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(115) DEFAULT NULL,
  `process_step` tinyint NOT NULL DEFAULT '0',
  `refcode` varchar(55) DEFAULT NULL,
  `acc_type` tinyint NOT NULL DEFAULT '0' COMMENT '0=none, 1=selfapply, 2=loan-agent, 3=loan assistant',
  `company_name` varchar(99) DEFAULT NULL,
  `company_gst` varchar(99) DEFAULT NULL,
  `isUser` tinyint NOT NULL DEFAULT '1' COMMENT '\r\n1=steps,2=register',
  `iAgree` tinyint NOT NULL DEFAULT '1' COMMENT '0=checked,1=unchecked',
  `isDnd` tinyint NOT NULL DEFAULT '0' COMMENT '0=no, 1=yes',
  `isVerified` tinyint NOT NULL DEFAULT '0' COMMENT '0=no, 1=yes',
  `isDelete` tinyint NOT NULL DEFAULT '0' COMMENT '0=active, 1=delete',
  `isActive` tinyint NOT NULL DEFAULT '1' COMMENT '1= active, 0=noactive',
  PRIMARY KEY (`id`),
  KEY `mobile` (`mobile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_tree`
--

DROP TABLE IF EXISTS `user_tree`;
CREATE TABLE IF NOT EXISTS `user_tree` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `refferaltype` int NOT NULL DEFAULT '1' COMMENT '1=Customer, 2=Channel',
  `refferaluserid` int NOT NULL,
  `subuserid` int NOT NULL,
  `payout` int NOT NULL DEFAULT '0' COMMENT '0=No, 1=Yes',
  `payout_date` date DEFAULT NULL,
  `payout_amount` float(11,2) NOT NULL DEFAULT '0.00',
  `order_amount` float(11,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_tree`
--

INSERT INTO `user_tree` (`id`, `rec_date`, `refferaltype`, `refferaluserid`, `subuserid`, `payout`, `payout_date`, `payout_amount`, `order_amount`) VALUES
(1, '2026-02-09 12:06:41', 1, 1, 2, 0, NULL, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `vegaah_entry`
--

DROP TABLE IF EXISTS `vegaah_entry`;
CREATE TABLE IF NOT EXISTS `vegaah_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '11=SelfApply,12=Loan Agent,3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4	',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `referenceid` varchar(256) DEFAULT NULL,
  `txstatus` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zaakpay_entry`
--

DROP TABLE IF EXISTS `zaakpay_entry`;
CREATE TABLE IF NOT EXISTS `zaakpay_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `entryfor` int NOT NULL DEFAULT '0' COMMENT '11=SelfApply,12=Loan Agent,3=LA_Offer_1,4=LA_Offer_2,5=LA_Offer_3,6=SA_Offer_1,7=SA_Offer_2,8=SA_Offer_3,9=SA_Offer_4,10=LA_Offer_4',
  `userid` int NOT NULL,
  `orderid` varchar(50) NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) DEFAULT NULL,
  `statuscode` varchar(256) DEFAULT NULL,
  `transactionid` varchar(256) DEFAULT NULL,
  `paymentmode` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zwitch_entry`
--

DROP TABLE IF EXISTS `zwitch_entry`;
CREATE TABLE IF NOT EXISTS `zwitch_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rec_date` datetime NOT NULL,
  `entryfor` int NOT NULL DEFAULT '0',
  `userid` int NOT NULL,
  `orderid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orderamount` float(11,2) NOT NULL,
  `ordernote` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referenceid` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `txstatus` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paymentmode` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
