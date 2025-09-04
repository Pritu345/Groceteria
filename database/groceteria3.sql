-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 02, 2023 at 06:56 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `groceteria3`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart_list`
--

CREATE TABLE `cart_list` (
  `id` int(30) NOT NULL,
  `client_id` int(30) NOT NULL,
  `product_id` int(30) NOT NULL,
  `quantity` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_list`
--

INSERT INTO `cart_list` (`id`, `client_id`, `product_id`, `quantity`) VALUES
(19, 4, 18, 1);

-- --------------------------------------------------------

--
-- Table structure for table `category_list`
--

CREATE TABLE `category_list` (
  `id` int(30) NOT NULL,
  `vendor_id` int(30) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category_list`
--

INSERT INTO `category_list` (`id`, `vendor_id`, `name`, `description`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(6, 1, 'Noodles', 'ppp', 1, 0, '2023-05-24 11:09:36', '2023-06-02 09:25:57'),
(7, 1, 'Category 102', 'cherfer', 1, 1, '2023-05-25 11:09:45', '2023-06-02 09:26:33'),
(8, 1, 'Snacks', 'weiueiue', 1, 0, '2022-02-09 11:10:19', '2023-06-02 09:26:26'),
(9, 1, 'Dry fruits , nuts ', 'yiugyg', 1, 0, '2022-02-09 11:10:35', '2023-06-02 09:26:14'),
(10, 8, 'Atta, Rice & Dal', 'atta, rice , dal', 1, 0, '2023-06-01 15:38:11', NULL),
(11, 8, 'Snacks & packaged food', 'all kinds of snacks', 1, 0, '2023-06-01 15:38:29', NULL),
(12, 8, 'Oil and ghee', 'oil,ghee', 1, 0, '2023-06-01 15:38:41', NULL),
(13, 8, 'Detergent and laundry', 'all kinds of detergents,soaps,etc', 1, 0, '2023-06-01 15:39:13', NULL),
(14, 8, 'Dairy products', 'dairy', 1, 0, '2023-06-01 15:39:28', NULL),
(15, 9, 'Atta, Rice & Dal', 'All types', 1, 0, '2023-06-02 07:11:20', NULL),
(16, 9, 'Oil and ghee', 'all types', 1, 0, '2023-06-02 07:11:39', NULL),
(17, 9, 'Snacks & packaged food', 'All types', 1, 0, '2023-06-02 07:11:54', NULL),
(18, 9, 'Detergent and laundry', 'All types', 1, 0, '2023-06-02 07:12:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_list`
--

CREATE TABLE `client_list` (
  `id` int(30) NOT NULL,
  `code` varchar(100) NOT NULL,
  `firstname` text NOT NULL,
  `middlename` text DEFAULT NULL,
  `lastname` text NOT NULL,
  `gender` text NOT NULL,
  `contact` text NOT NULL,
  `address` text NOT NULL,
  `email` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_list`
--

INSERT INTO `client_list` (`id`, `code`, `firstname`, `middlename`, `lastname`, `gender`, `contact`, `address`, `email`, `password`, `avatar`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(1, '202202-00001', 'John', 'D', 'Smith', 'Male', '09123456789', 'This is only my sample address', 'jsmith@sample.com', '1254737c076cf867dc53d60a0364f38e', 'uploads/clients/1.png?v=1644386016', 1, 0, '2022-02-09 13:53:36', '2022-02-10 13:42:53'),
(2, '202202-00002', 'test', 'test', 'test', 'Male', '094564654', 'test', 'test@sample.com', '098f6bcd4621d373cade4e832627b4f6', 'uploads/clients/2.png?v=1644471867', 1, 1, '2022-02-10 13:44:26', '2022-02-10 13:44:35'),
(3, '202306-00001', 'gyuwegyfw', '', 'ewfw', 'Male', '9876543211', 'wefwefw', 'acp@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', NULL, 1, 0, '2023-06-01 12:17:57', NULL),
(4, '202306-00002', 'Pratiksha', '', 'Jha', 'Female', '8822427509', 'Adabari tinali', 'login@gmail.com', '25d55ad283aa400af464c76d713c07ad', NULL, 1, 0, '2023-06-01 21:54:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_id` int(30) NOT NULL,
  `product_id` int(30) NOT NULL,
  `quantity` double NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_id`, `product_id`, `quantity`, `price`, `date_created`) VALUES
(5, 24, 1, 235, '2023-06-02 07:07:45');

-- --------------------------------------------------------

--
-- Table structure for table `order_list`
--

CREATE TABLE `order_list` (
  `id` int(30) NOT NULL,
  `code` varchar(100) NOT NULL,
  `client_id` int(30) NOT NULL,
  `vendor_id` int(30) NOT NULL,
  `total_amount` double NOT NULL DEFAULT 0,
  `delivery_address` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_list`
--

INSERT INTO `order_list` (`id`, `code`, `client_id`, `vendor_id`, `total_amount`, `delivery_address`, `status`, `date_created`, `date_updated`) VALUES
(5, '202306-00001', 4, 8, 235, 'Adabari tinali', 0, '2023-06-02 07:07:45', '2023-06-02 07:07:45');

-- --------------------------------------------------------

--
-- Table structure for table `product_list`
--

CREATE TABLE `product_list` (
  `id` int(30) NOT NULL,
  `vendor_id` int(30) DEFAULT NULL,
  `category_id` int(30) DEFAULT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `image_path` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_list`
--

INSERT INTO `product_list` (`id`, `vendor_id`, `category_id`, `name`, `description`, `price`, `image_path`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(9, 8, 12, 'Ghee', 'Annapurna Ghee 100ml', 90, 'uploads/products/ghee.png', 1, 0, '2023-06-01 15:41:16', '2023-06-01 17:04:12'),
(10, 8, 12, 'Sunflower oil', 'Refined Sunflower oil 1L', 235, 'uploads/products/oil.png', 1, 0, '2023-06-01 17:08:41', '2023-06-01 17:09:55'),
(11, 8, 12, 'Fortune Kachi ghani oil', '&lt;p&gt;Fortune kachi Ghani oil 1L&lt;/p&gt;', 160, 'uploads/products/fortune.png', 1, 0, '2023-06-01 17:12:35', '2023-06-01 17:13:19'),
(12, 8, 12, 'Rice Bran oil', 'Fortune Rice Bran oil 1L', 185, 'uploads/products/rice.png', 1, 0, '2023-06-01 17:14:48', '2023-06-01 17:20:33'),
(13, 8, 12, 'Mustard oil', 'kachi ghani mustard oil 1L', 150, 'uploads/products/mustard.png', 1, 0, '2023-06-01 17:30:49', '2023-06-01 17:31:33'),
(14, 8, 10, 'Aashirwaad Atta', '&lt;p&gt;Atta with multigrains 5kg&lt;/p&gt;', 270, 'uploads/products/atta.jpg', 1, 0, '2023-06-01 17:41:40', '2023-06-01 17:44:02'),
(15, 8, 10, 'Chakki Fresh atta', '&lt;p&gt;Genhu ka atta 5kg&lt;/p&gt;', 260, 'uploads/products/chakki.png', 1, 0, '2023-06-01 17:52:10', '2023-06-01 17:53:28'),
(16, 8, 10, 'Urad dal', '&lt;p&gt;Good life urad dal&amp;nbsp;&lt;/p&gt;', 160, 'uploads/products/urad.png', 1, 0, '2023-06-01 17:57:14', '2023-06-01 17:57:51'),
(17, 8, 10, 'Basmati rice', 'fortune everyday rice 1kg', 150, 'uploads/products/basmati.png', 1, 0, '2023-06-01 18:02:37', '2023-06-01 18:03:56'),
(18, 8, 10, 'India Gate Basmati Rice', '&lt;p&gt;Rozzana Basmati Rice 1kg&lt;/p&gt;', 115, 'uploads/products/india.jpg', 1, 0, '2023-06-01 18:05:07', '2023-06-01 18:06:16'),
(19, 8, 10, 'Rajma', 'Rajma 500g', 140, 'uploads/products/images.jpeg', 1, 0, '2023-06-01 18:09:13', '2023-06-01 18:10:40'),
(20, 8, 10, 'Nutrela soya chunks', '&lt;p&gt;Soya chunks 1kg&lt;/p&gt;', 210, 'uploads/products/soya.png', 1, 0, '2023-06-01 19:53:11', '2023-06-01 19:54:03'),
(21, 8, 13, 'Detergent and bar', '&lt;p&gt;Detergent 80g&lt;/p&gt;', 10, 'uploads/products/bar.png', 1, 0, '2023-06-01 19:55:47', '2023-06-01 19:57:29'),
(22, 8, 13, 'Washing bars', 'Dishwash bar 300g', 30, 'uploads/products/vim.png', 1, 0, '2023-06-01 19:58:30', '2023-06-01 20:00:36'),
(23, 8, 13, 'Tide', '&lt;p&gt;Plus Double Power Rose Detergent Powder&amp;nbsp;&lt;/p&gt;', 160, 'uploads/products/tide.png', 1, 0, '2023-06-01 20:03:35', '2023-06-01 20:04:19'),
(24, 8, 13, 'Comfort', '&lt;p&gt;After wash morning fresh fabric conditioner 860ml&lt;/p&gt;', 235, 'uploads/products/download.png', 1, 0, '2023-06-01 20:07:04', '2023-06-01 20:09:13'),
(25, 8, 13, 'Dish cleaning gel', '&lt;p&gt;Dish cleaning gel 0.75L&lt;/p&gt;', 200, 'uploads/products/dish.png', 1, 0, '2023-06-01 20:12:57', '2023-06-01 20:13:41'),
(26, 8, 14, 'Butter', '&lt;p&gt;Amul Garlic and herbs salted butter 100g&lt;/p&gt;', 57, 'uploads/products/butter.jpg', 1, 0, '2023-06-01 20:30:04', '2023-06-01 20:33:47'),
(27, 8, 14, 'Amul cheese', '&lt;p&gt;Amul cheese slices 200g&lt;/p&gt;', 140, 'uploads/products/cheese.png', 1, 0, '2023-06-01 20:40:02', '2023-06-01 20:40:52'),
(28, 8, 11, 'Maggie', 'Instant noodles vegetarian', 10, 'uploads/products/maggie.png', 1, 0, '2023-06-01 20:44:21', '2023-06-01 20:44:58'),
(29, 8, 11, 'NutriChoice biscuits', '&lt;p&gt;Britannia Nutrichoice high fibre buiscuits Digestive 1kg&lt;/p&gt;', 200, 'uploads/products/nutri.png', 1, 0, '2023-06-01 20:48:23', '2023-06-01 20:50:28'),
(30, 8, 14, 'Corn flakes', '&lt;p&gt;Corn flakes power of energy 1200g&lt;/p&gt;', 480, 'uploads/products/corn.png', 1, 0, '2023-06-01 20:53:46', '2023-06-01 20:54:36'),
(31, 8, 11, 'Peanut butter', '&lt;p&gt;Peanut butter 900g&lt;/p&gt;', 380, 'uploads/products/peanut.png', 1, 0, '2023-06-01 21:19:33', '2023-06-01 21:20:27'),
(32, 9, 16, 'Ghee', '&lt;p&gt;Anapurna ghee 100ml glass bottle&lt;/p&gt;', 90, 'uploads/products/ghee.png', 1, 0, '2023-06-02 07:14:15', '2023-06-02 07:15:09'),
(33, 9, 15, 'Aashirwaad Atta', '&lt;p&gt;Sudh chaki atta 10kg&lt;/p&gt;', 530, 'uploads/products/atta.jpg', 1, 0, '2023-06-02 07:15:58', '2023-06-02 07:16:48'),
(34, 9, 16, 'Fortune Kachi ghani oil ', '&lt;p&gt;Fortune kachi ghani oil 1L&lt;/p&gt;', 190, NULL, 1, 1, '2023-06-02 07:18:12', '2023-06-02 07:19:36'),
(35, 9, 16, 'oil', '&lt;p&gt;Fortune oil 1L&lt;/p&gt;', 190, NULL, 1, 1, '2023-06-02 07:20:06', '2023-06-02 07:21:14'),
(36, 9, 16, 'Dhara oil', '&lt;p&gt;Dhara kachi gani oil 1L&lt;/p&gt;', 170, NULL, 1, 1, '2023-06-02 07:22:00', '2023-06-02 09:28:30');

-- --------------------------------------------------------

--
-- Table structure for table `shop_type_list`
--

CREATE TABLE `shop_type_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shop_type_list`
--

INSERT INTO `shop_type_list` (`id`, `name`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(1, 'Dry Goods', 1, 0, '2022-02-09 08:49:34', NULL),
(2, 'Cosmetics', 1, 0, '2022-02-09 08:49:46', NULL),
(3, 'Produce', 1, 0, '2022-02-09 08:50:31', NULL),
(4, 'Anyy', 1, 0, '2022-02-09 08:50:36', '2022-02-09 08:50:57'),
(5, 'Others', 1, 1, '2022-02-09 08:50:41', '2022-02-09 08:50:45');

-- --------------------------------------------------------

--
-- Table structure for table `system_info`
--

CREATE TABLE `system_info` (
  `id` int(30) NOT NULL,
  `meta_field` text NOT NULL,
  `meta_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_info`
--

INSERT INTO `system_info` (`id`, `meta_field`, `meta_value`) VALUES
(1, 'name', 'GROCETERIA'),
(6, 'short_name', 'GROCETERIA'),
(11, 'logo', 'uploads/logo-1644367440.png'),
(13, 'user_avatar', 'uploads/user_avatar.jpg'),
(14, 'cover', 'uploads/cover-1644367404.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(50) NOT NULL,
  `firstname` varchar(250) NOT NULL,
  `lastname` varchar(250) NOT NULL,
  `username` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `date_added` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `username`, `password`, `avatar`, `last_login`, `type`, `date_added`, `date_updated`) VALUES
(1, 'Adminstrator', 'Admin', 'admin', '0192023a7bbd73250516f069df18b500', 'uploads/avatar-1.png?v=1644472635', NULL, 1, '2023-05-23 14:02:37', '2023-05-25 13:57:15');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_list`
--

CREATE TABLE `vendor_list` (
  `id` int(30) NOT NULL,
  `code` varchar(100) NOT NULL,
  `shop_type_id` int(30) NOT NULL,
  `shop_name` text NOT NULL,
  `shop_owner` text NOT NULL,
  `contact` text NOT NULL,
  `username` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor_list`
--

INSERT INTO `vendor_list` (`id`, `code`, `shop_type_id`, `shop_name`, `shop_owner`, `contact`, `username`, `password`, `avatar`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(1, '202202-00001', 4, 'Shop101', 'Shop 101 Owner', '09123456788', 'shop101', 'ee6c4d4ba80f29dd389f0deb8863de69', 'uploads/vendors/1.png?v=1644375053', 1, 0, '2023-05-20 10:50:53', '2023-05-23 13:43:21'),
(8, '202306-00001', 4, 'Urmi Super Mart', 'Urmi', '9876543211', 'urmi', '25d55ad283aa400af464c76d713c07ad', 'uploads/products/urmi.jpeg', 1, 0, '2023-06-01 15:37:02', '2023-06-02 09:20:48'),
(9, '202306-00002', 4, 'Sara mini mart', 'Sara', '9864840107', 'Sara', '25f9e794323b453885f5181f1b624d0b', 'uploads/products/sara.jpeg', 1, 0, '2023-06-02 07:10:24', '2023-06-02 09:17:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart_list`
--
ALTER TABLE `cart_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `category_list`
--
ALTER TABLE `category_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vendor_id` (`vendor_id`);

--
-- Indexes for table `client_list`
--
ALTER TABLE `client_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `order_list`
--
ALTER TABLE `order_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `vendor_id` (`vendor_id`);

--
-- Indexes for table `product_list`
--
ALTER TABLE `product_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vendor_id` (`vendor_id`),
  ADD KEY `category_id` (`category_id`) USING BTREE;

--
-- Indexes for table `shop_type_list`
--
ALTER TABLE `shop_type_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_info`
--
ALTER TABLE `system_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor_list`
--
ALTER TABLE `vendor_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_type_id` (`shop_type_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart_list`
--
ALTER TABLE `cart_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `category_list`
--
ALTER TABLE `category_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `client_list`
--
ALTER TABLE `client_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `order_list`
--
ALTER TABLE `order_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product_list`
--
ALTER TABLE `product_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `shop_type_list`
--
ALTER TABLE `shop_type_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `system_info`
--
ALTER TABLE `system_info`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `vendor_list`
--
ALTER TABLE `vendor_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_list`
--
ALTER TABLE `cart_list`
  ADD CONSTRAINT `cart_list_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_list_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `category_list`
--
ALTER TABLE `category_list`
  ADD CONSTRAINT `category_list_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_list`
--
ALTER TABLE `order_list`
  ADD CONSTRAINT `order_list_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_list_ibfk_2` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_list`
--
ALTER TABLE `product_list`
  ADD CONSTRAINT `product_list_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendor_list` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `product_list_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vendor_list`
--
ALTER TABLE `vendor_list`
  ADD CONSTRAINT `vendor_list_ibfk_1` FOREIGN KEY (`shop_type_id`) REFERENCES `shop_type_list` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
