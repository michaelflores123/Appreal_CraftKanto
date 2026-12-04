-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 10:32 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kanto_craft_apparel_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone_number` varchar(30) NOT NULL,
  `email` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `first_name`, `last_name`, `phone_number`, `email`) VALUES
(1, 'Sofia', 'Lim', '0917-555-0101', 'sofia.lim@gmail.com'),
(2, 'Daniel', 'Tan', '0918-555-0102', 'daniel.tan@tuta.com'),
(3, 'Mikaela', 'Sy', '0919-555-0103', 'mikaela.sy@icloud.com'),
(4, 'Gabriel', 'Ramos', '0920-555-0104', 'gabriel.ramos@gmail.com'),
(5, 'Chloe', 'Ong', '0921-555-0105', 'chloe.ong@yahoo.com'),
(6, 'Ethan', 'Co', '0922-555-0106', 'ethan.co@outlook.com'),
(7, 'Hannah', 'Chua', '0923-555-0107', 'hannah.chua@tuta.com'),
(8, 'Lucas', 'Go', '0924-555-0108', 'lucas.go@icloud.com'),
(9, 'Isabelle', 'Lee', '0925-555-0109', 'isabelle.lee@gmail.com'),
(10, 'Noah', 'Dizon', '0926-555-0110', 'noah.dizon@yahoo.com'),
(11, 'Tessa', 'Alvarez', '0927-555-0111', 'tessa.alvarez@outlook.com'),
(12, 'Adrian', 'Delgado', '0928-555-0112', 'adrian.delgado@gmail.com'),
(13, 'Kyla', 'Soriano', '0929-555-0113', 'kyla.soriano@tuta.com'),
(14, 'Caleb', 'Pascual', '0930-555-0114', 'caleb.pascual@icloud.com'),
(15, 'Nadia', 'Aquino', '0931-555-0115', 'nadia.aquino@gmail.com'),
(16, 'Liam', 'Bautista', '0932-555-0116', 'liam.bautista@yahoo.com'),
(17, 'Maya', 'Villanueva', '0933-555-0117', 'maya.villanueva@outlook.com'),
(18, 'Julian', 'Cruz', '0934-555-0118', 'julian.cruz@gmail.com'),
(19, 'Bianca', 'Mendoza', '0935-555-0119', 'bianca.mendoza@tuta.com'),
(20, 'Marco', 'Castillo', '0936-555-0120', 'marco.castillo@icloud.com'),
(21, 'Alyssa', 'Fernandez', '0937-555-0121', 'alyssa.fernandez@gmail.com'),
(22, 'Enzo', 'Torres', '0938-555-0122', 'enzo.torres@yahoo.com'),
(23, 'Camille', 'Navarro', '0939-555-0123', 'camille.navarro@outlook.com'),
(24, 'Rafael', 'Rivera', '0940-555-0124', 'rafael.rivera@gmail.com'),
(25, 'Bea', 'Perez', '0941-555-0125', 'bea.perez@tuta.com');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `job_role` varchar(60) NOT NULL,
  `hire_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `first_name`, `last_name`, `job_role`, `hire_date`) VALUES
(1, 'Marco', 'Santos', 'Production Supervisor', '2023-03-15'),
(2, 'Alyssa', 'Reyes', 'Lead Sewer', '2023-07-01'),
(3, 'Jillian', 'Cruz', 'Store Manager', '2024-01-10'),
(4, 'Paolo', 'Mendoza', 'Kiosk Sales Associate', '2024-05-20'),
(5, 'Camille', 'Bautista', 'Kiosk Sales Associate', '2024-08-12'),
(6, 'Renz', 'Villanueva', 'Footwear Cobbler', '2023-11-05'),
(7, 'Bea', 'Flores', 'Store Associate', '2025-02-18'),
(8, 'Kenji', 'Navarro', 'Inventory Coordinator', '2024-09-01'),
(9, 'Rafael', 'Aquino', 'Sewer', '2024-10-15'),
(10, 'Sofia', 'Mercado', 'Store Associate', '2024-11-04'),
(11, 'Miguel', 'Ramos', 'Kiosk Sales Associate', '2025-01-12'),
(12, 'Andrea', 'Dela Cruz', 'Quality Control Inspector', '2025-03-01'),
(13, 'Gabriel', 'Torres', 'Footwear Cobbler', '2025-04-19'),
(14, 'Clarissa', 'Villamor', 'Store Associate', '2025-05-10');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `inventory_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity_on_hand` int(11) NOT NULL,
  `reorder_level` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`inventory_id`, `product_id`, `quantity_on_hand`, `reorder_level`) VALUES
