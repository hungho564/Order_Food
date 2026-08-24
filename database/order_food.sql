-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th8 24, 2026 lúc 12:22 PM
-- Phiên bản máy phục vụ: 10.4.27-MariaDB
-- Phiên bản PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `order_food`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`, `parent_id`) VALUES
(1, 'Món chính', NULL),
(2, 'Đồ ăn vặt', NULL),
(3, 'Đồ uống', NULL),
(4, 'Món tráng miệng', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `image`, `category_id`, `quantity`, `created`) VALUES
(1, 'Phở Bò Tái', 'Phở bò truyền thống', '85000.00', 'pho-bo-tai.png', 1, 100, '2025-11-28 11:25:10'),
(2, 'Cơm Gà Xối Mỡ', 'Cơm gà Hải Nam', '80000.00', 'com-ga-xoi-mo.png', 1, 100, '2025-11-28 11:25:10'),
(3, 'Bún Chả Hà Nội', 'Bún chả Hà Nội', '65000.00', 'bun-cha-ha-noi.png', 1, 100, '2025-11-28 11:25:10'),
(4, 'Bún Bò Huế', 'Bún bò Huế cay', '55000.00', 'bun-bo-hue.png', 1, 100, '2025-11-28 11:25:10'),
(5, 'Cơm Tấm Sườn Bì Chả', 'Cơm tấm sườn bì chả', '55000.00', 'com-tam-suon-bi-cha.png', 1, 100, '2025-11-28 11:25:10'),
(6, 'Mì Quảng Gà', 'Mì Quảng gà', '45000.00', 'my-quang-ga.png', 1, 100, '2025-11-28 11:25:10'),
(7, 'Bánh Mì Thịt Nướng', 'Bánh mì thịt nướng', '40000.00', 'banh-mi-thit-nuong.png', 2, 100, '2025-11-28 11:25:10'),
(8, 'Bánh Tráng Trộn', 'Bánh tráng trộn', '20000.00', 'banh-trang-tron.png', 2, 100, '2025-11-28 11:25:10'),
(9, 'Xoài Lắc', 'Xoài lắc', '25000.00', 'xoai-lac.png', 2, 100, '2025-11-28 11:25:10'),
(10, 'Khoai Lang Kén', 'Khoai lang kén', '25000.00', 'khoai-lang-ken.png', 2, 100, '2025-11-28 11:25:10'),
(11, 'Mít Sấy', 'Mít sấy', '30000.00', 'mit-say.png', 2, 100, '2025-11-28 11:25:10'),
(12, 'Bánh Tráng Nướng', 'Bánh tráng nướng', '15000.00', 'banh-trang-nuong.png', 2, 100, '2025-11-28 11:25:10'),
(13, 'Cà Phê Sữa Đá', 'Cà phê sữa đá', '20000.00', 'ca-phe-sua-da.png', 3, 100, '2025-11-28 11:25:10'),
(14, 'Trà Đào Cam Sả', 'Trà đào cam sả', '30000.00', 'tra-dao-cam-sa.png', 3, 100, '2025-11-28 11:25:10'),
(15, 'Nước Mía', 'Nước mía nguyên chất', '15000.00', 'nuoc-mia.png', 3, 100, '2025-11-28 11:25:10'),
(16, 'Soda Chanh Muối', 'Soda chanh muối', '25000.00', 'soda-chanh-muoi.png', 3, 100, '2025-11-28 11:25:10'),
(17, 'Trà Tắc Xí Muội', 'Trà tắc xí muội', '20000.00', 'tra-tac-xi-muoi.png', 3, 100, '2025-11-28 11:25:10'),
(18, 'Cà Phê Đen', 'Cà phê đen rang xay', '20000.00', 'ca-phe-den.png', 3, 100, '2025-11-28 11:25:10'),
(19, 'Chè Ba Màu', 'Chè ba màu', '25000.00', 'che-ba-mau.png', 4, 100, '2025-11-28 11:25:10'),
(20, 'Kem Dừa', 'Kem dừa non', '25000.00', 'kem-dua.png', 4, 100, '2025-11-28 11:25:10'),
(21, 'Bánh Flan', 'Bánh flan caramel', '15000.00', 'flan.png', 4, 100, '2025-11-28 11:25:10'),
(22, 'Sinh Tố Dâu', 'Sinh tố dâu', '30000.00', 'sinh-to-dau.png', 4, 100, '2025-11-28 11:25:10'),
(23, 'Sương Sáo', 'Sương sáo', '20000.00', 'suong-sao.png', 4, 100, '2025-11-28 11:25:10'),
(24, 'Yaourt Nhà Làm', 'Yaourt chua nhẹ', '12000.00', 'yaourt.png', 4, 100, '2025-11-28 11:25:10'),
(26, 'Cháo bò', 'Cháo bò là món ăn thơm ngon, bổ dưỡng với thịt bò mềm, gia vị đậm đà, dễ ăn và thích hợp cho bữa sáng.', '55000.00', 'chao-bo.png', 1, 1, '2025-12-10 23:08:15'),
(44, 'Mỳ cay', '12344', '12345.00', 'my-cay.png', 1, 101, '2025-12-12 20:17:05'),
(48, 'Gà rán', 'gà rán', '40000.00', '', 1, 1, '2025-12-12 22:33:03');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` tinyint(4) DEFAULT 1,
  `created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `address`, `phone`, `role`, `created`) VALUES
(1, 'Admin User', 'hung@gmail.com', '202cb962ac59075b964b07152d234b70', NULL, NULL, 1, '2025-11-28 11:25:10'),
(4, 'Trần Gia Long', 'longgia@gmail.com', '202cb962ac59075b964b07152d234b70', '5/19 phạm ngũ lão', '0903333333', 0, '2025-12-08 10:26:16'),
(5, 'văn toàn', 'toan@gmail.com', '202cb962ac59075b964b07152d234b70', '1/290 Lý thường kiệt', '0903381111', 0, '2025-12-09 16:44:45'),
(6, 'Hoàng', 'hoangnguyen@gmail.com', '202cb962ac59075b964b07152d234b70', '2/90 Phạm Ngũ Lão', '1234567890', 0, '2025-12-12 11:03:20'),
(8, 'Trọng Nghĩa', 'trongnghia@gmail.com', '202cb962ac59075b964b07152d234b70', '123 nguyễn trãi', '0099887766', 0, '2025-12-12 14:26:00'),
(9, 'aaaa', 'aaa@gmail.com', '202cb962ac59075b964b07152d234b70', '334r4231', '1111122233', 0, '2025-12-12 15:22:14'),
(10, 'bbbb', 'bbb@gmail.com', '202cb962ac59075b964b07152d234b70', '334r4231', '1234123412', 0, '2025-12-12 19:11:40'),
(11, 'thanh loan', 'thanhloan@gmail.com', '202cb962ac59075b964b07152d234b70', '334r4', '0987651231', 0, '2025-12-12 20:01:32');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
