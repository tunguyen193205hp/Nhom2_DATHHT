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

INSERT INTO `audit_logs` (`audit_id`, `user_id`, `action`, `entity_type`, `entity_id`, `detail`, `ip_address`, `created_at`) VALUES
(1, 7, 'Duyệt hồ sơ ví', 'wallets', 1, 'Hạn mức ban đầu 5.000.000', '192.168.1.20', '2026-05-20 10:00:00'),
(2, 7, 'Điều chỉnh hạn mức', 'wallets', 1, '5.000.000 -> 20.000.000', '192.168.1.20', '2026-06-05 14:30:00'),
(3, 7, 'Điều chỉnh hạn mức', 'wallets', 3, '5.000.000 -> 20.000.000', '192.168.1.20', '2026-09-05 09:45:00'),
(4, 9, 'Khóa tài khoản', 'users', 10, 'Nghi ngờ truy cập bất thường', '192.168.1.5', '2026-11-15 09:00:00'),
(5, 7, 'Từ chối hồ sơ ví', 'wallets', 5, 'Ảnh giấy tờ bị mờ, không đọc được số giấy tờ', '192.168.1.20', '2026-11-22 09:15:00'),
(6, 9, 'Gán vai trò', 'users', 7, 'Gán vai trò Nhân viên thẩm định', '192.168.1.5', '2026-01-10 08:06:00');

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

