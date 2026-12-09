-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Aug 06, 2025 at 01:29 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mch_payroll`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint UNSIGNED NOT NULL,
  `employee_id` bigint UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `in_time` time NOT NULL,
  `out_time` time NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Present',
  `source` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'device',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `employee_id`, `date`, `in_time`, `out_time`, `status`, `source`, `created_at`, `updated_at`) VALUES
(2, 9, '2025-07-08', '01:02:00', '01:07:18', 'Present', 'device', '2025-07-07 19:11:26', '2025-07-07 19:11:26'),
(3, 10, '2025-07-08', '01:08:42', '01:14:39', 'Present', 'device', '2025-07-07 19:11:26', '2025-07-07 19:14:30'),
(4, 9, '2025-07-10', '23:22:56', '23:54:29', 'Present', 'device', '2025-07-10 17:24:57', '2025-07-10 17:57:15'),
(5, 10, '2025-07-10', '23:24:45', '23:54:33', 'Present', 'device', '2025-07-10 17:24:57', '2025-07-10 17:57:15'),
(6, 11, '2025-07-10', '23:59:36', '23:59:36', 'Present', 'device', '2025-07-10 17:59:33', '2025-07-10 17:59:33'),
(7, 9, '2025-07-11', '00:00:00', '00:58:00', 'Present', 'manual', '2025-07-10 18:04:51', '2025-07-10 18:58:38');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `category_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inquiry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `donor_members`
--

