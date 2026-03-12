-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 03, 2024 at 08:18 AM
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
-- Database: `shop_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `pid`, `name`, `price`, `quantity`, `image`) VALUES
(162, 22, 23, 'V Shape Ring', 65789, 1, 'g_r-8.png'),
(163, 22, 6, 'Dome Gold Ring', 81224, 1, 'gs-r-6.png');

-- --------------------------------------------------------

--
-- Table structure for table `diamond`
--

CREATE TABLE `diamond` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diamond`
--

INSERT INTO `diamond` (`id`, `name`, `details`, `price`, `image`) VALUES
(2, 'Pink Diamond Ring', 'lerom lerom', 150000.00, 'd_r-2.png'),
(4, 'Soft Flower Ring ', 'lorem lorem', 74056.00, 'd_r-3.png'),
(5, 'Big Diamond Ring', 'lorem lorem', 83242.00, 'd_r-1.png'),
(6, 'WhiteDiamond Ring', 'lorem lorem', 63954.00, 'd_r-4.png'),
(7, 'Radiant Diamond Breslet', 'lorem lorem', 55041.00, 'd_b-5.png'),
(8, 'Celestial Diamond Breslet', 'lorem lorem', 149637.00, 'd_b-2.png'),
(9, 'Starlit Sonata Diamond Breslet', 'lorem lorem', 138309.00, 'd_b-3.png'),
(10, ' Evil Eye Diamond Breslet', 'lorem lorem', 43968.00, 'd_b-7.png'),
(11, 'Hart Shape Diamond Earring', 'lorem lorem', 28277.00, 'd_e-1.png'),
(12, 'Circular Shape Earring', 'lorem lorem', 93855.00, 'd_e-2.png'),
(13, 'Stylish Stud Diamond Earring', 'lorem lorem', 46676.00, 'd_e-3.png'),
(14, 'Charming Earring', 'lorem lorem', 118101.00, 'd_e-4.png'),
(15, 'Verdant Radiance Diamond Nackless', 'lorem lorem', 702679.00, 'd_n-1.png'),
(16, 'Dreamcatcher\'s White Diamond', 'lorem lorem', 458134.00, 'd_n-3.png'),
(17, 'Visionary Diva Diamond Nackless', 'lorem lorem', 750384.00, 'd_n-7.png'),
(18, 'Curls of Brilliance Diamond Nackless', 'lorem lorem', 319702.00, 'd_n-5.png'),
(19, 'Drop Nosepin', 'lorem lorem', 10234.00, 'd_nr-1.png'),
(20, 'Three Diamond Nosepin', 'lorem lorem', 23147.00, 'd_nr-2.png'),
(21, 'Style Diamond Nosepin', 'lorem lorem', 15345.00, 'd_nr-5.png'),
(22, 'Single Diamond', 'lorem lorem', 11632.00, 'd_nr-3.png'),
(23, 'Green Diamond Pendant', 'lorem lorem', 120975.00, 'd_p-1.png'),
(24, 'Floral Diamond Pendant', 'lorem lorem', 138732.00, 'd_p-2.png'),
(25, 'Rose Shape Diamond Pendent', 'lorem lorem', 120731.00, 'd_p-3.png'),
(26, 'Regal Floral Diamond Pendant', 'lorem lorem', 173662.00, 'd_p-4.png');

-- --------------------------------------------------------

--
-- Table structure for table `gemston`
--

