-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 25, 2025 at 09:32 AM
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
-- Database: `e_commerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `category_id` int(11) NOT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_code` varchar(50) DEFAULT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_code`, `category_name`, `image`, `status`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'ELE001', 'Electronics', 'electronics.jpg', 'active', 1, '2025-09-19 05:01:08', '2025-09-19 06:10:44', NULL, 1, 1),
(2, 'MOB002', 'Mobiles & Accessories', 'mobiles-accessories.jpg', 'active', 1, '2025-09-19 05:03:16', '2025-09-19 06:11:01', NULL, 1, 1),
(3, 'LAP003', 'Laptops & Computers', 'laptop-computers.jpg', 'active', 1, '2025-09-19 05:03:58', '2025-09-19 06:11:21', NULL, 1, 1),
(4, 'HOM004', 'Home Appliances', 'home.jpg', 'active', 1, '2025-09-19 05:04:37', '2025-09-19 06:11:41', NULL, 1, 1),
(5, 'FAM005', 'Fashion - Men', 'fashion-men.jpg', 'active', 1, '2025-09-19 05:05:33', '2025-09-19 05:05:33', NULL, 1, NULL),
(6, 'FAW006', 'Fashion - Women', 'fashion-women.jpg', 'active', 1, '2025-09-19 05:06:23', '2025-09-19 05:06:23', NULL, 1, NULL),
(7, 'KID007', 'Kids & Toys', 'kids-toys.jpg', 'active', 1, '2025-09-19 05:06:44', '2025-09-19 05:06:44', NULL, 1, NULL),
(8, 'FUR008', 'Furniture', 'furniture.jpg', 'active', 1, '2025-09-19 05:07:07', '2025-09-19 05:07:07', NULL, 1, NULL),
(9, 'GRO009', 'Groceries', 'groceries.jpg', 'active', 1, '2025-09-19 05:07:24', '2025-09-19 05:07:24', NULL, 1, NULL),
(10, 'BKS010', 'Books & Stationery', 'books-stationery.jpg', 'active', 1, '2025-09-19 05:07:58', '2025-09-19 05:07:58', NULL, 1, NULL),
(11, 'BPC011', 'Beauty & Personal Care', 'beauty-personal care.jpg', 'active', 1, '2025-09-19 05:08:14', '2025-09-19 05:08:14', NULL, 1, NULL),
(12, 'SPF012', 'Sports & Fitness', 'sports-fitness.jpg', 'active', 1, '2025-09-19 05:08:43', '2025-09-19 05:08:43', NULL, 1, NULL),
(13, 'AUT013', 'Automotive', 'automotive.jpg', 'active', 1, '2025-09-19 05:08:53', '2025-09-19 05:08:53', NULL, 1, NULL),
(14, 'JWL014', 'Jewellery & Watches', 'jewellery-watches.jpg', 'active', 1, '2025-09-19 05:09:21', '2025-09-19 05:09:21', NULL, 1, NULL),
(16, 'TRV015', 'Luggages', '1758630046.jpg', 'active', 1, '2025-09-23 06:11:18', '2025-09-23 06:50:46', NULL, 1, 1),
(17, 'PET016', 'Pet Supplies', '1758629982.jpg', 'active', 1, '2025-09-23 06:49:42', '2025-09-23 06:49:42', NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int(11) NOT NULL,
  `state_id` int(11) NOT NULL,
  `city_code` varchar(10) DEFAULT NULL,
  `city_name` varchar(100) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `state_id`, `city_code`, `city_name`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 1, 'Vijayawada', 'Vijayawadaddd', 1, '2025-09-19 03:28:58', '2025-09-19 03:42:30', NULL, 1, 1),
(2, 23, 'Chennai', 'Chennai', 1, '2025-09-19 03:45:15', '2025-09-19 03:45:15', NULL, 1, NULL),
(3, 1, 'Tirupati', 'Tirupati', 1, '2025-09-19 03:47:17', '2025-09-19 03:49:23', NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int(11) NOT NULL,
  `country_code` varchar(10) DEFAULT NULL,
  `country_name` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `country_code`, `country_name`, `status`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'INDIA-IN', 'INDIA', '1', 1, '2025-09-17 06:36:10', '2025-09-17 06:36:10', NULL, 1, 1),
(2, 'AFG', 'Afghanistan', '1', 1, '2025-09-18 04:33:03', '2025-09-18 04:33:03', NULL, 1, 1),
(3, 'FRA', 'France', '1', 1, '2025-09-18 04:36:39', '2025-09-18 04:36:39', NULL, 1, 1),
(4, 'DEU', 'Germany', '1', 1, '2025-09-18 04:47:55', '2025-09-18 04:47:55', NULL, 1, 1),
(6, 'JAM', 'Jamaica', '1', 1, '2025-09-19 23:50:41', '2025-09-19 23:50:41', NULL, 1, 1),
(7, 'MDV', 'Maldives', '1', 1, '2025-09-19 23:51:22', '2025-09-20 00:06:52', NULL, 1, 1),
(8, 'MNG', 'Mongolia', '1', 1, '2025-09-19 23:54:07', '2025-09-20 00:09:08', NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `discounts`
--

CREATE TABLE `discounts` (
  `id` int(11) NOT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `type` enum('%','$') DEFAULT NULL,
  `discount_value` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `discounts`
--

INSERT INTO `discounts` (`id`, `coupon_code`, `type`, `discount_value`, `start_date`, `end_date`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'D4C20SAVE9', '%', 30.00, '2025-09-22', '2025-10-01', 1, '2025-09-22 03:40:05', '2025-09-22 03:40:05', NULL, 1, NULL),
(2, '5DISCOUNT20M', '$', 500.00, '2025-09-25', '2025-10-12', 1, '2025-09-22 04:02:20', '2025-09-22 04:02:20', NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` enum('pending','shipment','partial delivered','delivered') DEFAULT NULL,
  `address` text DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_product`
--

CREATE TABLE `order_product` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `status` enum('in-stock','out-stock') DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `org_amount` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` int(11) NOT NULL,
  `org_name` varchar(255) NOT NULL,
  `map_halt` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organizations`
--

INSERT INTO `organizations` (`id`, `org_name`, `map_halt`, `status`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'zencart', '1', '1', '2025-09-17 05:38:48', '2025-09-17 05:38:48', NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `description`, `image`, `price`, `category_id`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'Table Fan', 'Electric Table Fan is one of the common electric appliances used in houses, offices, shops and business establishments to provide air circulation and to cool down temperature. Fan circulates the air, which enhances the evaporation rate of sweat from body, due to which body is cooled.', '68d0f6e579f93.jpg', 6500.00, 4, 1, '2025-09-19 07:05:08', '2025-09-22 01:42:38', NULL, 1, 1),
(2, 'i-phone', 'A portable electronic device that enables wireless telecommunications over a cellular network, allowing users to make calls and send messages from almost anywhere. Beyond basic communication, modern mobiles offer advanced functionalities like internet browsing, running apps, and accessing multimedia', '02oyYDUp7RywhsbM8BQeHKznrBbq9haxAeEk9Xjj.jpg', 89900.00, 2, 1, '2025-09-19 07:30:41', '2025-09-19 07:30:41', NULL, 1, NULL),
(3, 'Sofa', 'If only two people can fit, it\'s a love seat. And if it\'s only big enough for you and your pet hedgehog, it\'s an armchair. Sofas are typically upholstered, with a high back and arms.', '68d0fd5de23be.jpg', 75000.00, 8, 1, '2025-09-22 02:10:14', '2025-09-22 02:10:14', NULL, 1, NULL),
(4, 'Samsung s23 ultra', 'A curved 6.8-inch (173 mm) display with a variable refresh rate starting at 1 Hz, 8 GB or 12 GB of RAM, storage options from 256 GB to 1 TB, and the largest battery capacity in the lineup.', '68d395c6e34bd.jpg', 109999.00, 2, 1, '2025-09-24 01:25:02', '2025-09-24 04:07:27', NULL, 1, 1),
(5, 'OPPO Reno13 5G', 'A stylish, AI-powered smartphone featuring a 6.59-inch 1.5K OLED display with a 120Hz refresh rate, a powerful MediaTek Dimensity 8350 SoC, a 50MP main and 50MP front camera system, and an IP69-rated durable metal and glass build. It is powered by a 5,600mAh battery with 80W SUPERVOOC fast charging and runs ColorOS 15 based on Android 15.', '1758706721.jpg', 42000.00, 2, 1, '2025-09-24 01:45:13', '2025-09-24 04:08:41', NULL, 1, 1),
(6, 'T-shirt', 'T-shirts are typically made of cotton textile in a stockinette or jersey knit, which has a distinctively pliable texture compared to shirts made of woven cloth.', '1758713813.jpg', 450.00, 5, 1, '2025-09-24 06:06:53', '2025-09-24 06:06:53', NULL, 1, NULL),
(7, 'adidas', 'Step into comfort and style with UrbanFlex Sneakers—designed for everyday wear with breathable mesh and cushioned soles.', '1758777068.jpg', 4599.00, 12, 1, '2025-09-24 23:41:09', '2025-09-24 23:41:09', NULL, 1, NULL),
(8, 'Puma', 'Step into comfort and style with UrbanFlex Sneakers—designed for everyday wear with breathable mesh and cushioned soles.', '1758777193.jpg', 7899.00, 12, 1, '2025-09-24 23:43:13', '2025-09-24 23:43:13', NULL, 1, NULL),
(9, 'U.S. Polo Assn. Men\'s Adrick 3.0 Sandals', 'Step into comfort and style with UrbanFlex Sandal—designed for everyday wear with breathable mesh and cushioned soles.', '1758777404.jpg', 839.00, 12, 1, '2025-09-24 23:46:44', '2025-09-24 23:46:44', NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `state_code` varchar(10) DEFAULT NULL,
  `state_name` varchar(100) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `country_id`, `state_code`, `state_name`, `org_id`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 1, 'AP', 'Andhra Pradesh', 1, '2025-09-17 06:53:57', '2025-09-18 07:11:27', NULL, 1, 1),
(2, 1, 'AR', 'Arunachal Pradesh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(3, 1, 'AS', 'Assam', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(4, 1, 'BR', 'Bihar', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(5, 1, 'CT', 'Chhattisgarh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(6, 1, 'GA', 'Goa', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(7, 1, 'GJ', 'Gujarat', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(8, 1, 'HR', 'Haryana', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(9, 1, 'HP', 'Himachal Pradesh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(10, 1, 'JH', 'Jharkhand', 1, '2025-09-17 06:53:57', '2025-09-20 00:13:09', NULL, 1, 1),
(11, 1, 'KA', 'Karnataka', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(12, 1, 'KL', 'Kerala', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(13, 1, 'MP', 'Madhya Pradesh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(14, 1, 'MH', 'Maharashtra', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(15, 1, 'MN', 'Manipur', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(16, 1, 'ML', 'Meghalaya', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(17, 1, 'MZ', 'Mizoram', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(18, 1, 'NL', 'Nagaland', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(19, 1, 'OR', 'Odisha', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(20, 1, 'PB', 'Punjab', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(21, 1, 'RJ', 'Rajasthan', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(22, 1, 'SK', 'Sikkim', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(23, 1, 'TN', 'Tamil Nadu', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(24, 1, 'TG', 'Telangana', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(25, 1, 'TR', 'Tripura', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(26, 1, 'UP', 'Uttar Pradesh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(27, 1, 'UK', 'Uttarakhand', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(28, 1, 'WB', 'West Bengal', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(29, 1, 'AN', 'Andaman and Nicobar Islands', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(30, 1, 'CH', 'Chandigarh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(31, 1, 'DH', 'Dadra and Nagar Haveli and Daman and Diu', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(32, 1, 'DL', 'Delhi', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(33, 1, 'JK', 'Jammu and Kashmir', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(34, 1, 'LA', 'Ladakh', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(35, 1, 'LD', 'Lakshadweep', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(36, 1, 'PY', 'Puducherry', 1, '2025-09-17 06:53:57', '2025-09-17 06:53:57', NULL, 1, 1),
(37, 4, 'BM', 'Berman', 1, '2025-09-19 02:04:11', '2025-09-19 02:06:01', NULL, NULL, 1),
(38, 2, 'FR', 'Farah', 1, '2025-09-19 02:07:16', '2025-09-19 02:07:55', NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `org_id` int(11) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `contact_number`, `address`, `state`, `city`, `org_id`, `role`, `created_at`, `updated_at`, `deleted_at`, `created_by`, `updated_by`) VALUES
(1, 'Admin', 'admin@zencart.com', '$2y$12$ja5EOQCzZz2DqG4nrSshMOQIcQK9OKfhgLylZst3fjYAO55gmuMk2', '', '', '', '', 1, 'admin', '2025-09-18 01:31:59', '2025-09-18 01:31:59', NULL, NULL, NULL),
(2, 'Ravi Shankar', 'ravi89@gmail.com', '$2y$12$uZdDH7cn0SOFUORKlQBfu.TAb2eiqr5PMcq0JOZJQ212Sm07lWX/C', '8939197520', '5/23, Raja street, K.K.Nagar, Redhills', 'Tamil Nadu', 'Chennai', 1, 'user', '2025-09-20 03:37:13', '2025-09-20 03:37:41', NULL, 2, 2),
(3, 'Praveen', 'praveen273@gmail.com', '$2y$12$w98Re/SnQ9DvawhJMKIg8uYkbeLByslusqU0dShMTlUE2HiZnSyOm', '7345290402', '2/333, Balaganesan Nagar, Redhills', 'Tamil Nadu', 'Chennai', 1, 'user', '2025-09-20 03:52:07', '2025-09-20 03:52:07', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `org_id` (`org_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_code` (`category_code`),
  ADD KEY `fk_categories_org` (`org_id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_cities_state` (`state_id`),
  ADD KEY `fk_cities_org` (`org_id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `country_code` (`country_code`),
  ADD KEY `fk_countries_org` (`org_id`);