CREATE TABLE `donor_members` (
  `id` bigint UNSIGNED NOT NULL,
  `donor_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `father_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mother_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile_no` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nid_no` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blood_group` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `occupation` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reg_date` date DEFAULT NULL,
  `approval_date` date DEFAULT NULL,
  `dakhil_year` year DEFAULT NULL,
  `alim_year` year DEFAULT NULL,
  `fazil_year` year DEFAULT NULL,
  `district` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upazila` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `union_or_pourshava` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_office` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ward_no` tinyint UNSIGNED DEFAULT NULL,
  `house_no_or_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `present_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `amount` decimal(8,2) NOT NULL,
  `transaction_no` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Pending','Approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `employee_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `roster_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `name`, `employee_id`, `roster_id`, `created_at`, `updated_at`) VALUES
(9, 'Didar Hossain', '1', 1, '2025-07-07 19:09:32', '2025-07-07 19:09:32'),
(10, 'Adiyat Hossain', '2', 3, '2025-07-07 19:10:18', '2025-07-07 19:10:18'),
(11, 'Ayat Hossain', '3', 1, '2025-07-10 17:59:33', '2025-07-10 17:59:33');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `general_members`
--

CREATE TABLE `general_members` (
  `id` bigint UNSIGNED NOT NULL,
  `member_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `father_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mother_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile_no` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nid_no` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blood_group` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `occupation` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reg_date` date DEFAULT NULL,
  `approval_date` date DEFAULT NULL,
  `dakhil_year` year DEFAULT NULL,
  `alim_year` year DEFAULT NULL,
  `fazil_year` year DEFAULT NULL,
  `district` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upazila` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `union_or_pourshava` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_office` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ward_no` tinyint UNSIGNED DEFAULT NULL,
  `house_no_or_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `present_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `membership_fee` decimal(8,2) NOT NULL,
  `transaction_no` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Pending','Approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hot_items`
--

CREATE TABLE `hot_items` (
  `id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint UNSIGNED NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_01_04_173720_create_contacts_table', 1),
(6, '2024_05_28_191030_create_orders_table', 1),
(7, '2024_09_04_163142_create_sliders_table', 1),
(8, '2024_11_08_161147_create_hot_items_table', 1),
(9, '2024_11_08_161226_create_categories_table', 1),
(10, '2024_12_03_200052_create_products_table', 1),
(11, '2024_12_03_200628_create_order_items_table', 1),
(12, '2025_01_18_133438_create_permission_tables', 1),
(13, '2025_02_17_201735_create_general_members_table', 1),
(14, '2025_02_17_203209_create_districts_table', 1),
(15, '2025_02_17_203231_create_thanas_table', 1),
(16, '2025_03_02_222352_create_menus_table', 1),
(17, '2025_04_27_000338_create_donor_members_table', 1),
(22, '2025_07_01_013132_create_attendances_table', 2),
(23, '2025_07_07_005105_create_employees_table', 2),
(24, '2025_07_07_005347_create_rosters_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 5),
(3, 'App\\Models\\User', 7),
(2, 'App\\Models\\User', 8),
(2, 'App\\Models\\User', 9),
(2, 'App\\Models\\User', 10);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_charge` decimal(8,2) NOT NULL,
  `total_price` decimal(8,2) NOT NULL,
  `order_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `serial_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_price` decimal(8,2) NOT NULL,
  `quantity` int NOT NULL,
  `subtotal` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'user-list', 'web', '2024-07-25 12:36:46', '2024-07-25 12:36:46'),
(2, 'user-create', 'web', '2024-07-25 12:36:55', '2024-07-25 12:36:55'),
(3, 'user-edit', 'web', '2024-07-25 12:37:10', '2024-07-25 12:37:10'),
(4, 'user-delete', 'web', '2024-07-25 12:37:24', '2024-07-25 12:37:24'),
(5, 'permission-list', 'web', '2024-07-25 12:40:31', '2024-07-25 12:40:31'),
(6, 'permission-create', 'web', '2024-07-25 12:40:42', '2024-07-25 12:40:42'),
(7, 'permission-edit', 'web', '2024-07-25 12:40:56', '2024-07-25 12:40:56'),
(8, 'permission-delete', 'web', '2024-07-25 12:41:08', '2024-07-25 12:41:08'),
(9, 'role-list', 'web', '2024-07-25 12:41:40', '2024-07-25 12:41:40'),
(10, 'role-create', 'web', '2024-07-25 12:41:54', '2024-07-25 12:41:54'),
(11, 'role-edit', 'web', '2024-07-25 12:42:02', '2024-07-25 12:42:02'),
(12, 'role-delete', 'web', '2024-07-25 12:42:10', '2024-07-25 12:42:10'),
(13, 'dope-list', 'web', '2024-07-25 12:43:24', '2024-07-25 12:43:24'),
(14, 'dope-create', 'web', '2024-07-25 12:43:31', '2024-07-25 12:43:31'),
(15, 'dope-edit', 'web', '2024-07-25 12:43:38', '2024-07-25 12:43:38'),
(16, 'dope-delete', 'web', '2024-07-25 12:43:46', '2024-07-25 12:43:46'),
(17, 'pcr-list', 'web', '2024-07-25 12:44:02', '2024-07-25 12:44:02'),
(18, 'pcr-create', 'web', '2024-07-25 12:44:12', '2024-07-25 12:44:12'),
(19, 'pcr-edit', 'web', '2024-07-25 12:44:24', '2024-07-25 12:44:24'),
(20, 'pcr-delete', 'web', '2024-07-25 12:44:31', '2024-07-25 12:44:31'),
(21, 'reference-list', 'web', '2024-07-25 12:45:01', '2024-07-25 12:45:01'),
(22, 'reference-create', 'web', '2024-07-25 12:45:11', '2024-07-25 12:45:11'),
(23, 'reference-edit', 'web', '2024-07-25 12:45:20', '2024-07-25 12:45:20'),
(24, 'reference-delete', 'web', '2024-07-25 12:45:44', '2024-07-25 12:45:44'),
(25, 'sample-list', 'web', '2024-07-25 12:48:43', '2024-07-25 12:48:43'),
(26, 'sample-create', 'web', '2024-07-25 12:48:53', '2024-07-25 12:48:53'),
(27, 'sample-edit', 'web', '2024-07-25 12:49:00', '2024-07-25 12:49:00'),
(28, 'sample-delete', 'web', '2024-07-25 12:49:06', '2024-07-25 12:49:06'),
(29, 'result-list', 'web', '2024-07-25 12:49:23', '2024-07-25 12:49:23'),
(30, 'result-create', 'web', '2024-07-25 12:49:30', '2024-07-25 12:49:30'),
(31, 'result-edit', 'web', '2024-07-25 12:49:35', '2024-07-25 12:49:35'),
(32, 'result-delete', 'web', '2024-07-25 12:49:44', '2024-07-25 12:49:44'),
(33, 'dashboard-list', 'web', '2024-07-27 14:55:53', '2024-07-27 14:55:53'),
(34, 'dashboard-create', 'web', '2024-07-27 14:56:07', '2024-07-27 14:56:07'),
(35, 'dashboard-edit', 'web', '2024-07-27 14:56:27', '2024-07-27 14:56:27'),
(36, 'dashboard-delete', 'web', '2024-07-27 14:56:36', '2024-07-27 14:56:36'),
(37, 'district-list', 'web', '2024-07-27 14:57:07', '2024-07-27 14:57:07'),
(38, 'district-create', 'web', '2024-07-27 14:57:16', '2024-07-27 14:57:16'),
(39, 'district-edit', 'web', '2024-07-27 14:57:26', '2024-07-27 14:57:26'),
(40, 'district-delete', 'web', '2024-07-27 14:57:34', '2024-07-27 14:57:34'),
(41, 'dope-money-receipt', 'web', '2024-07-27 14:57:58', '2024-07-27 14:57:58'),
(42, 'dope-summary-report', 'web', '2024-07-27 14:58:06', '2024-07-27 14:58:06'),
(43, 'dope-summary-details', 'web', '2024-07-27 14:58:14', '2024-07-27 14:58:14'),
(44, 'dope-due-check', 'web', '2024-07-27 14:58:23', '2024-07-27 14:58:23'),
(45, 'pcr-money-receipt', 'web', '2024-07-27 14:58:41', '2024-07-27 14:58:41'),
(46, 'pcr-summary-report', 'web', '2024-07-27 14:58:51', '2024-07-27 14:58:51'),
(47, 'pcr-summary-details', 'web', '2024-07-27 14:59:00', '2024-07-27 14:59:00'),
(48, 'pcr-due-check', 'web', '2024-07-27 14:59:09', '2024-07-27 14:59:09'),
(49, 'profile-list', 'web', '2024-07-27 15:01:39', '2024-07-27 15:01:39'),
(50, 'profile-create', 'web', '2024-07-27 15:01:45', '2024-07-27 15:01:45'),
(51, 'profile-edit', 'web', '2024-07-27 15:02:08', '2024-07-27 15:02:08'),
(52, 'profile-delete', 'web', '2024-07-27 15:02:17', '2024-07-27 15:02:17'),
(53, 'result-dope-receipt', 'web', '2024-07-27 15:05:30', '2024-07-27 15:05:30'),
(54, 'result-update-report', 'web', '2024-07-27 15:05:42', '2024-07-27 15:05:42'),
(55, 'result-update-status', 'web', '2024-07-27 15:05:53', '2024-07-27 15:05:53'),
(56, 'result-fetch-patient-id', 'web', '2024-07-27 15:06:08', '2024-07-27 15:06:08'),
(57, 'result-update-data', 'web', '2024-07-27 15:06:41', '2024-07-27 15:06:41'),
(58, 'sample-barcode-generate', 'web', '2024-07-27 15:08:31', '2024-07-27 15:08:31'),
(59, 'molecular-create', 'web', '2025-01-01 11:57:28', '2025-01-01 11:57:28'),
(60, 'molecular-edit', 'web', '2025-01-01 11:59:04', '2025-01-01 11:59:04'),
(61, 'molecular-delete', 'web', '2025-01-01 11:59:13', '2025-01-01 11:59:13'),
(62, 'molecular-summary-report', 'web', '2025-01-01 11:59:23', '2025-01-01 11:59:23'),
(63, 'molecular-summary-details', 'web', '2025-01-01 11:59:32', '2025-01-01 11:59:32'),
(64, 'molecular-due-check', 'web', '2025-01-01 11:59:40', '2025-01-01 11:59:40'),
(65, 'molecular-money-receipt', 'web', '2025-01-01 12:02:29', '2025-01-01 12:02:29'),
(66, 'molecular-sample-create', 'web', '2025-01-01 12:33:43', '2025-01-01 12:33:43'),
(67, 'molecular-sample-edit', 'web', '2025-01-01 12:33:57', '2025-01-01 12:33:57'),
(68, 'molecular-sample-delete', 'web', '2025-01-01 12:34:07', '2025-01-01 12:34:07'),
(69, 'molecular-sample-receive', 'web', '2025-01-01 12:34:16', '2025-01-01 12:34:16'),
(70, 'molecular-result-create', 'web', '2025-01-01 12:37:41', '2025-01-01 12:37:41'),
(71, 'molecular-result-edit', 'web', '2025-01-01 12:37:53', '2025-01-01 12:37:53'),
(72, 'molecular-result-delete', 'web', '2025-01-01 12:38:01', '2025-01-01 12:38:01'),
(73, 'molecular-result-report', 'web', '2025-01-01 12:38:11', '2025-01-01 12:38:11'),
(74, 'molecular-list', 'web', '2025-01-02 12:56:51', '2025-01-02 12:56:51'),
(75, 'antigen-list', 'web', '2025-06-16 11:19:05', '2025-06-16 11:19:05'),
(76, 'antigen-create', 'web', '2025-06-16 11:19:15', '2025-06-16 11:19:15'),
(77, 'antigen-edit', 'web', '2025-06-16 11:19:27', '2025-06-16 11:19:27'),
(78, 'antigen-delete', 'web', '2025-06-16 11:19:37', '2025-06-16 11:19:37'),
(79, 'antigen-summary-report', 'web', '2025-06-16 11:19:50', '2025-06-16 11:19:50'),
(80, 'antigen-summary-details', 'web', '2025-06-16 11:19:59', '2025-06-16 11:19:59'),
(81, 'antigen-due-check', 'web', '2025-06-16 11:20:08', '2025-06-16 11:20:08'),
(82, 'antigen-money-receipt', 'web', '2025-06-16 11:29:27', '2025-06-16 11:29:27');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_date` date NOT NULL,
  `supplier_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_in` int DEFAULT NULL,
  `stock_out` int DEFAULT NULL,
  `purchase_price` double(8,2) NOT NULL,
  `sales_price` double(8,2) NOT NULL,
  `previous_price` double(8,2) DEFAULT NULL,
  `profit` double(8,2) DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super-admin', 'web', '2024-07-25 06:56:14', '2024-07-25 06:56:14'),
(2, 'admin', 'web', '2024-07-25 06:56:33', '2024-07-25 06:56:33'),
(3, 'sub-admin', 'web', '2024-07-25 06:56:46', '2024-07-25 06:56:46'),
(4, 'user', 'web', '2024-07-25 06:57:29', '2024-07-25 06:57:29'),
(5, 'general', 'web', '2024-07-25 06:58:06', '2024-07-27 06:40:38');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(1, 2),
(13, 2),
(14, 2),
(15, 2),
(17, 2),
(18, 2),
(19, 2),
(21, 2),
(22, 2),
(23, 2),
(25, 2),
(26, 2),
(27, 2),
(29, 2),
(30, 2),
(31, 2),
(33, 2),
(34, 2),
(35, 2),
(41, 2),
(42, 2),
(43, 2),
(44, 2),
(45, 2),
(46, 2),
(47, 2),
(48, 2),
(49, 2),
(50, 2),
(53, 2),
(54, 2),
(55, 2),
(56, 2),
(57, 2),
(58, 2),
(59, 2),
(60, 2),
(62, 2),
(63, 2),
(64, 2),
(65, 2),
(66, 2),
(67, 2),
(69, 2),
(70, 2),
(71, 2),
(73, 2),
(74, 2),
(13, 3),
(14, 3),
(15, 3),
(17, 3),
(18, 3),
(19, 3),
(25, 3),
(26, 3),
(27, 3),
(29, 3),
(30, 3),
(33, 3),
(41, 3),
(42, 3),
(43, 3),
(44, 3),
(45, 3),
(46, 3),
(47, 3),
(48, 3),
(53, 3),
(56, 3),
(58, 3),
(13, 4),
(14, 4),
(17, 4),
(18, 4),
(21, 4),
(25, 4),
(26, 4),
(29, 4),
(33, 4),
(41, 4),
(42, 4),
(43, 4),
(44, 4),
(45, 4),
(46, 4),
(47, 4),
(48, 4),
(56, 4),
(58, 4),
(13, 5),
(17, 5),
(25, 5),
(33, 5);

-- --------------------------------------------------------

--
-- Table structure for table `rosters`
--

CREATE TABLE `rosters` (
  `id` bigint UNSIGNED NOT NULL,
  `office_start` time NOT NULL DEFAULT '09:00:00',
  `office_end` time NOT NULL DEFAULT '17:00:00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rosters`
--

INSERT INTO `rosters` (`id`, `office_start`, `office_end`, `created_at`, `updated_at`) VALUES
(1, '09:00:00', '17:00:00', '2025-07-07 18:13:35', '2025-07-07 18:13:35'),
(3, '10:00:00', '18:00:00', '2025-07-07 18:57:34', '2025-07-07 18:57:34');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `slider_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `thanas`
--

CREATE TABLE `thanas` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `district_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_status` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `user_status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'didar', 'didarhossain018@gmail.com', NULL, '$2y$12$NffitKwkPAbyjevWvxBs/uYVNJ2X/ZZggPHDLvxbQ23haou2hh20G', 1, 'HIjaZLULdy8uEVVgba3p21psMfxYsYZLjVQkciyR7cyiOOjMcjYMZTAXcbFs', NULL, '2024-07-27 08:08:39'),
(2, 'Adnan', 'adnancct4@gmail.com', NULL, '$2y$12$wpOSFh2PWx7vb68Hc3c0nun9TaX5kM4AaJ2.ypNVVoKin2AWXQtJS', 1, 'iLFUc2h1wt1fUrotmswNn75K23ltVq3HttY4673jixo2zpofpaEQKCkPOhyD', '2024-03-06 09:15:55', '2024-07-30 07:27:58'),
(4, 'Shiblee', 'lee@purob.com', NULL, '$2y$12$YgcJV.7viqksOY1CaBk6pumkK2FM5EYiPlqJx6floa7k384rNv9VK', 1, 'izs4TjifyTa0pVS35X0VSvGiQhZJiFPIX9YuIwxcnaM6qm81MzDAtQBsgaFT', '2024-06-25 05:53:17', '2025-01-19 06:26:06'),
(5, 'Masud', 'masudulhauqe@yahoo.com', NULL, '$2y$12$6wLBrrKsw2.iN0.7Mv58guYBjTPQhtAxzvCFgQvDB6om24RbCgkuK', 1, NULL, '2024-06-25 06:05:19', '2024-08-06 11:00:25'),
(6, 'Aryan', 'faizzaidan6546@gmail.com', NULL, '$2y$12$l/ghp5OC.dLvJdz.vzuwjO/yyfKDyu7vb9XeQg/2YUEaGWXXra5l.', 1, NULL, '2024-06-27 06:51:58', '2024-07-30 07:28:08'),
(7, 'Test id', 'test@gmail.com', NULL, '$2y$12$fzNGhCdAg7L5nF54PtE5J.qdW6Cdl07mwz/14lBvCR5SBPcPVhjm2', 0, NULL, '2024-07-30 07:22:25', '2024-10-11 13:18:06'),
(8, 'Sabbir Ahmed', 'thsnsabbir@gmail.com', NULL, '$2y$12$vetr.6gWATw98Q7k0xBgz.m4zoMEZh.OeSxdmalNK8si0.fSSAxKm', 1, 'EtIISmTaHimUAd4QgnV9KTMi3gWGopApziTbnGVEGTdZ6s4SOtm8HpJSJJ04', '2024-12-12 12:56:00', '2024-12-12 12:56:00'),
(9, 'Shakil', 'nababs@gmail.com', NULL, '$2y$12$ObdXpT0sKKjf8cookNbtpOkSiROMNjgPOEIbGbWrxKgyNGAn6Q4sO', 1, NULL, '2024-12-12 13:21:05', '2024-12-12 13:21:05'),
(10, 'Zahirul Islam', 'zahirulcuctg29@gmail.com', NULL, '$2y$12$q89x55/BcG/AUfsh3LAAr.mJMQeuuaCuWDUo7YtovzP9CZRKdzid6', 1, NULL, '2025-01-17 13:13:19', '2025-01-17 13:14:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donor_members`
--
ALTER TABLE `donor_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_employee_id_unique` (`employee_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `general_members`
--
ALTER TABLE `general_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hot_items`
--
ALTER TABLE `hot_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_id_unique` (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_product_id_unique` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `rosters`
--
ALTER TABLE `rosters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `thanas`
--
ALTER TABLE `thanas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `thanas_district_id_foreign` (`district_id`);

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
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `donor_members`
--
ALTER TABLE `donor_members`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `general_members`
--
ALTER TABLE `general_members`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hot_items`
--
ALTER TABLE `hot_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rosters`
--
ALTER TABLE `rosters`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `thanas`
--
ALTER TABLE `thanas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `thanas`
--
ALTER TABLE `thanas`
  ADD CONSTRAINT `thanas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