(1, 2, 140, 50),
(2, 2, 24, 10),
(3, 3, 12, 8),
(4, 7, 18, 8),
(5, 12, 15, 6),
(6, 21, 85, 30),
(7, 22, 9, 6),
(8, 27, 16, 8);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_date` datetime NOT NULL,
  `total_amount` double NOT NULL,
  `order_status` enum('Completed','Pending','Cancelled') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `order_date`, `total_amount`, `order_status`) VALUES
(1, 1, '2026-05-02 00:00:00', 2240, 'Completed'),
(2, 2, '2026-11-03 13:40:00', 2890, 'Completed'),
(3, 3, '2026-11-04 09:20:00', 1500, 'Completed'),
(4, 4, '2026-05-05 14:10:00', 3120, 'Completed'),
(5, 5, '2026-03-12 10:45:00', 1850, 'Cancelled'),
(6, 6, '2026-08-07 16:30:00', 950, 'Pending'),
(7, 7, '2026-08-08 11:00:00', 4200, 'Completed'),
(8, 8, '2026-05-09 15:15:00', 2100, 'Cancelled'),
(9, 9, '2026-05-10 08:50:00', 1780, 'Completed'),
(10, 10, '2026-05-11 12:25:00', 3450, 'Cancelled'),
(11, 11, '2026-08-07 17:40:00', 2600, 'Completed'),
(12, 12, '2026-07-24 09:05:00', 1290, 'Cancelled'),
(13, 13, '2026-07-14 13:55:00', 3890, 'Completed'),
(14, 14, '2026-01-09 10:15:00', 1420, 'Pending'),
(15, 15, '2026-05-22 14:50:00', 2950, 'Completed'),
(16, 16, '2026-06-14 10:30:00', 2450, 'Completed'),
(17, 17, '2026-09-18 14:15:00', 3100, 'Completed'),
(18, 18, '2026-10-05 11:45:00', 1650, 'Cancelled'),
(19, 19, '2026-11-20 16:10:00', 2780, 'Completed'),
(20, 20, '2026-12-01 09:50:00', 1890, 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `line_total` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `line_total`) VALUES
(1, 1, 2, 1, 790),
(2, 1, 7, 1, 1450),
(3, 2, 21, 1, 2890),
(4, 3, 2, 1, 1500),
(5, 4, 21, 1, 3120),
(6, 5, 7, 1, 1850),
(7, 6, 2, 1, 950),
(8, 7, 21, 1, 4200),
(9, 8, 7, 1, 2100),
(10, 9, 2, 1, 1780),
(11, 10, 21, 1, 3450),
(12, 11, 7, 1, 2600),
(13, 12, 2, 1, 1290),
(14, 13, 21, 1, 3890),
(15, 14, 7, 1, 1420),
(16, 15, 21, 1, 2950);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(120) NOT NULL,
  `category` enum('Apparel','Footwear') NOT NULL,
  `size_label` varchar(20) NOT NULL,
  `unit_price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category`, `size_label`, `unit_price`) VALUES
(1, 'Heavyweight Boxy Tee - Black', 'Apparel', 'Small', 790),
(2, 'Heavyweight Boxy Tee - Black', 'Apparel', 'Medium', 790),
(3, 'Heavyweight Boxy Tee - Black', 'Apparel', 'Large', 790),
(4, 'Heavyweight Boxy Tee - White', 'Apparel', 'Medium', 790),
(5, 'Heavyweight Boxy Tee - White', 'Apparel', 'Large', 790),
(6, 'Relaxed Linen Overshirt - Olive', 'Apparel', 'Small', 1450),
(7, 'Relaxed Linen Overshirt - Olive', 'Apparel', 'Medium', 1450),
(8, 'Relaxed Linen Overshirt - Olive', 'Apparel', 'Large', 1450),
(9, 'Relaxed Linen Overshirt - Sand', 'Apparel', 'Medium', 1450),
(10, 'Relaxed Linen Overshirt - Sand', 'Apparel', 'Large', 1450),
(11, 'Pleated Chino Trouser - Khaki', 'Apparel', 'Waist 30', 1690),
(12, 'Pleated Chino Trouser - Khaki', 'Apparel', 'Waist 32', 1690),
(13, 'Pleated Chino Trouser - Khaki', 'Apparel', 'Waist 34', 1690),
(14, 'Pleated Chino Trouser - Charcoal', 'Apparel', 'Waist 32', 1690),
(15, 'Pleated Chino Trouser - Charcoal', 'Apparel', 'Waist 34', 1690),
(16, 'French Terry Hoodie - Ash Grey', 'Apparel', 'Medium', 1850),
(17, 'French Terry Hoodie - Ash Grey', 'Apparel', 'Large', 1850),
(18, 'Utility Work Jacket - Navy', 'Apparel', 'Medium', 2250),
(19, 'Utility Work Jacket - Navy', 'Apparel', 'Large', 2250),
(20, 'Court Low-Top Sneaker - White', 'Footwear', 'EU 40', 2890),
(21, 'Court Low-Top Sneaker - White', 'Footwear', 'EU 41', 2890),
(22, 'Court Low-Top Sneaker - White', 'Footwear', 'EU 42', 2890),
(23, 'Court Low-Top Sneaker - White', 'Footwear', 'EU 43', 2890),
(24, 'Court Low-Top Sneaker - Slate', 'Footwear', 'EU 41', 2890),
(25, 'Court Low-Top Sneaker - Slate', 'Footwear', 'EU 42', 2890),
(26, 'Molded Cork Slide - Brown', 'Footwear', 'EU 40', 1150),
(27, 'Molded Cork Slide - Brown', 'Footwear', 'EU 41', 1150),
(28, 'Molded Cork Slide - Brown', 'Footwear', 'EU 42', 1150),
(29, 'Molded Cork Slide - Black', 'Footwear', 'EU 41', 1150),
(30, 'Everyday Derby Boot - Tan', 'Footwear', 'EU 41', 3450),
(31, 'Everyday Derby Boot - Tan', 'Footwear', 'EU 42', 3450),
(32, 'Everyday Derby Boot - Tan', 'Footwear', 'EU 43', 3450),
(33, 'Everyday Derby Boot - Espresso', 'Footwear', 'EU 42', 3450),
(34, 'Canvas Slip-On Runner - Cream', 'Footwear', 'EU 41', 1990),
(35, 'Canvas Slip-On Runner - Cream', 'Footwear', 'EU 42', 1990);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `fk_inv_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_ord_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `fk_oi_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;