INSERT INTO `carts` (`cart_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-05-10 08:05:00', NULL),
(2, 2, '2026-09-10 09:35:00', NULL),
(3, 3, '2026-08-20 10:20:00', NULL),
(4, 4, '2026-11-20 14:05:00', NULL),
(5, 5, '2026-11-15 16:45:00', NULL);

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

INSERT INTO `cart_items` (`cart_item_id`, `cart_id`, `product_id`, `quantity`) VALUES
(1, 1, 4, 1),
(2, 1, 9, 2),
(3, 2, 3, 1),
(4, 3, 1, 1),
(5, 4, 5, 1),
(6, 5, 7, 1);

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

INSERT INTO `credit_limit_history` (`history_id`, `wallet_id`, `old_limit`, `new_limit`, `reason`, `changed_by`, `created_at`) VALUES
(1, 1, 0, 5000000, 'Cấp hạn mức ban đầu sau khi duyệt hồ sơ', 7, '2026-05-20 10:00:00'),
(2, 1, 5000000, 20000000, 'Nâng hạn mức theo đề nghị của khách hàng', 7, '2026-06-05 14:30:00'),
(3, 3, 0, 5000000, 'Cấp hạn mức ban đầu sau khi duyệt hồ sơ', 7, '2026-08-30 14:00:00'),
(4, 3, 5000000, 20000000, 'Nâng hạn mức theo đề nghị của khách hàng', 7, '2026-09-05 09:45:00'),
(5, 2, 0, 5000000, 'Cấp hạn mức ban đầu sau khi duyệt hồ sơ', 7, '2026-09-20 09:30:00'),
(6, 2, 5000000, 10000000, 'Nâng hạn mức do thanh toán đúng hạn', 7, '2026-10-05 11:00:00');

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

INSERT INTO `installment_plans` (`plan_id`, `order_id`, `principal`, `term_months`, `monthly_rate`, `total_interest`, `status`) VALUES
(1, 1, 5490000, 3, 0.0150, 247050, 'Đã tất toán'),
(2, 2, 13500000, 3, 0.0150, 607500, 'Đang trả'),
(3, 3, 17490000, 6, 0.0150, 1574100, 'Đang trả'),
(4, 4, 9990000, 3, 0.0150, 449550, 'Đã hủy'),
(5, 5, 6390000, 6, 0.0150, 575100, 'Đang trả'),
(6, 9, 5490000, 3, 0.0000, 0, 'Đã tất toán');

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

INSERT INTO `installment_schedules` (`schedule_id`, `plan_id`, `period_no`, `due_date`, `principal_due`, `interest_due`, `late_fee`, `status`, `paid_at`) VALUES
(1, 1, 1, '2026-07-10', 1830000, 82350, 0, 'Đã trả', '2026-07-09 09:00:00'),
(2, 1, 2, '2026-08-10', 1830000, 82350, 0, 'Đã trả', '2026-08-09 09:00:00'),
(3, 1, 3, '2026-09-10', 1830000, 82350, 0, 'Đã trả', '2026-09-09 09:00:00'),
(4, 2, 1, '2026-10-10', 4500000, 202500, 0, 'Đã trả', '2026-10-09 10:00:00'),
(5, 2, 2, '2026-11-10', 4500000, 202500, 141075, 'Quá hạn', NULL),
(6, 2, 3, '2026-12-10', 4500000, 202500, 0, 'Chưa đến hạn', NULL),
(7, 3, 1, '2026-10-12', 2915000, 262350, 0, 'Đã trả', '2026-10-11 10:00:00'),
(8, 3, 2, '2026-11-12', 2915000, 262350, 0, 'Đã trả', '2026-11-11 10:00:00'),
(9, 3, 3, '2026-12-12', 2915000, 262350, 0, 'Chưa đến hạn', NULL),
(10, 3, 4, '2027-01-12', 2915000, 262350, 0, 'Chưa đến hạn', NULL),
(11, 3, 5, '2027-02-12', 2915000, 262350, 0, 'Chưa đến hạn', NULL),
(12, 3, 6, '2027-03-12', 2915000, 262350, 0, 'Chưa đến hạn', NULL),
(13, 5, 1, '2026-11-12', 1065000, 95850, 0, 'Đã trả', '2026-11-11 09:00:00'),
(14, 5, 2, '2026-12-12', 1065000, 95850, 0, 'Chưa đến hạn', NULL),
(15, 5, 3, '2027-01-12', 1065000, 95850, 0, 'Chưa đến hạn', NULL),
(16, 5, 4, '2027-02-12', 1065000, 95850, 0, 'Chưa đến hạn', NULL),
(17, 5, 5, '2027-03-12', 1065000, 95850, 0, 'Chưa đến hạn', NULL),
(18, 5, 6, '2027-04-12', 1065000, 95850, 0, 'Chưa đến hạn', NULL),
(19, 6, 1, '2027-01-01', 1830000, 0, 0, 'Đã trả', '2026-12-01 14:08:55'),
(20, 6, 2, '2027-02-01', 1830000, 0, 0, 'Đã trả', '2026-12-01 14:08:57'),
(21, 6, 3, '2027-03-01', 1830000, 0, 0, 'Đã trả', '2026-12-01 14:08:57');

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

INSERT INTO `kyc_profiles` (`kyc_id`, `user_id`, `id_number`, `date_of_birth`, `address`, `id_image_url`, `status`, `reject_reason`, `reviewed_by`, `submitted_at`, `reviewed_at`) VALUES
(1, 1, '031200000001', '1995-03-12', '12 Lạch Tray, Ngô Quyền, Hải Phòng', '/uploads/kyc/u1.jpg', 'Đã duyệt', NULL, 7, '2026-05-18 09:00:00', '2026-05-20 10:00:00'),
(2, 2, '031200000002', '1998-07-25', '45 Trần Phú, Ba Đình, Hà Nội', '/uploads/kyc/u2.jpg', 'Đã duyệt', NULL, 7, '2026-09-18 15:20:00', '2026-09-20 09:30:00'),
(3, 3, '031200000003', '1992-11-02', '8 Nguyễn Văn Linh, Hải Châu, Đà Nẵng', '/uploads/kyc/u3.jpg', 'Đã duyệt', NULL, 7, '2026-08-28 11:10:00', '2026-08-30 14:00:00'),
(4, 4, '031200000004', '2000-01-30', '27 Lê Lợi, Quận 1, TP. Hồ Chí Minh', '/uploads/kyc/u4.jpg', 'Chờ duyệt', NULL, NULL, '2026-11-26 10:05:00', NULL),
(5, 5, '031200000005', '1999-09-09', '5 Hùng Vương, Ninh Kiều, Cần Thơ', '/uploads/kyc/u5.jpg', 'Bị từ chối', 'Ảnh giấy tờ bị mờ, không đọc được số giấy tờ', 7, '2026-11-20 17:30:00', '2026-11-22 09:15:00');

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

INSERT INTO `notifications` (`notification_id`, `user_id`, `type`, `title`, `content`, `is_read`, `created_at`) VALUES
(1, 1, 'Duyệt hồ sơ', 'Ví trả sau đã được kích hoạt', 'Hồ sơ của bạn đã được duyệt. Hạn mức ban đầu: 5.000.000 ₫.', 1, '2026-05-20 10:01:00'),
(2, 2, 'Duyệt hồ sơ', 'Hạn mức ví trả sau được nâng', 'Hạn mức ví trả sau của bạn đã được nâng lên 10.000.000 ₫.', 1, '2026-10-05 11:01:00'),
(3, 3, 'Nhắc hạn', 'Kỳ 2 đơn #2 sắp đến hạn', 'Kỳ 2 của đơn #2 đến hạn ngày 10/11/2026, số tiền 4.702.500 ₫.', 1, '2026-11-07 08:00:00'),
(4, 3, 'Quá hạn', 'Kỳ 2 đơn #2 đã quá hạn', 'Kỳ 2 của đơn #2 đã quá hạn. Phí trễ hạn 141.075 ₫ được cộng vào khoản phải trả.', 0, '2026-11-11 00:10:00'),
(5, 5, 'Từ chối hồ sơ', 'Hồ sơ ví trả sau bị từ chối', 'Lý do: ảnh giấy tờ bị mờ, không đọc được số giấy tờ. Bạn có thể gửi lại hồ sơ.', 0, '2026-11-22 09:16:00'),
(6, 4, 'Đơn hàng', 'Đơn #7 đã được tiếp nhận', 'Đơn hàng #7 của bạn đang chờ xử lý.', 0, '2026-11-25 08:41:00');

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

INSERT INTO `orders` (`order_id`, `user_id`, `total_amount`, `payment_method`, `status`, `shipping_address`, `shipping_phone`, `idempotency_key`, `created_at`) VALUES
(1, 1, 5490000, 'Trả góp', 'Đã giao', '12 Lạch Tray, Ngô Quyền, Hải Phòng', '0901000001', 'ord-20260610-0001', '2026-06-10 09:30:00'),
(2, 3, 13500000, 'Trả góp', 'Đã giao', '8 Nguyễn Văn Linh, Hải Châu, Đà Nẵng', '0901000003', 'ord-20260910-0002', '2026-09-10 14:20:00'),
(3, 1, 17490000, 'Trả góp', 'Đã giao', '12 Lạch Tray, Ngô Quyền, Hải Phòng', '0901000001', 'ord-20260912-0003', '2026-09-12 10:15:00'),
(4, 3, 9990000, 'Trả góp', 'Đã hủy', '8 Nguyễn Văn Linh, Hải Châu, Đà Nẵng', '0901000003', 'ord-20261010-0004', '2026-10-10 16:45:00'),
(5, 2, 6390000, 'Trả góp', 'Đã giao', '45 Trần Phú, Ba Đình, Hà Nội', '0901000002', 'ord-20261012-0005', '2026-10-12 11:05:00'),
(6, 2, 3280000, 'Ví trả sau', 'Đang giao', '45 Trần Phú, Ba Đình, Hà Nội', '0901000002', 'ord-20261118-0006', '2026-11-18 20:10:00'),
(7, 4, 11490000, 'Thường', 'Chờ xử lý', '27 Lê Lợi, Quận 1, TP. Hồ Chí Minh', '0901000004', 'ord-20261125-0007', '2026-11-25 08:40:00'),
(8, 5, 10500000, 'Thường', 'Đang chuẩn bị', '5 Hùng Vương, Ninh Kiều, Cần Thơ', '0901000005', 'ord-20261127-0008', '2026-11-27 19:55:00'),
(9, 11, 5490000, 'Trả góp', 'Chờ xử lý', '12 an dương', '0435456978', '015e2a82-3c08-4279-999b-a59c637cd3ce', '2026-12-01 14:08:53');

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

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1, 9, 1, 5490000),
(2, 2, 6, 1, 13500000),
(3, 3, 2, 1, 17490000),
(4, 4, 8, 1, 9990000),
(5, 5, 10, 1, 6390000),
(6, 6, 11, 1, 1090000),
(7, 6, 12, 1, 2190000),
(8, 7, 3, 1, 11490000),
(9, 8, 7, 1, 10500000),
(10, 9, 9, 1, 5490000);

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

INSERT INTO `transactions` (`txn_id`, `wallet_id`, `order_id`, `schedule_id`, `type`, `amount`, `created_at`) VALUES
(1, 1, 1, NULL, 'Chi tiêu', 5490000, '2026-06-10 09:30:05'),
(2, 1, NULL, 1, 'Thanh toán', 1912350, '2026-07-09 09:00:00'),
(3, 1, NULL, 2, 'Thanh toán', 1912350, '2026-08-09 09:00:00'),
(4, 1, NULL, 3, 'Thanh toán', 1912350, '2026-09-09 09:00:00'),
(5, 3, 2, NULL, 'Chi tiêu', 13500000, '2026-09-10 14:20:05'),
(6, 1, 3, NULL, 'Chi tiêu', 17490000, '2026-09-12 10:15:05'),
(7, 3, NULL, 4, 'Thanh toán', 4702500, '2026-10-09 10:00:00'),
(8, 1, NULL, 7, 'Thanh toán', 3177350, '2026-10-11 10:00:00'),
(9, 3, 4, NULL, 'Chi tiêu', 9990000, '2026-10-10 16:45:05'),
(10, 3, 4, NULL, 'Hoàn hạn mức', 9990000, '2026-10-11 09:00:00'),
(11, 2, 5, NULL, 'Chi tiêu', 6390000, '2026-10-12 11:05:05'),
(12, 2, NULL, 13, 'Thanh toán', 1160850, '2026-11-11 09:00:00'),
(13, 1, NULL, 8, 'Thanh toán', 3177350, '2026-11-11 10:00:00'),
(14, 3, NULL, 5, 'Phí trễ hạn', 141075, '2026-11-11 00:05:00'),
(15, 2, 6, NULL, 'Chi tiêu', 3280000, '2026-11-18 20:10:05'),
(16, 2, NULL, NULL, 'Thanh toán', 1000000, '2026-11-28 10:00:00'),
(17, 6, 9, NULL, 'Chi tiêu', 5490000, '2026-12-01 14:08:53'),
(18, 6, NULL, 19, 'Thanh toán', 1830000, '2026-12-01 14:08:55'),
(19, 6, NULL, 20, 'Thanh toán', 1830000, '2026-12-01 14:08:57'),
(20, 6, NULL, 21, 'Thanh toán', 1830000, '2026-12-01 14:08:57');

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

INSERT INTO `users` (`user_id`, `role_id`, `email`, `phone`, `password_hash`, `full_name`, `status`, `failed_login_count`, `locked_until`, `created_at`) VALUES
(1, 1, 'an.nguyen@gmail.com', '0901000001', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Nguyễn Văn An', 'Hoạt động', 0, NULL, '2026-05-10 08:00:00'),
(2, 1, 'binh.tran@gmail.com', '0901000002', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Trần Thị Bình', 'Hoạt động', 0, NULL, '2026-09-10 09:30:00'),
(3, 1, 'cuong.le@gmail.com', '0901000003', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Lê Hoàng Cường', 'Hoạt động', 0, NULL, '2026-08-20 10:15:00'),
(4, 1, 'dung.pham@gmail.com', '0901000004', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Phạm Thu Dung', 'Hoạt động', 0, NULL, '2026-11-20 14:00:00'),
(5, 1, 'em.hoang@gmail.com', '0901000005', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Hoàng Minh Em', 'Hoạt động', 2, NULL, '2026-11-15 16:40:00'),
(6, 2, 'banhang@docongnghe.vn', '0902000001', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Vũ Quang Bán', 'Hoạt động', 0, NULL, '2026-01-10 08:00:00'),
(7, 3, 'thamdinh@docongnghe.vn', '0902000002', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Đặng Thị Thẩm', 'Hoạt động', 0, NULL, '2026-01-10 08:05:00'),
(8, 4, 'quanly@docongnghe.vn', '0902000003', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Bùi Văn Quản', 'Hoạt động', 0, NULL, '2026-01-10 08:10:00'),
(9, 5, 'admin@docongnghe.vn', '0902000004', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Ngô Văn Trị', 'Hoạt động', 0, NULL, '2026-01-10 08:15:00'),
(10, 1, 'khoa.ly@gmail.com', '0901000010', '$2b$12$wUvyVrpkSVYI.gGo4BTlwu79xuJC33pyI3TbEcKf/gjM5HCMv0sJu', 'Lý Văn Khóa', 'Bị khóa', 0, NULL, '2026-10-01 11:00:00'),
(11, 1, 'an@gmail.com', '0911111111', '$2b$10$s0MTR4d7f5ubsIqUlDgV8OYxc4Up.Q2TStu0sVs9kWuUk9KGqW5sG', 'Nguyễn An', 'Hoạt động', 0, NULL, '2026-12-01 10:25:36');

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
) ;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`wallet_id`, `user_id`, `status`, `credit_limit`, `used_amount`, `statement_day`) VALUES
(1, 1, 'Hoạt động', 20000000, 11660000, 5),
(2, 2, 'Hoạt động', 10000000, 7605000, 10),
(3, 3, 'Hoạt động', 20000000, 9000000, 25),
(4, 4, 'Chờ duyệt', 0, 0, 25),
(5, 5, 'Bị từ chối', 0, 0, 25),
(6, 11, 'Hoạt động', 10000000, 0, 25);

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
  MODIFY `audit_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `credit_limit_history`
--
ALTER TABLE `credit_limit_history`
  MODIFY `history_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `installment_plans`
--
ALTER TABLE `installment_plans`
  MODIFY `plan_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `installment_schedules`
--
ALTER TABLE `installment_schedules`
  MODIFY `schedule_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  MODIFY `kyc_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `txn_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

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