CREATE TABLE `gemston` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gemston`
--

INSERT INTO `gemston` (`id`, `name`, `details`, `price`, `image`) VALUES
(2, 'Enchanting Geometric Ring', 'lerom lerom', 46101.00, 'gs_r-5.png'),
(4, 'Fancy Ring', 'lorem lorem', 32238.00, 'gs_r-4.png'),
(5, 'Blooming Enamel Ring', 'lorem lorem', 25058.00, 'gs_r-7.png'),
(6, 'Dome Gold Ring', 'lorem lorem', 81224.00, 'gs-r-6.png'),
(7, 'Long Earrings', 'lorem lorem', 54322.00, 'gs_b-4.png'),
(8, 'Small Earrings', 'lorem lorem', 27207.00, 'gs-e-2.png'),
(9, 'Earring', 'lorem lorem', 83451.00, 'gs_e-9.png'),
(10, 'Leaf Earring', 'lorem lorem', 32651.00, 'gs_e-6.png'),
(11, 'Celestial Gold Pendant', 'lorem lorem', 75554.00, 'g_p-7.png'),
(12, 'Diamond Pendant', 'lorem lorem', 142267.00, 'g_p-2.png'),
(13, 'Simple Chain', 'lorem lorem', 70323.00, 'gs_c-4.png'),
(14, 'Dazzing Pendant', 'lorem lorem', 75432.00, 'gs_c-3.png');

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `user_id`, `name`, `email`, `number`, `message`) VALUES
(14, 17, 'vidhi', 'v@gmail.com', '37662882', 'I want too by some blue rose can you send me some pictures...  Please..!!'),
(15, 22, 'Nita', 'n@gmail.com', '99202323', 'I purchase your product with this please make sure deliver fast....!');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` varchar(50) NOT NULL,
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `number`, `email`, `method`, `address`, `total_products`, `total_price`, `placed_on`, `payment_status`) VALUES
(26, 22, 'Nita B', '9327452222', 'n@gmail.com', 'credit card', 'flat no. 08, 1, Gondal, india - 360330', ', Diamond Pendant (1) ', 142267, '18-Aug-2024', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `details` varchar(500) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `details`, `price`, `image`) VALUES
(23, 'V Shape Ring', 'lorem lorem', 65789, 'g_r-8.png'),
(25, 'Pink & White Diamond Ring', 'lorem lorem', 83163, 'g_r-3.png'),
(26, 'Devi Ring', 'lorem lorem', 95803, 'ds_b-3.png'),
(27, 'Daily Ware Ring', 'lorem lorem', 32317, 'g_r-1.jpg'),
(28, 'Butterfly Bracelet', 'lorem lorem', 23087, 'g_b-8.png'),
(29, 'Black Moti Bracelet', 'lorem lroem', 47582, 'g_b-7.png'),
(30, 'Trendy Bracelet', 'lorem', 29546, 'g_b-6.png'),
(31, 'Stunning Intricate Bracelet', 'lorem lorem', 87445, 'g_b-1.png'),
(32, 'Bangle', 'lorem', 14267, 'g_b2-.png'),
(33, 'Long Eyarring', 'lorem lorem', 75604, 'g_e-2.png'),
(34, 'Charring Earring', 'lorem lorem', 41857, 'g_e-4.png'),
(35, 'Traditional Earring', 'lorem lorem', 86208, 'gs_b-5.png'),
(36, 'Whimsical Moments Necklace', 'lorem lorem', 220040, 'g_n-2.png'),
(37, 'Exquisite Gold Necklace', 'lorem', 182095, 'g_n-1.png'),
(38, 'Touch Of Heritage Necklace ', 'lorem', 315557, 'g_n-5.png'),
(39, 'Captivating Swirls Necklace', 'lorem loerm', 161671, 'g_n-3.png'),
(40, 'Diamond Pendant ', 'lorem lroem', 14937, 'g_p-2.png'),
(41, 'Stare Gold Pendant', 'lorme lorem', 83084, 'g_p-6.png'),
(42, 'Hanumanji Pendant', 'lorem loem', 29915, 'g_p-8.png'),
(43, 'Ganeshji Pendant', 'lorme lorem', 11095, 'g_p-5.png'),
(44, 'Celestial Gold Pendant', 'lorem lorem', 37551, 'g_p-7.png'),
(45, 'Marriage Gift Pendant', 'lorem loem', 7452, 'g_p-3.png'),
(46, 'V Shape Pendant', 'lorem lorem', 19016, 'g_p-1.jpg'),
(47, 'Duck Pendant', 'lorem loem', 8350, 'g_p-4.png'),
(48, 'Sunshine Earring', 'lorem lorem', 11935, 'gs_e-3.png'),
(49, 'Half circle Earring', 'lorem lorem', 8334, 'gs_e-4.png'),
(50, 'Pearl Earring', 'lorem lorem', 15034, 'gs_e-5.png'),
(51, 'Bracelet', 'lorem lorem', 21946, 'gs_e-7.png');

-- --------------------------------------------------------

--
-- Table structure for table `silver`
--

CREATE TABLE `silver` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `silver`
--

INSERT INTO `silver` (`id`, `name`, `details`, `price`, `image`) VALUES
(3, 'Simple Chain', 'lorem lorem', 9876.00, 's_c-1.png'),
(5, 'Silver Dragon Pendant', 'lorem lorem', 3999.00, 's_c-6.png'),
(6, 'Pearl Chain', 'lorem lorem', 16873.00, 's_c-5.png'),
(7, 'Circle Chain', 'lorem lorem', 2699.00, 's_c-2.png'),
(8, 'Simple Ring', 'lorem lorem', 1233.00, 's_r-4.png'),
(9, 'Leaf Shape Ring', 'lorem lorem', 1999.00, 's_r-6.png'),
(10, 'Infinity Ring', 'lorem lorem', 1352.00, 's_r-5.png'),
(11, 'Style Ring', 'lorem lorem', 1599.00, 's_r-1.png'),
(12, 'Circle Earring', 'lorem lorem', 15423.00, 's_e-2.png'),
(13, 'Sky Diamond Earring ', 'lorem lorem', 23045.00, 's_e-8.png'),
(14, 'Butterfly Style Earring', 'lorem', 32422.00, 's_e-6.png'),
(15, 'Trendy Earring', 'loem lorem', 2643.00, 's_e-7.png'),
(16, 'Simple Bangle', 'lorem lorem', 1509.00, 's_b-1.png'),
(17, 'Daily Ware Bangle', 'lorem lorem', 1209.00, 's_b-2.png'),
(18, 'Blue Bracelet', 'lorem lorem', 8899.00, 's_b-4.png'),
(19, 'Simple Lock Bracelet', 'lorem lorem', 4023.00, 's_b-3.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `user_type` varchar(20) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `user_type`) VALUES
(10, 'admin A', 'admin01@gmail.com', '698d51a19d8a121ce581499d7b701668', 'admin'),
(14, 'user A', 'user01@gmail.com', '698d51a19d8a121ce581499d7b701668', 'user'),
(20, 'VidhiC', 'vidhic@gmial.com', '3e172a6d2c2f35aa0411ba63a99d1e2b', 'admin'),
(21, 'vidhiuser', 'vidhiuser@yahoo.com', '3e172a6d2c2f35aa0411ba63a99d1e2b', 'user'),
(22, 'nita', 'n@gmail.com', 'a269c1c6264967081768471e8ee3a2b0', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `user_id`, `pid`, `name`, `price`, `image`) VALUES
(76, 22, 2, 'Enchanting Geometric Ring', 46101, 'gs_r-5.png'),
(77, 22, 13, 'Simple Chain', 70323, 'gs_c-4.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `diamond`
--
ALTER TABLE `diamond`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gemston`
--
ALTER TABLE `gemston`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `silver`
--
ALTER TABLE `silver`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `diamond`
--
ALTER TABLE `diamond`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `gemston`
--
ALTER TABLE `gemston`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `silver`
--
ALTER TABLE `silver`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