--
-- Indexes for table `discounts`
--
ALTER TABLE `discounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupon_code` (`coupon_code`),
  ADD KEY `fk_discounts_org` (`org_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_user` (`user_id`),
  ADD KEY `fk_orders_org` (`org_id`);

--
-- Indexes for table `order_product`
--
ALTER TABLE `order_product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_order_product` (`order_id`,`product_id`,`org_id`),
  ADD KEY `fk_op_product` (`product_id`),
  ADD KEY `fk_op_category` (`category_id`),
  ADD KEY `fk_op_user` (`user_id`),
  ADD KEY `fk_op_org` (`org_id`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `map_halt` (`map_halt`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_products_category` (`category_id`),
  ADD KEY `fk_products_org` (`org_id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_states_country` (`country_id`),
  ADD KEY `fk_states_org` (`org_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_org` (`org_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `discounts`
--
ALTER TABLE `discounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_product`
--
ALTER TABLE `order_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_3` FOREIGN KEY (`org_id`) REFERENCES `users` (`org_id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `fk_categories_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `fk_cities_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`),
  ADD CONSTRAINT `fk_cities_state` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`);

--
-- Constraints for table `countries`
--
ALTER TABLE `countries`
  ADD CONSTRAINT `fk_countries_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);

--
-- Constraints for table `discounts`
--
ALTER TABLE `discounts`
  ADD CONSTRAINT `fk_discounts_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`),
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_product`
--
ALTER TABLE `order_product`
  ADD CONSTRAINT `fk_op_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `fk_op_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `fk_op_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`),
  ADD CONSTRAINT `fk_op_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_op_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `fk_products_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);

--
-- Constraints for table `states`
--
ALTER TABLE `states`
  ADD CONSTRAINT `fk_states_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  ADD CONSTRAINT `fk_states_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_org` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
