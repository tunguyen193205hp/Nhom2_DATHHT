-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 08:10 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `docongnghe`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `audit_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` bigint(20) DEFAULT NULL,
  `detail` varchar(500) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--



-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `cart_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--



-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` bigint(20) NOT NULL,
  `cart_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1 CHECK (`quantity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--



-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`, `slug`, `description`, `created_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Điện thoại thông minh các hãng', '2026-01-12 09:00:00'),
(2, 'Laptop', 'laptop', 'Máy tính xách tay học tập và văn phòng', '2026-01-12 09:00:00'),
(3, 'Máy tính bảng', 'may-tinh-bang', 'Máy tính bảng giải trí và làm việc', '2026-01-12 09:00:00'),
(4, 'Phụ kiện', 'phu-kien', 'Tai nghe, chuột, sạc và phụ kiện', '2026-01-12 09:00:00'),
(5, 'Đồng hồ thông minh', 'dong-ho-thong-minh', 'Đồng hồ và vòng đeo tay thông minh', '2026-01-12 09:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `credit_limit_history`
--

CREATE TABLE `credit_limit_history` (
  `history_id` bigint(20) NOT NULL,
  `wallet_id` bigint(20) NOT NULL,
  `old_limit` decimal(15,0) NOT NULL CHECK (`old_limit` >= 0),
  `new_limit` decimal(15,0) NOT NULL CHECK (`new_limit` >= 0),
  `reason` varchar(255) DEFAULT NULL,
  `changed_by` bigint(20) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `credit_limit_history`
--



-- --------------------------------------------------------

--
-- Table structure for table `installment_plans`
--

CREATE TABLE `installment_plans` (
  `plan_id` bigint(20) NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `principal` decimal(15,0) NOT NULL CHECK (`principal` >= 0),
  `term_months` tinyint(4) NOT NULL CHECK (`term_months` in (1,3,6,9,12)),
  `monthly_rate` decimal(5,4) NOT NULL,
  `total_interest` decimal(15,0) NOT NULL CHECK (`total_interest` >= 0),
  `status` varchar(20) NOT NULL DEFAULT 'Đang trả'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `installment_plans`
--



-- --------------------------------------------------------

--
-- Table structure for table `installment_schedules`
--

CREATE TABLE `installment_schedules` (
  `schedule_id` bigint(20) NOT NULL,
  `plan_id` bigint(20) NOT NULL,
  `period_no` tinyint(4) NOT NULL,
  `due_date` date NOT NULL,
  `principal_due` decimal(15,0) NOT NULL CHECK (`principal_due` >= 0),
  `interest_due` decimal(15,0) NOT NULL CHECK (`interest_due` >= 0),
  `late_fee` decimal(15,0) NOT NULL DEFAULT 0 CHECK (`late_fee` >= 0),
  `status` varchar(20) NOT NULL DEFAULT 'Chưa đến hạn',
  `paid_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `installment_schedules`
--



-- --------------------------------------------------------

--
-- Table structure for table `kyc_profiles`
--

CREATE TABLE `kyc_profiles` (
  `kyc_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `id_number` varchar(20) NOT NULL,
  `date_of_birth` date NOT NULL,
  `address` varchar(255) NOT NULL,
  `id_image_url` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Chờ duyệt',
  `reject_reason` varchar(255) DEFAULT NULL,
  `reviewed_by` bigint(20) DEFAULT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kyc_profiles`
--



-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `type` varchar(30) NOT NULL,
  `title` varchar(150) NOT NULL,
  `content` varchar(500) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--



-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `total_amount` decimal(15,0) NOT NULL CHECK (`total_amount` >= 0),
  `payment_method` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Chờ xử lý',
  `shipping_address` varchar(255) NOT NULL,
  `shipping_phone` varchar(20) NOT NULL,
  `idempotency_key` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--



-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` bigint(20) NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL CHECK (`quantity` > 0),
  `unit_price` decimal(15,0) NOT NULL CHECK (`unit_price` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--



-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `price` decimal(15,0) NOT NULL CHECK (`price` >= 0),
  `stock` int(11) NOT NULL DEFAULT 0 CHECK (`stock` >= 0),
  `description` text DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `name`, `brand`, `price`, `stock`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'iPhone 15 128GB', 'Apple', 19800000, 25, 'Chip A16 Bionic, camera 48MP, cổng USB-C', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(2, 1, 'Samsung Galaxy S24 256GB', 'Samsung', 17490000, 30, 'Màn hình Dynamic AMOLED 6.2 inch, tích hợp Galaxy AI', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(3, 1, 'Xiaomi 14T 256GB', 'Xiaomi', 11490000, 40, 'Camera Leica, sạc nhanh 67W', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(4, 2, 'MacBook Air M2 13 inch', 'Apple', 24990000, 15, 'Chip M2, RAM 8GB, SSD 256GB, pin đến 18 giờ', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(5, 2, 'Dell Inspiron 15 3520', 'Dell', 15390000, 20, 'Core i5 thế hệ 12, RAM 16GB, SSD 512GB', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(6, 2, 'ASUS Vivobook 14 X1404', 'ASUS', 13500000, 18, 'Core i5, RAM 16GB, SSD 512GB, màn hình 14 inch', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(7, 3, 'iPad Gen 10 64GB WiFi', 'Apple', 10500000, 22, 'Màn hình Liquid Retina 10.9 inch, chip A14', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(8, 3, 'Samsung Galaxy Tab S9 FE', 'Samsung', 9990000, 12, 'Màn hình 10.9 inch, chống nước IP68, kèm bút S Pen', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(9, 4, 'Tai nghe AirPods Pro 2', 'Apple', 5490000, 49, 'Chống ồn chủ động, hộp sạc USB-C', 'ACTIVE', '2026-01-15 09:00:00', '2026-12-01 14:08:53'),
(10, 5, 'Apple Watch SE 40mm', 'Apple', 6390000, 8, 'Theo dõi sức khỏe, phát hiện té ngã', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(11, 4, 'Tai nghe JBL Tune 520BT', 'JBL', 1090000, 60, 'Bluetooth 5.3, pin 57 giờ', 'ACTIVE', '2026-01-15 09:00:00', NULL),
(12, 4, 'Chuột Logitech MX Master 3S', 'Logitech', 2190000, 35, 'Cảm biến 8000 DPI, kết nối đa thiết bị', 'ACTIVE', '2026-01-15 09:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` bigint(20) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `description`) VALUES
(1, 'Khách hàng', 'Mua hàng, dùng ví trả sau và trả góp'),
(2, 'Nhân viên bán hàng', 'Tiếp nhận và xử lý đơn hàng'),
(3, 'Nhân viên thẩm định', 'Duyệt hồ sơ ví trả sau, cấp và điều chỉnh hạn mức'),
(4, 'Quản lý', 'Quản lý sản phẩm, danh mục, tồn kho và xem báo cáo'),
(5, 'Quản trị hệ thống', 'Quản lý tài khoản và phân quyền');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `txn_id` bigint(20) NOT NULL,
  `wallet_id` bigint(20) NOT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `schedule_id` bigint(20) DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `amount` decimal(15,0) NOT NULL CHECK (`amount` >= 0),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--



-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Hoạt động',
  `failed_login_count` int(11) NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--



-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `wallet_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Chưa kích hoạt',
  `credit_limit` decimal(15,0) NOT NULL DEFAULT 0 CHECK (`credit_limit` >= 0),
  `used_amount` decimal(15,0) NOT NULL DEFAULT 0 CHECK (`used_amount` >= 0),
  `statement_day` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `wallets`
--



--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`audit_id`),
  ADD KEY `fk_audit_user` (`user_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD UNIQUE KEY `uq_cart_product` (`cart_id`,`product_id`),
  ADD KEY `fk_cart_items_product` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `credit_limit_history`
--
ALTER TABLE `credit_limit_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `fk_limit_wallet` (`wallet_id`),
  ADD KEY `fk_limit_user` (`changed_by`);

--
-- Indexes for table `installment_plans`
--
ALTER TABLE `installment_plans`
  ADD PRIMARY KEY (`plan_id`),
  ADD UNIQUE KEY `order_id` (`order_id`);

--
-- Indexes for table `installment_schedules`
--
ALTER TABLE `installment_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD UNIQUE KEY `uq_plan_period` (`plan_id`,`period_no`),
  ADD KEY `idx_schedule_due` (`due_date`,`status`);

--
-- Indexes for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  ADD PRIMARY KEY (`kyc_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `fk_kyc_reviewer` (`reviewed_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_notifications_user` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `idempotency_key` (`idempotency_key`),
  ADD KEY `fk_orders_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_products_category` (`category_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`txn_id`),
  ADD KEY `fk_txn_wallet` (`wallet_id`),
  ADD KEY `fk_txn_order` (`order_id`),
  ADD KEY `fk_txn_schedule` (`schedule_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD KEY `fk_users_role` (`role_id`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`wallet_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `audit_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `credit_limit_history`
--
ALTER TABLE `credit_limit_history`
  MODIFY `history_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `installment_plans`
--
ALTER TABLE `installment_plans`
  MODIFY `plan_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `installment_schedules`
--
ALTER TABLE `installment_schedules`
  MODIFY `schedule_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  MODIFY `kyc_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `txn_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `wallet_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk_carts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `fk_cart_items_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cart_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `credit_limit_history`
--
ALTER TABLE `credit_limit_history`
  ADD CONSTRAINT `fk_limit_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_limit_wallet` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`wallet_id`);

--
-- Constraints for table `installment_plans`
--
ALTER TABLE `installment_plans`
  ADD CONSTRAINT `fk_plans_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `installment_schedules`
--
ALTER TABLE `installment_schedules`
  ADD CONSTRAINT `fk_schedules_plan` FOREIGN KEY (`plan_id`) REFERENCES `installment_plans` (`plan_id`) ON DELETE CASCADE;

--
-- Constraints for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  ADD CONSTRAINT `fk_kyc_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_kyc_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_txn_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `fk_txn_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `installment_schedules` (`schedule_id`),
  ADD CONSTRAINT `fk_txn_wallet` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`wallet_id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);

--
-- Constraints for table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `fk_wallets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
