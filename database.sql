-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 22, 2025 at 07:11 PM
-- Server version: 8.0.43-cll-lve
-- PHP Version: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tridisos_gameshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `agent`
--

CREATE TABLE `agent` (
  `id` int NOT NULL,
  `device` text NOT NULL,
  `browser` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `agent`
--

INSERT INTO `agent` (`id`, `device`, `browser`) VALUES
(1, 'Mobile', 'Chrome'),
(2, 'Mobile', 'Chrome'),
(3, 'Mobile', 'Chrome'),
(4, 'Mobile', 'Chrome'),
(5, 'Mobile', 'Chrome'),
(6, 'Mobile', 'Chrome'),
(7, 'Mobile', 'Chrome'),
(8, 'Desktop', 'Chrome'),
(9, 'Desktop', 'Chrome'),
(10, 'Desktop', 'Chrome'),
(11, 'Mobile', 'Chrome'),
(12, 'Mobile', 'Chrome'),
(13, 'Mobile', 'Chrome'),
(14, 'Mobile', 'Chrome'),
(15, 'Mobile', 'Chrome'),
(16, 'Mobile', 'Chrome'),
(17, 'Mobile', 'Chrome'),
(18, 'Desktop', 'Chrome'),
(19, 'Mobile', 'Chrome'),
(20, 'Mobile', 'Chrome'),
(21, 'Mobile', 'Chrome'),
(22, 'Desktop', 'Chrome'),
(23, 'Mobile', 'Chrome'),
(24, 'Mobile', 'Chrome'),
(25, 'Mobile', 'Chrome'),
(26, 'Desktop', 'Chrome'),
(27, 'Mobile', 'Chrome'),
(28, 'Mobile', 'Chrome'),
(29, 'Mobile', 'Chrome'),
(30, 'Mobile', 'Chrome'),
(31, 'Mobile', 'Chrome'),
(32, 'Desktop', 'Chrome'),
(33, 'Desktop', 'Chrome'),
(34, 'Desktop', 'Chrome'),
(35, 'Mobile', 'Chrome'),
(36, 'Mobile', 'Chrome'),
(37, 'Mobile', 'Chrome'),
(38, 'Mobile', 'Chrome'),
(39, 'Mobile', 'Chrome'),
(40, 'Mobile', 'Chrome'),
(41, 'Mobile', 'Chrome'),
(42, 'Desktop', 'Chrome'),
(43, 'Mobile', 'Chrome'),
(44, 'Desktop', 'Chrome'),
(45, 'Mobile', 'Chrome'),
(46, 'Mobile', 'Chrome'),
(47, 'Desktop', 'Chrome'),
(48, 'Mobile', 'Chrome'),
(49, 'Mobile', 'Chrome'),
(50, 'Mobile', 'Chrome'),
(51, 'Mobile', 'Chrome'),
(52, 'Mobile', 'Chrome'),
(53, 'Mobile', 'Chrome'),
(54, 'Mobile', 'Chrome'),
(55, 'Mobile', 'Chrome'),
(56, 'Mobile', 'Chrome'),
(57, 'Mobile', 'Chrome'),
(58, 'Mobile', 'Chrome'),
(59, 'Mobile', 'Chrome'),
(60, 'Mobile', 'Chrome'),
(61, 'Mobile', 'Chrome'),
(62, 'Mobile', 'Chrome'),
(63, 'Mobile', 'Chrome'),
(64, 'Mobile', 'Chrome'),
(65, 'Mobile', 'Chrome'),
(66, 'Mobile', 'Chrome'),
(67, 'Mobile', 'Chrome'),
(68, 'Mobile', 'Chrome'),
(69, 'Mobile', 'Chrome'),
(70, 'Mobile', 'Chrome'),
(71, 'Desktop', 'Chrome'),
(72, 'Mobile', 'Chrome'),
(73, 'Mobile', 'Chrome'),
(74, 'Mobile', 'Chrome'),
(75, 'Mobile', 'Chrome'),
(76, 'Desktop', 'Chrome'),
(77, 'Mobile', 'Chrome'),
(78, 'Mobile', 'Chrome'),
(79, 'Mobile', 'Chrome'),
(80, 'Mobile', 'Chrome'),
(81, 'Desktop', 'Chrome'),
(82, 'Mobile', 'Chrome'),
(83, 'Desktop', 'Chrome'),
(84, 'Mobile', 'Chrome'),
(85, 'Mobile', 'Chrome'),
(86, 'Mobile', 'Chrome'),
(87, 'Desktop', 'Chrome'),
(88, 'Mobile', 'Chrome'),
(89, 'Desktop', 'Chrome'),
(90, 'Mobile', 'Chrome'),
(91, 'Mobile', 'Chrome'),
(92, 'Mobile', 'Chrome'),
(93, 'Mobile', 'Chrome'),
(94, 'Mobile', 'Chrome'),
(95, 'Mobile', 'Other'),
(96, 'Mobile', 'Other'),
(97, 'Desktop', 'Chrome'),
(98, 'Mobile', 'Chrome'),
(99, 'Mobile', 'Chrome'),
(100, 'Mobile', 'Chrome'),
(101, 'Mobile', 'Chrome'),
(102, 'Mobile', 'Chrome'),
(103, 'Mobile', 'Chrome'),
(104, 'Mobile', 'Chrome'),
(105, 'Mobile', 'Chrome'),
(106, 'Mobile', 'Chrome'),
(107, 'Mobile', 'Chrome'),
(108, 'Mobile', 'Chrome'),
(109, 'Mobile', 'Chrome'),
(110, 'Mobile', 'Chrome'),
(111, 'Mobile', 'Chrome'),
(112, 'Mobile', 'Chrome'),
(113, 'Mobile', 'Chrome'),
(114, 'Mobile', 'Chrome'),
(115, 'Desktop', 'Chrome'),
(116, 'Mobile', 'Chrome'),
(117, 'Mobile', 'Chrome'),
(118, 'Mobile', 'Chrome'),
(119, 'Mobile', 'Chrome'),
(120, 'Mobile', 'Chrome'),
(121, 'Mobile', 'Chrome'),
(122, 'Mobile', 'Chrome'),
(123, 'Mobile', 'Chrome'),
(124, 'Desktop', 'Chrome'),
(125, 'Mobile', 'Chrome'),
(126, 'Desktop', 'Chrome'),
(127, 'Mobile', 'Chrome'),
(128, 'Mobile', 'Other'),
(129, 'Mobile', 'Chrome'),
(130, 'Mobile', 'Chrome'),
(131, 'Mobile', 'Chrome'),
(132, 'Mobile', 'Chrome'),
(133, 'Desktop', 'Chrome'),
(134, 'Mobile', 'Chrome'),
(135, 'Mobile', 'Chrome'),
(136, 'Mobile', 'Chrome'),
(137, 'Mobile', 'Chrome'),
(138, 'Mobile', 'Chrome'),
(139, 'Mobile', 'Chrome'),
(140, 'Mobile', 'Chrome'),
(141, 'Mobile', 'Other'),
(142, 'Desktop', 'Chrome'),
(143, 'Mobile', 'Chrome'),
(144, 'Mobile', 'Chrome'),
(145, 'Mobile', 'Chrome'),
(146, 'Mobile', 'Chrome'),
(147, 'Mobile', 'Chrome'),
(148, 'Mobile', 'Chrome'),
(149, 'Mobile', 'Chrome'),
(150, 'Desktop', 'Chrome'),
(151, 'Mobile', 'Chrome'),
(152, 'Mobile', 'Other'),
(153, 'Mobile', 'Chrome'),
(154, 'Mobile', 'Chrome'),
(155, 'Mobile', 'Other'),
(156, 'Mobile', 'Chrome'),
(157, 'Mobile', 'Chrome'),
(158, 'Mobile', 'Chrome'),
(159, 'Mobile', 'Chrome'),
(160, 'Mobile', 'Chrome'),
(161, 'Mobile', 'Chrome'),
(162, 'Desktop', 'Chrome'),
(163, 'Mobile', 'Chrome'),
(164, 'Desktop', 'Chrome'),
(165, 'Mobile', 'Chrome'),
(166, 'Mobile', 'Chrome'),
(167, 'Mobile', 'Chrome'),
(168, 'Mobile', 'Chrome'),
(169, 'Desktop', 'Chrome'),
(170, 'Mobile', 'Chrome'),
(171, 'Mobile', 'Other'),
(172, 'Mobile', 'Chrome'),
(173, 'Mobile', 'Chrome'),
(174, 'Desktop', 'Chrome'),
(175, 'Mobile', 'Chrome'),
(176, 'Mobile', 'Chrome'),
(177, 'Mobile', 'Chrome'),
(178, 'Mobile', 'Chrome'),
(179, 'Mobile', 'Chrome'),
(180, 'Mobile', 'Chrome'),
(181, 'Mobile', 'Chrome'),
(182, 'Mobile', 'Chrome'),
(183, 'Mobile', 'Other'),
(184, 'Mobile', 'Other'),
(185, 'Mobile', 'Chrome'),
(186, 'Mobile', 'Other'),
(187, 'Mobile', 'Chrome'),
(188, 'Mobile', 'Chrome'),
(189, 'Mobile', 'Other'),
(190, 'Mobile', 'Chrome'),
(191, 'Mobile', 'Chrome'),
(192, 'Mobile', 'Chrome'),
(193, 'Mobile', 'Chrome'),
(194, 'Mobile', 'Chrome'),
(195, 'Mobile', 'Chrome'),
(196, 'Mobile', 'Chrome'),
(197, 'Desktop', 'Chrome'),
(198, 'Mobile', 'Chrome'),
(199, 'Mobile', 'Chrome'),
(200, 'Mobile', 'Chrome'),
(201, 'Desktop', 'Chrome'),
(202, 'Mobile', 'Chrome'),
(203, 'Desktop', 'Chrome'),
(204, 'Mobile', 'Other'),
(205, 'Mobile', 'Chrome'),
(206, 'Mobile', 'Other'),
(207, 'Mobile', 'Chrome'),
(208, 'Mobile', 'Chrome'),
(209, 'Mobile', 'Chrome'),
(210, 'Mobile', 'Chrome'),
(211, 'Mobile', 'Chrome'),
(212, 'Desktop', 'Chrome'),
(213, 'Mobile', 'Chrome'),
(214, 'Mobile', 'Chrome'),
(215, 'Mobile', 'Chrome'),
(216, 'Desktop', 'Chrome'),
(217, 'Mobile', 'Chrome'),
(218, 'Mobile', 'Chrome'),
(219, 'Mobile', 'Chrome'),
(220, 'Mobile', 'Chrome'),
(221, 'Mobile', 'Chrome'),
(222, 'Mobile', 'Chrome'),
(223, 'Mobile', 'Chrome'),
(224, 'Mobile', 'Chrome'),
(225, 'Mobile', 'Chrome'),
(226, 'Mobile', 'Chrome'),
(227, 'Mobile', 'Chrome'),
(228, 'Mobile', 'Chrome'),
(229, 'Mobile', 'Chrome'),
(230, 'Mobile', 'Chrome'),
(231, 'Mobile', 'Chrome'),
(232, 'Mobile', 'Chrome'),
(233, 'Mobile', 'Chrome'),
(234, 'Mobile', 'Chrome'),
(235, 'Mobile', 'Chrome'),
(236, 'Mobile', 'Chrome'),
(237, 'Mobile', 'Chrome'),
(238, 'Mobile', 'Chrome'),
(239, 'Mobile', 'Chrome'),
(240, 'Mobile', 'Chrome'),
(241, 'Mobile', 'Chrome'),
(242, 'Mobile', 'Chrome'),
(243, 'Mobile', 'Chrome'),
(244, 'Mobile', 'Chrome'),
(245, 'Mobile', 'Chrome'),
(246, 'Mobile', 'Chrome'),
(247, 'Mobile', 'Chrome'),
(248, 'Mobile', 'Chrome'),
(249, 'Desktop', 'Chrome'),
(250, 'Desktop', 'Chrome'),
(251, 'Mobile', 'Chrome'),
(252, 'Desktop', 'Firefox'),
(253, 'Mobile', 'Chrome'),
(254, 'Mobile', 'Chrome'),
(255, 'Mobile', 'Chrome'),
(256, 'Mobile', 'Chrome'),
(257, 'Mobile', 'Other'),
(258, 'Mobile', 'Chrome'),
(259, 'Mobile', 'Chrome'),
(260, 'Mobile', 'Chrome'),
(261, 'Mobile', 'Chrome'),
(262, 'Mobile', 'Chrome'),
(263, 'Mobile', 'Chrome'),
(264, 'Mobile', 'Chrome'),
(265, 'Mobile', 'Chrome'),
(266, 'Desktop', 'Chrome'),
(267, 'Mobile', 'Chrome'),
(268, 'Mobile', 'Chrome'),
(269, 'Mobile', 'Chrome'),
(270, 'Mobile', 'Chrome'),
(271, 'Mobile', 'Chrome'),
(272, 'Mobile', 'Chrome'),
(273, 'Desktop', 'Chrome'),
(274, 'Desktop', 'Chrome'),
(275, 'Mobile', 'Chrome'),
(276, 'Desktop', 'Chrome'),
(277, 'Desktop', 'Chrome'),
(278, 'Desktop', 'Chrome');

-- --------------------------------------------------------

--
-- Table structure for table `akun_mutasi`
--

CREATE TABLE `akun_mutasi` (
  `id` int NOT NULL,
  `nomor` varchar(30) NOT NULL,
  `device` text NOT NULL,
  `otp` varchar(30) NOT NULL,
  `pin` varchar(30) NOT NULL,
  `token` text NOT NULL,
  `type` varchar(20) NOT NULL,
  `saldo` double NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `akun_mutasi`
--

INSERT INTO `akun_mutasi` (`id`, `nomor`, `device`, `otp`, `pin`, `token`, `type`, `saldo`) VALUES
(2, '08818494603', '4842dd08-da30-4cba-b18d-e242255e0cc6', '7133', '190720', 'eyJhbGciOiJSUzI1NiIsImtpZCI6IiJ9.eyJhdWQiOlsiZ29qZWs6Y29uc3VtZXI6YXBwIl0sImRhdCI6eyJhY3RpdmUiOiJ0cnVlIiwiYmxhY2tsaXN0ZWQiOiJmYWxzZSIsImNvdW50cnlfY29kZSI6Iis2MiIsImNyZWF0ZWRfYXQiOiIyMDIyLTEwLTI3VDAwOjI0OjQzWiIsImVtYWlsIjoibWFzYXJhbnNheWExMEBnbWFpbC5jb20iLCJlbWFpbF92ZXJpZmllZCI6ImZhbHNlIiwiZ29wYXlfYWNjb3VudF9pZCI6IjAxLTViNTFlNzg2YTFhMTRjNzg5OTkwZGI5MGZkYTk3Y2UwLTI3IiwibmFtZSI6IkFobWFkIEp1bmFpZGkiLCJudW1iZXIiOiI4ODE4NDk0NjAzIiwicGhvbmUiOiIrNjI4ODE4NDk0NjAzIiwic2lnbmVkX3VwX2NvdW50cnkiOiJJRCIsIndhbGxldF9pZCI6IjIyMzAwMDAyNDU5MDA1NDUyMSJ9LCJleHAiOjE2NzI2ODU2NzMsImlhdCI6MTY2OTU2ODkyNiwiaXNzIjoiZ29pZCIsImp0aSI6IjBhOGVjMzBhLTNkNGEtNGQ1Ni1hNDM0LThkOTM4YmFlMTcxMSIsInNjb3BlcyI6W10sInNpZCI6IjNjYjEyYzJlLTk4ZTAtNDUyNi04ZjIyLTQ5MjY4NWQ2ZWU4NiIsInN1YiI6IjFlMTAyZmVhLTdjN2EtNDk0Yy05YmQwLTk1ZjQ4MWVkMmNiNSIsInVpZCI6Ijc4NjIzMjcyMiIsInV0eXBlIjoiY3VzdG9tZXIifQ.YOyQo9mKn62QNndjQ94l9TZnEg7S0IaHumtinN5VlKl3Ysalqvu_7ht_l4pmPvuEugohGX2O1L6XC3QUWY5i8CtKpNcLd8vwVv8k2VQgtqNAAYqKbqu1GjsNBamXN4bM8wyBz24VW07PsbqxRe-vm8L3Mb0QhugZZKMWLehCHgI', 'GOPAY', 0),
(3, '-', '', '', '-', '', 'BCA', 0);

-- --------------------------------------------------------

--
-- Table structure for table `deposit`
--

CREATE TABLE `deposit` (
  `id` int NOT NULL,
  `username` varchar(250) NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `metode` varchar(250) NOT NULL,
  `tujuan` varchar(50) NOT NULL,
  `amount` int NOT NULL,
  `get_saldo` varchar(250) NOT NULL,
  `status` enum('Success','Pending','Canceled') NOT NULL,
  `date_create` datetime NOT NULL,
  `date_update` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `deposit`
--

INSERT INTO `deposit` (`id`, `username`, `order_id`, `metode`, `tujuan`, `amount`, `get_saldo`, `status`, `date_create`, `date_update`) VALUES
(136, 'demouser', 'LS942775', 'DANA', '081359418880 & Ahmad Junaidi', 500000, '500000', 'Canceled', '2022-12-03 07:53:56', '2022-12-03 07:53:56'),
(135, 'demouser', 'LS923913', 'DANA', '081359418880 & Ahmad Junaidi', 20000, '20000', 'Canceled', '2022-12-03 07:51:36', '2022-12-03 07:51:36'),
(134, 'demouser', 'LS860606', 'DANA', '081359418880 & Ahmad Junaidi', 100000, '100000', 'Success', '2022-12-03 07:43:26', '2022-12-03 07:43:26'),
(133, 'demouser', 'LS219320', 'DANA', '081359418880 & Ahmad Junaidi', 50000, '50000', 'Canceled', '2022-12-03 06:30:09', '2022-12-03 06:30:09'),
(137, 'Sayaji', 'LS547886', 'DANA', '081359418880 & Ahmad Junaidi', 10000, '10000', 'Canceled', '2023-04-14 17:34:25', '2023-04-14 17:34:25'),
(138, 'oraaa', 'LS153727', 'BCA', '8960502711 & Ahmad Junaidi', 10000, '10000', 'Canceled', '2023-05-09 14:46:53', '2023-05-09 14:46:53');

-- --------------------------------------------------------

--
-- Table structure for table `form_input`
--

CREATE TABLE `form_input` (
  `id` int NOT NULL,
  `name` varchar(250) NOT NULL,
  `label` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `tipe` varchar(50) NOT NULL,
  `form_input1` varchar(250) NOT NULL,
  `form_input2` varchar(250) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `form_input`
--

INSERT INTO `form_input` (`id`, `name`, `label`, `slug`, `tipe`, `form_input1`, `form_input2`) VALUES
(4, 'User ID only', 'Masukkan ID Player', 'user-id-only', '1', 'User ID', ''),
(5, 'User ID DAN ZONE ID', 'Masukkan ID Player', 'user-id-dan-zone-id', '2', 'User ID', 'Zone ID'),
(6, 'Genshin Impact', 'Masukkan User ID & Server ID', 'genshin-impact', '2', 'User ID', 'Server ID'),
(10, 'nomor tujuan', 'Masukkan Nomor Tujuan', 'nomor-tujuan', '1', 'No Tujuan', ''),
(8, 'Gift Skin', 'Masukkan Data Player', 'gift-skin', '2', 'User ID(Zone ID)', 'Nama Skin'),
(9, 'Vilog', 'Masukkan Data', 'vilog', '2', 'Email Moonton', 'Password'),
(11, 'JOKI ML', 'JOKI ML', 'joki-ml', '2', 'USERNAME', 'PASSWORD'),
(13, 'Life After', 'Life After', 'life-after', '2', 'User ID', 'Server'),
(14, 'Tower Of Fantasy', 'Tower Of Fantasy', 'tower-of-fantasy', '2', 'User ID', 'Server'),
(15, 'Ragnarok', 'Ragnarok', 'ragnarok', '2', 'User ID', 'Server'),
(16, 'Joki', 'Data Akun', 'joki', '2', 'Email & Password', 'Login Via');

-- --------------------------------------------------------

--
-- Table structure for table `gambar_produk`
--

CREATE TABLE `gambar_produk` (
  `id` int NOT NULL,
  `img` varchar(250) NOT NULL,
  `nama_gambar` varchar(250) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `gambar_produk`
--

INSERT INTO `gambar_produk` (`id`, `img`, `nama_gambar`) VALUES
(7, '632b304460d78.png', 'dm kecil'),
(8, '632b30544b0ef.png', 'dm sedang'),
(9, '632b30676d92e.png', 'dm menengah'),
(10, '632b30914a96a.png', 'dm menengah atas'),
(11, '632b30a4c4d29.png', 'dm berlimpah'),
(12, '632b30b994974.png', 'dm terbanyak'),
(15, 'null', 'Zonk'),
(18, 'data_765_logo-starlight-ml-png-0.jpg', 'St');

-- --------------------------------------------------------

--
-- Table structure for table `games_guest`
--

CREATE TABLE `games_guest` (
  `id` int NOT NULL,
  `name` varchar(55) NOT NULL,
  `sub_name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `img` varchar(250) NOT NULL,
  `product` varchar(500) NOT NULL,
  `tipe_product` varchar(250) NOT NULL,
  `sistem_id` varchar(100) NOT NULL,
  `validate_id` varchar(100) NOT NULL,
  `urutan` bigint NOT NULL,
  `keterangan` longtext NOT NULL,
  `petunjuk` varchar(500) NOT NULL,
  `status` enum('On','Off') NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `games_guest`
--

INSERT INTO `games_guest` (`id`, `name`, `sub_name`, `category`, `slug`, `img`, `product`, `tipe_product`, `sistem_id`, `validate_id`, `urutan`, `keterangan`, `petunjuk`, `status`) VALUES
(1, 'Pubg Mobile', 'Pubgm', 'Games Populer', 'pubg-mobile', '638885e3b5e52.png', 'PUBG MOBILE', 'VGAME', 'user-id-only', 'Tydacks', 1, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>UC masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/638885e3b6337.png', 'On'),
(2, 'Free Fire', 'FreeFire', 'Games Populer', 'free-fire', '638903b12c922.jpg', 'FREE FIRE', 'VGAME', 'user-id-only', 'Tydacks', 2, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Diamond masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store/assets/images/638903ee55847.png', 'On'),
(3, 'Mobile Legend', 'Mobile-legends', 'Games Populer', 'mobile-legend', '6389045dcb7f8.png', 'MOBILE LEGEND', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 3, '<ol>\r\n	<li>Masukkan ID (SERVER)</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Tunggu 1 detik diamond masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389045dcbe1e.png', 'On'),
(4, 'YS 6 Mobile', 'YS 6 Mobile', 'Semua Game', 'ys-mobile', '638905a5cd157.jpeg', 'YS 6 Mobile VNG', 'VGAME', 'user-id-only', 'Tydacks', 4, '<p>OTOMATIS</p>\r\n', 'https://vgames.xflazz.store//assets/images/638905a5cd6cc.png', 'On'),
(5, 'Werewolf', 'Werewolf', 'Semua Game', 'werewolf', '638975bbc4c83.jpg', 'Werewolf (Party Game)', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 5, '<p>Top up atau beli diamond Werewolf dengan murah dan cepat!</p>\r\n\r\n<p>Caranya mudah! Cukup isi ID, pilih nominal yang diinginkan, lakukan pembayaran, lalu Diamond akan langsung bertambah ke akun Werewolf kamu!</p>\r\n', 'https://vgames.xflazz.store//assets/images/638975bbc51f6.png', 'On'),
(6, 'Tower of Fantasy', 'Tower of Fantasy', 'Semua Game', 'tower-of-fantasy', '638977270d295.jpg', 'Tower of Fantasy', 'VGAME', 'tower-of-fantasy', 'Tydacks', 6, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Tanium otomatis masuk ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store/assets/images/6389785c95308.png', 'On'),
(7, 'Tom and Jerry', 'Tom and Jerry', 'Semua Game', 'tom-and-jerry-chase', '6389795c91c8f.jpg', 'Tom and Jerry : Chase', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 7, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal Diamonds</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar!</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Diamonds masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389795c92031.png', 'On'),
(8, 'Tales of Jades', 'Tales of Jades', 'Semua Game', 'tales-of-jades', '63897a6f315cb.jpg', 'Tales of Jades: Hwarang Diamonds', 'VGAME', 'user-id-only', 'Tydacks', 8, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Beli Sekarang&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Diamond masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63897a6f319c0.jpg', 'On'),
(9, 'Super Sus', 'Super Sus', 'Semua Game', 'super-sus', '63897c1e3b1e8.jpg', 'Super Sus', 'VGAME', 'user-id-only', 'Tydacks', 9, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal Golden Star</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar!</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Golden Star masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63897c1e3b56c.jpg', 'On'),
(10, 'Stumble Guys ', 'Stumble Guys ', 'Semua Game', 'stumble-guys', '63897d82ca5f4.jpg', 'Stumble Guys', 'VGAME', 'user-id-only', 'Tydacks', 9, '<ol>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>&nbsp;</p>\r\n', 'https://vgames.xflazz.store//assets/images/63897d82ca9b5.jpg', 'On'),
(11, 'Speed Drifters', 'Speed Drifters', 'Semua Game', 'speed-drifters', '63897e80d4345.jpg', 'Speed Drifters', 'VGAME', 'user-id-only', 'Tydacks', 11, '<p>Top Up Diamond Speed Drifter dengan murah dan cepat!</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Caranya gampang banget! Cukup isi ID, pilih nominal yang diinginkan, lakukan pembayaran, lalu Diamond akan langsung otomatis ditambahkan ke akun Speed Drifters kalian secara instan!</p>\r\n', 'https://vgames.xflazz.store//assets/images/63897e80d471b.jpg', 'On'),
(12, 'Shining Spirit', 'Shining Spirit', 'Semua Game', 'shining-spirit', '6389804944df5.jpg', 'Shining Spirit', 'VGAME', 'user-id-only', 'Tydacks', 12, '<p>Shining Spirit Topup Otomatis</p>\r\n', 'https://vgames.xflazz.store//assets/images/63898049455dd.jpg', 'On'),
(13, 'Scroll of O', 'Scroll of Onmyoji', 'Semua Game', 'scroll-of-onmyoji', '63898171670a2.jpg', 'Scroll of Onmyoji', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 13, '<p>Cukup masukan UserId Kamu, lalu pilih jumlah Gioks yang kamu inginkan,<br />\r\nselesaikan pembayaran, dan Gioks akan secara langsung ditambahkan ke akun Lumia Saga Kamu.</p>\r\n', 'https://vgames.xflazz.store//assets/images/6389817167bcb.png', 'On'),
(14, 'Sausage Man', 'Sausage Man', 'Semua Game', 'sausage-man', '6389834c33263.png', 'Sausage Man', 'VGAME', 'user-id-only', 'Tydacks', 14, '<p>OTOMATIS</p>\r\n', 'https://vgames.xflazz.store//assets/images/6389834c33ae2.png', 'On'),
(15, 'Ragnarok M', 'Ragnarok M', 'Semua Game', 'ragnarok-m', '638988ff2371d.jpg', 'Ragnarok M: Eternal Love', 'VGAME', 'ragnarok', 'Tydacks', 15, '<p>1. Masukan id / data yang diperlukan.</p>\r\n\r\n<p>2. Pilih Nominal Topup.</p>\r\n\r\n<p>3. Pilih Metode Pembayaran.</p>\r\n\r\n<p>4. Beli Sekarang.</p>\r\n', 'https://vgames.xflazz.store//assets/images/638988ff242b7.png', 'On'),
(17, 'One Punch Man', 'One Punch Man', 'Semua Game', 'one-punch-man', '63898c8cb2d14.png', 'One Punch Man', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 18, '<ol>\r\n	<li>Masukkan&nbsp;ID dan Server</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Coupons</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Coupons akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63898c8cb3242.jpg', 'On'),
(18, 'Omega Legends', 'Omega Legends', 'Semua Game', 'omega-legends', '63898d1f31552.png', 'Omega Legends', 'VGAME', 'user-id-only', 'Tydacks', 19, '<ol>\r\n	<li>Masukkan&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Gold</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Gold akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63898d1f31ee3.jpg', 'On'),
(19, 'MU ORIGIN 3', 'MU ORIGIN 3', 'Semua Game', 'mu-origin', '63898dac9d08a.jpg', 'MU ORIGIN 3', 'VGAME', 'user-id-only', 'Tydacks', 19, '<ol>\r\n	<li>Masukkan&nbsp;ID&nbsp;</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Divine Diamonds</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Divine Diamonds akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63898dac9df90.jpg', 'On'),
(20, 'Marvel Super War', 'Marvel Super War', 'Semua Game', 'marvel-super-war', '63898e3c8ce38.jpg', 'Marvel Super War', 'VGAME', 'user-id-only', 'Tydacks', 21, '<ol>\r\n	<li>Masukkan&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Credits</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Credits akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63898e3c8d6be.jpg', 'On'),
(21, 'Lumia Saga', 'Lumia Saga', 'Semua Game', 'lumia-saga', '6389920bc42f6.jpg', 'Lumia Saga', 'VGAME', 'user-id-only', 'Tydacks', 21, '<p>Lumia Saga Otomatis</p>\r\n', 'https://vgames.xflazz.store//assets/images/6389920bc46b0.png', 'On'),
(23, 'Love Nikki', 'Love Nikki', 'Semua Game', 'love-nikki', '6389935d89baf.jpg', 'Love Nikki', 'VGAME', 'user-id-only', 'Tydacks', 22, '<p>Top up Diamonds Love Nikki hanya dalam hitungan detik! Cukup masukan User ID Love Nikki Anda, pilih jumlah Diamonds yang Anda inginkan, selesaikan pembayaran, dan Diamonds akan secara langsung ditambahkan ke akun Love Nikki Anda.</p>\r\n', 'https://vgames.xflazz.store//assets/images/6389935d8a0c6.png', 'On'),
(24, 'Lords Mobile', 'Lords Mobile', 'Semua Game', 'lords-mobile', '638994319fdba.jpg', 'Lords Mobile', 'VGAME', 'user-id-only', 'Tydacks', 24, '<ol>\r\n	<li>masukkan&nbsp;&nbsp;ID IGG</li>\r\n	<li>Pilih&nbsp;Nominal Diamond</li>\r\n	<li>Pilih&nbsp;&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;&nbsp;nomor WhatsApp&nbsp;&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;&nbsp;Beli&nbsp;&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Tunggu 1 Menit Diamond&nbsp;masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63899431a0893.png', 'On'),
(25, 'Lokapala', 'Lokapala', 'Semua Game', 'lokapala', '638995cc15fbc.jpg', 'Lokapala', 'VGAME', 'user-id-only', 'Tydacks', 25, '<p>Otomatis</p>\r\n', 'https://vgames.xflazz.store//assets/images/638995cc164a6.jpeg', 'On'),
(26, 'Light of Thel', 'Light of Thel', 'Semua Game', 'light-of-thel', '638996724ac19.png', 'Light of Thel', 'VGAME', 'user-id-only', 'Tydacks', 26, '<ol>\r\n	<li>Masukkan&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Crystals</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Crystals akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/638996724b1a4.jpg', 'On'),
(27, 'LifeAfter', 'LifeAfter', 'Semua Game', 'lifeafter', '638996ff838cc.jpg', 'LifeAfter Credits', 'VGAME', 'life-after', 'Tydacks', 27, '<ol>\r\n	<li>Masukkan&nbsp;ID dan Server</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Credits</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Life After Credits akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/638996ff83c56.jpg', 'On'),
(28, 'League of Legends', 'League of Legends', 'Semua Game', 'league-of-legends', '638997a43c715.png', 'League of Legends Wild Rift', 'VGAME', 'user-id-only', 'Tydacks', 28, '<ol>\r\n	<li>Masukkan Riot&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Wild Core</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Wild Core akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/638997a43d704.jpg', 'On'),
(29, 'Laplace M', 'Laplace M', 'Semua Game', 'laplace-m', '6389992e67cea.jpeg', 'Laplace M', 'VGAME', 'user-id-only', 'Tydacks', 29, '<p>Top up Spirals Laplace M dengan murah dan cepat! Caranya mudah! Cukup isi ID, pilih nominal yang diinginkan, lakukan pembayaran, lalu Spirals akan langsung bertambah ke akun Laplace M kamu!</p>\r\n', 'https://vgames.xflazz.store//assets/images/6389992e680a2.png', 'On'),
(30, 'Knights of Valour', 'Knights of Valour', 'Semua Game', 'knights-of-valour', '63899a94e9534.jpeg', 'Knights of Valour', 'VGAME', 'user-id-only', 'Tydacks', 30, '<p>Otomatis</p>\r\n', 'https://vgames.xflazz.store//assets/images/63899a94e9b19.png', 'On'),
(31, 'Jade Dynasty', 'Jade Dynasty', 'Semua Game', 'jade-dynasty', '63899c29e44ee.jpeg', 'Jade Dynasty', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 32, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Jade masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63899c29e4d62.jpeg', 'On'),
(32, 'Hyper Front', 'Hyper Front', 'Semua Game', 'hyper-front', '63899cacf3dac.jpeg', 'Hyper Front', 'VGAME', 'user-id-dan-zone-id', 'Tydacks', 32, '<ol>\r\n	<li>Masukkan&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Star Quartz</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Tunggu Star Quartz&nbsp;masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63899cad0061f.jpg', 'On'),
(33, 'Hago', 'Hago', 'Semua Game', 'hago', '63899d8e8ef47.png', 'HAGO', 'VGAME', 'user-id-only', 'Tydacks', 34, '<p>Top up Diamonds HAGO hanya dalam beberapa detik! Cukup masukan User ID HAGO Anda, pilih jumlah Diamonds yang Anda inginkan, selesaikan pembayaran, dan Diamonds akan secara langsung ditambahkan ke akun HAGO Anda.</p>\r\n', 'https://vgames.xflazz.store//assets/images/63899d8e8f560.png', 'On'),
(34, 'Genshin Impact', 'Genshin Impact', 'Semua Game', 'genshin-impact', '63899e34804e6.jpg', 'Genshin Impact', 'VGAME', 'genshin-impact', 'Tydacks', 35, '<ol>\r\n	<li>Masukkan&nbsp;ID dan SERVER</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Genesis Crystal</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Genesis Crystal akan Masuk Otomatis ke Akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/63899e3480895.jpg', 'On'),
(35, 'Call of Duty', 'Call of Duty', 'Semua Game', 'call-of-duty', '6389a2a0b90fd.jpg', 'Call of Duty MOBILE', 'VGAME', 'user-id-only', 'Tydacks', 36, '<ol>\r\n	<li>Masukkan Open ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>CP masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a2a0b98ea.jpg', 'On'),
(36, 'Bullet Angel', 'Bullet Angel', 'Semua Game', 'bullet-angel', '6389a31675070.jpg', 'Bullet Angel', 'VGAME', 'user-id-only', 'Tydacks', 37, '<ol>\r\n	<li>Masukkan&nbsp;ID</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Gems</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Tunggu Gems&nbsp;masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a31675b7c.jpg', 'On'),
(38, 'Bleach Mobile', 'Bleach Mobile', 'Semua Game', 'bleach-mobile', '6389a4bc06527.jpg', 'Bleach Mobile 3D', 'VGAME', 'user-id-only', 'Tydacks', 39, '<ol>\r\n	<li>Masukkan ID, Username, &amp; Server</li>\r\n	<li>Pilih Nominal Crystal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar!</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Crystal masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a4bc06ed5.png', 'On'),
(39, 'AOV', 'Aov', 'Semua Game', 'aov', '6389a5da2d4b7.jpg', 'ARENA OF VALOR', 'VGAME', 'user-id-only', 'Tydacks', 40, '<ol>\r\n	<li>Masukkan Open ID</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Voucher masuk otomatis ke akun Anda</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a5da2d838.png', 'On'),
(40, 'Apex Legends', 'Apex Legends', 'Semua Game', 'apex-legends', '6389a68c8ebc3.jpeg', 'Apex Legends Mobile', 'VGAME', 'user-id-only', 'Tydacks', 41, '<ol>\r\n	<li>Masukkan&nbsp;ID&nbsp;</li>\r\n	<li>Pilih&nbsp;Nominal&nbsp;Syndicate Gold</li>\r\n	<li>Pilih&nbsp;Metode Pembayaran</li>\r\n	<li>Tulis&nbsp;nomor WhatsApp&nbsp;yg benar!</li>\r\n	<li>Klik&nbsp;Beli&nbsp;&amp; lakukan Pembayaran</li>\r\n	<li>Syndicate Gold akan masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a68c8f112.png', 'On'),
(41, 'Point Blank', 'Point Blank', 'Semua Games PC', 'point-blank', '6389a974d2eed.png', 'POINT BLANK', 'VGAME', 'user-id-only', 'Tydacks', 1, '<ol>\r\n	<li>Top up PB Cash Point Blank hanya dalam hitungan detik! Cukup masukan User ID Point Blank Anda, pilih jumlah PB Cash yang Anda inginkan, selesaikan pembayaran, dan PB Cash akan secara langsung ditambahkan ke akun Point Blank Anda.</li>\r\n</ol>\r\n', 'https://vgames.xflazz.store//assets/images/6389a974d32fb.png', 'On'),
(42, 'Mango Live', 'Mango Live', 'Aplikasi', 'mango-live', '6389acd55d05b.jpeg', 'Mango Live', 'VGAME', 'user-id-only', 'Tydacks', 1, '<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal Diamonds</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar!</li>\r\n	<li>Klik Beli Sekarang &amp; lakukan Pembayaran</li>\r\n	<li>Diamonds&nbsp;masuk otomatis ke akun Anda.</li>\r\n</ol>\r\n', '', 'On'),
(43, 'Telkomsel', 'Telkomsel', 'Pulsa Prabayar', 'telkomsel', '6389b285cb9db.jpeg', 'TELKOMSEL', 'PULSA', 'nomor-tujuan', 'Tydacks', 1, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(44, 'Smartfren', 'Smartfren', 'Pulsa Prabayar', 'smartfren', '6389b31f99437.png', 'SMARTFREN', 'PULSA', 'nomor-tujuan', 'Tydacks', 2, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(45, 'Indosat', 'Indosat', 'Pulsa Prabayar', 'indosat', '6389b49236d0e.png', 'INDOSAT', 'PULSA', 'nomor-tujuan', 'Tydacks', 3, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(46, 'Tri', 'Tri', 'Pulsa Prabayar', 'tri', '6389b508cb874.jpg', 'TRI', 'PULSA', 'nomor-tujuan', 'Tydacks', 4, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(47, 'Axis', 'Axis', 'Pulsa Prabayar', 'axis', '6389b55194f05.jpg', 'AXIS', 'PULSA', 'nomor-tujuan', 'Tydacks', 5, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(48, 'Xl', 'Xl', 'Pulsa Prabayar', 'xl', '6389b59d53f21.jpg', 'XL', 'PULSA', 'nomor-tujuan', 'Tydacks', 6, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(49, 'By.U', 'By.U', 'Pulsa Prabayar', 'by-u', '6389b611443e7.png', 'by.U', 'PULSA', 'nomor-tujuan', 'Tydacks', 7, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Pulsa otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(50, 'Axis', 'Axis', 'Paket Data', 'axis', '6389b6789f0ed.jpg', 'AXIS', 'DATA', 'nomor-tujuan', 'Tydacks', 1, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(51, 'Xl', 'Xl', 'Paket Data', 'xl', '6389b6b69fd9f.jpg', 'XL', 'DATA', 'nomor-tujuan', 'Tydacks', 2, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(52, 'Indosat', 'Indosat', 'Paket Data', 'indosat', '6389b6e095b04.png', 'INDOSAT', 'DATA', 'nomor-tujuan', 'Tydacks', 3, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(53, 'Tri', 'Tri', 'Paket Data', 'tri', '6389b7343c585.jpg', 'TRI', 'DATA', 'nomor-tujuan', 'Tydacks', 4, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(54, 'Smartfren', 'Smartfren', 'Paket Data', 'smartfren', '6389b77c01f63.png', 'SMARTFREN', 'PULSA', 'nomor-tujuan', 'Tydacks', 5, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(55, 'Telkomsel', 'Telkomsel', 'Paket Data', 'telkomsel', '6389b7ae84098.jpeg', 'TELKOMSEL', 'DATA', 'nomor-tujuan', 'Tydacks', 6, '<ol>\r\n	<li>Masukkan No. HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Paket Data otomatis masuk ke nomer HP Anda</li>\r\n</ol>\r\n', '', 'On'),
(56, 'iTunes (USD)', 'iTunes', 'Semua Voucher', 'itunes-usd', '6389bc1643ff4.jpg', 'ITUNES US REGION', 'VGAME', 'nomor-tujuan', 'Tydacks', 1, '<ol>\r\n	<li>Pilih Nominal&nbsp;</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Voucher otomatis muncul di halaman invoice</li>\r\n</ol>\r\n', '', 'On'),
(57, 'Roblox', 'Roblox', 'Semua Voucher', 'roblox', '6389bcd18a535.jpg', 'Roblox', 'VGAME', 'nomor-tujuan', 'Tydacks', 2, '<ol>\r\n	<li>Pilih Nominal Voucher</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis nomor WhatsApp yg benar!</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Voucher otomatis muncul di invoice Anda</li>\r\n</ol>\r\n', '', 'On'),
(58, 'Google Play', 'Google Play', 'Semua Voucher', 'google-play', '6389bd2187fb5.jpg', 'GOOGLE PLAY INDONESIA', 'VGAME', 'nomor-tujuan', 'Tydacks', 3, '<ol>\r\n	<li>Pilih Nominal&nbsp;</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Voucher otomatis muncul di halaman invoice</li>\r\n</ol>\r\n', '', 'On'),
(59, 'Ovo', 'Ovo', 'E-Wallet', 'ovo', '6389c24f84eac.jpeg', 'OVO', 'EMONEY', 'nomor-tujuan', 'Tydacks', 1, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On'),
(60, 'Gopay', 'Gopay', 'E-Wallet', 'gopay', '6389c293188c1.jpg', 'GO PAY', 'EMONEY', 'nomor-tujuan', 'Tydacks', 2, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On'),
(61, 'ShopeePay', 'ShopeePay', 'E-Wallet', 'shopeepay', '6389c300b35da.jpeg', 'SHOPEE PAY', 'EMONEY', 'nomor-tujuan', 'Tydacks', 3, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On'),
(62, 'Dana', 'Dana', 'E-Wallet', 'dana', '6389c34f31183.jpeg', 'DANA', 'EMONEY', 'nomor-tujuan', 'Tydacks', 4, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On'),
(63, 'Link Aja', 'Link Aja', 'E-Wallet', 'link-aja', '6389c3e50ef61.png', 'LinkAja', 'EMONEY', 'nomor-tujuan', 'Tydacks', 5, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On'),
(64, 'Grab', 'Grab', 'E-Wallet', 'grab', '6389c4bb90a66.png', 'GRAB', 'EMONEY', 'nomor-tujuan', 'Tydacks', 6, '<ol>\r\n	<li>Masukkan No.HP</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Pembayaran</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n	<li>Saldo otomatis masuk ke akun Anda !&nbsp;</li>\r\n</ol>\r\n', '', 'On');

-- --------------------------------------------------------

--
-- Table structure for table `games_kategori`
--

CREATE TABLE `games_kategori` (
  `id` int NOT NULL,
  `kategori` varchar(55) NOT NULL,
  `kategori_id` int NOT NULL,
  `image` varchar(250) NOT NULL,
  `urutan` bigint NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `games_kategori`
--

INSERT INTO `games_kategori` (`id`, `kategori`, `kategori_id`, `image`, `urutan`) VALUES
(6, 'Semua Game', 4, 'null', 3),
(5, 'Games Populer', 4, 'null', 2),
(4, 'Games', 0, '63888736992ee.png', 0),
(7, 'Games PC', 0, '6389a82a573d5.png', 2),
(8, 'Semua Games PC', 7, 'null', 4),
(13, 'Pulsa', 0, '6389b16fc58d6.png', 3),
(14, 'Pulsa Prabayar', 13, 'null', 5),
(15, 'Paket Data', 13, 'null', 6),
(16, 'Voucher', 0, '6389ba2ebb2a5.png', 4),
(17, 'Semua Voucher', 16, 'null', 7),
(18, 'E-Money', 0, '6389be12628db.png', 5),
(19, 'E-Wallet', 18, 'null', 8);

-- --------------------------------------------------------

--
-- Table structure for table `harga_guest`
--

CREATE TABLE `harga_guest` (
  `id` int NOT NULL,
  `layanan_id` bigint NOT NULL,
  `metode_id` bigint NOT NULL,
  `harga` bigint NOT NULL,
  `harga_reseller` bigint NOT NULL,
  `harga_premium` bigint NOT NULL,
  `tipe` enum('SMM','Games') NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `history_balance`
--

CREATE TABLE `history_balance` (
  `id` int NOT NULL,
  `user` varchar(50) NOT NULL,
  `nominal` bigint NOT NULL,
  `aksi` enum('+','-') NOT NULL,
  `tanggal` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `history_balance`
--

INSERT INTO `history_balance` (`id`, `user`, `nominal`, `aksi`, `tanggal`) VALUES
(1, 'demouser', 7203, '-', '2022-12-03 08:01:47');

-- --------------------------------------------------------

--
-- Table structure for table `kontak_kami`
--

CREATE TABLE `kontak_kami` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `alamat` text NOT NULL,
  `jabatan` enum('Developers','Staff') NOT NULL,
  `whatsapp` varchar(20) NOT NULL,
  `instagram` text NOT NULL,
  `link` text NOT NULL,
  `url` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `layanan_pulsa`
--

CREATE TABLE `layanan_pulsa` (
  `id` int NOT NULL,
  `service_id` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `provider_id` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `operator` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `layanan` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `img` varchar(250) COLLATE utf8mb3_swedish_ci NOT NULL,
  `min` int NOT NULL,
  `max` int NOT NULL,
  `harga` double NOT NULL,
  `harga_reseller` double NOT NULL,
  `harga_premium` bigint NOT NULL,
  `harga_h2h` bigint NOT NULL,
  `profit` double NOT NULL,
  `status` enum('Normal','Gangguan') CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `provider` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `tipe` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `note` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_swedish_ci;

--
-- Dumping data for table `layanan_pulsa`
--

INSERT INTO `layanan_pulsa` (`id`, `service_id`, `provider_id`, `operator`, `layanan`, `img`, `min`, `max`, `harga`, `harga_reseller`, `harga_premium`, `harga_h2h`, `profit`, `status`, `provider`, `tipe`, `note`) VALUES
(1, 'ff50', 'ff50', 'FREE FIRE', 'Free Fire 50 Diamond', 'null', 0, 0, 7203.75, 6693.75, 6534, 25476, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 50 Diamond'),
(2, 'ff70', 'ff70', 'FREE FIRE', 'Free Fire 70 Diamond', 'null', 0, 0, 9723.65, 9035.25, 8820, 34420, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 70 Diamond'),
(4, 'ff140', 'ff140', 'FREE FIRE', 'Free Fire 140 Diamond', 'null', 0, 0, 19503.8, 18123, 17692, 69100, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 140 Diamond'),
(5, 'ff210', 'ff210', 'FREE FIRE', 'Free Fire 210 Diamond', 'null', 0, 0, 29645.55, 27546.75, 26891, 104940, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 210 Diamond'),
(6, 'ff355', 'ff355', 'FREE FIRE', 'Free Fire 355 Diamond', 'null', 0, 0, 48674.75, 45228.75, 44152, 172300, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 355 Diamond'),
(7, 'ff425', 'ff425', 'FREE FIRE', 'Free Fire 425 Diamond', 'null', 0, 0, 58452.64, 54314.4, 53021, 209880, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 425 Diamond'),
(8, 'ff500', 'ff500', 'FREE FIRE', 'Free Fire 500 Diamond', 'null', 0, 0, 69675.8, 64743, 63202, 246640, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 500 Diamond'),
(9, 'ff720', 'ff720', 'FREE FIRE', 'Free Fire 720 Diamond', 'null', 0, 0, 96993.55, 90126.75, 87981, 343340, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 720 Diamond'),
(10, 'ff860', 'ff860', 'FREE FIRE', 'Free Fire 860 Diamond', 'null', 0, 0, 117938.1, 109588.5, 106979, 417480, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 860 Diamond'),
(11, 'ff1000', 'ff1000', 'FREE FIRE', 'Free Fire 1000 Diamond', 'null', 0, 0, 137588.8, 127848, 124804, 487040, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 1000 Diamond'),
(12, 'ff1440', 'ff1440', 'FREE FIRE', 'Free Fire 1440 Diamond', 'null', 0, 0, 197637, 183645, 179273, 699600, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 1440 Diamond'),
(13, 'ff4000', 'ff4000', 'FREE FIRE', 'Free Fire 4000 Diamond', 'null', 0, 0, 532958.85, 495227.25, 483436, 1897000, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 4000 Diamond'),
(14, 'mm', 'mm', 'FREE FIRE', 'Free Fire Membership Mingguan', 'null', 0, 0, 30132.58, 27999.3, 27333, 106664, 0, 'Normal', 'DF', 'VGAME', 'Instant 100 diamond dan 50 diamond per hari selama 7 hari (Wajib Login untuk mendapatkan diamond)'),
(15, 'mb', 'mb', 'FREE FIRE', 'Free Fire Membership Bulanan', 'null', 0, 0, 88846.25, 82556.25, 80591, 314500, 0, 'Normal', 'DF', 'VGAME', 'Instant 500 diamond dan 70 diamond per hari selama 30 hari (Wajib Login untuk mendapatkan diamond)'),
(16, 'ML14', 'ML14', 'MOBILE LEGEND', 'MOBILELEGEND - 14 Diamond', '632b304460d78.png', 0, 0, 3842, 3570, 3485, 13600, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(17, 'ML42', 'ML42', 'MOBILE LEGEND', 'MOBILELEGEND - 42 Diamond', '632b304460d78.png', 0, 0, 10694.32, 9937.2, 9701, 37856, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(18, 'ML70', 'ML70', 'MOBILE LEGEND', 'MOBILELEGEND - 70 Diamond', '632b304460d78.png', 0, 0, 17814.45, 16553.25, 16159, 63060, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(19, 'v1', 'v1', 'Valorant', 'Valorant 420 Points', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(20, 'v2', 'v2', 'Valorant', 'Valorant 700 Points', 'null', 0, 0, 87688, 81480, 79540, 310400, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(21, 'v3', 'v3', 'Valorant', 'Valorant 1375 Points', 'null', 0, 0, 164415, 152775, 149138, 582000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(22, 'v4', 'v4', 'Valorant', 'Valorant 2400 Points', 'null', 0, 0, 274025, 254625, 248563, 970000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(23, 'v5', 'v5', 'Valorant', 'Valorant 4000 Points', 'null', 0, 0, 438468.25, 407426.25, 397726, 1552100, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(24, 'v6', 'v6', 'Valorant', 'Valorant 8150 Points', 'null', 0, 0, 876908.25, 814826.25, 795426, 3104100, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(25, 'gc0', 'gc0', 'Genshin Impact', 'Genshin Impact Blessing of the Welkin Moon', 'null', 0, 0, 66927.64, 62189.4, 60709, 236912, 0, 'Normal', 'DF', 'VGAME', 'Login Setiap hari selama 30 hari mendapatkan 300 Genesis Crystal secara langsung (1x) dan mendapatkan 90 Primogem setiap hari'),
(28, 'gc3', 'gc3', 'Genshin Impact', 'Genshin Impact 980+110 Genesis Crystals', 'null', 0, 0, 203400, 189000, 184500, 720000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(30, 'gc5', 'gc5', 'Genshin Impact', 'Genshin Impact 3280+600 Genesis Crystals', 'null', 0, 0, 678000, 630000, 615000, 2400000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(32, 'wc1', 'wc1', 'League of Legends Wild Rift', 'League of Legends Wild Rift 420 Wild Cores', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(33, 'wc2', 'wc2', 'League of Legends Wild Rift', 'League of Legends Wild Rift 700 Wild Cores', 'null', 0, 0, 87688, 81480, 79540, 310400, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(34, 'wc3', 'wc3', 'League of Legends Wild Rift', 'League of Legends Wild Rift 1375 Wild Cores', 'null', 0, 0, 164415, 152775, 149138, 582000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(35, 'wc4', 'wc4', 'League of Legends Wild Rift', 'League of Legends Wild Rift 2400 Wild Cores', 'null', 0, 0, 274025, 254625, 248563, 970000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(36, 'wc5', 'wc5', 'League of Legends Wild Rift', 'League of Legends Wild Rift 4000 Wild Cores', 'null', 0, 0, 438468.25, 407426.25, 397726, 1552100, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(37, 'wc6', 'wc6', 'League of Legends Wild Rift', 'League of Legends Wild Rift 8150 Wild Cores', 'null', 0, 0, 876908.25, 814826.25, 795426, 3104100, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(38, 'g1', 'g1', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 1 (90 Gold)', 'null', 0, 0, 16356.75, 15198.75, 14837, 57900, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(39, 'g2', 'g2', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 2 (280 Gold)', 'null', 0, 0, 35934, 33390, 32595, 127200, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(40, 'g3', 'g3', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 4 (500 Gold)', 'null', 0, 0, 66331, 61635, 60168, 234800, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(41, 'g4', 'g4', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 6 (1050 Gold)', 'null', 0, 0, 132775, 123375, 120438, 470000, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(42, 'g5', 'g5', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 8 (2050 Gold)', 'null', 0, 0, 275109.8, 255633, 249547, 973840, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(43, 'g6', 'g6', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 16 (5650 Gold)', 'null', 0, 0, 660033, 613305, 598703, 2336400, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(44, 'g7', 'g7', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 19 (11500 Gold)', 'null', 0, 0, 1326687.8, 1232763, 1203412, 4696240, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(45, 'g8', 'g8', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 22 (23500 Gold)', 'null', 0, 0, 2654437.8, 2466513, 2407787, 9396240, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(46, 'ff20', 'ff20', 'FREE FIRE', 'Free Fire 20 Diamond', 'null', 0, 0, 3017.1, 2803.5, 2737, 10600, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 20 Diamond'),
(47, 'ff2000', 'ff2000', 'FREE FIRE', 'Free Fire 2000 Diamond', 'null', 0, 0, 268149, 249165, 243233, 948600, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 2000 Diamond'),
(48, 'ff7290', 'ff7290', 'FREE FIRE', 'Free Fire 7290 Diamond', 'null', 0, 0, 980752.99, 911319.15, 889621, 3471692, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 7290 Diamond'),
(49, 'ff3640', 'ff3640', 'FREE FIRE', 'Free Fire 3640 Diamond', 'null', 0, 0, 490514.92, 455788.2, 444936, 1736336, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 3640 Diamond'),
(50, 'ff2720', 'ff2720', 'FREE FIRE', 'Free Fire 2720 Diamond', 'null', 0, 0, 366210.4, 340284, 332182, 1296320, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 2720 Diamond'),
(51, 'ff2355', 'ff2355', 'FREE FIRE', 'Free Fire 2355 Diamond', 'null', 0, 0, 317100.6, 294651, 287636, 1122480, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 2355 Diamond'),
(52, 'sm1', 'sm1', 'Sausage Man', 'Sausage Man 60 Candies', 'null', 0, 0, 13401.8, 12453, 12157, 47440, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 60 Candies'),
(53, 'sm2', 'sm2', 'Sausage Man', 'Sausage Man 180 Candies', 'null', 0, 0, 43957, 40845, 39873, 155600, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 180 Candies'),
(54, 'sm3', 'sm3', 'Sausage Man', 'Sausage Man 316 Candies', 'null', 0, 0, 68167.25, 63341.25, 61833, 241300, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 316 Candies'),
(55, 'sm4', 'sm4', 'Sausage Man', 'Sausage Man 718 Candies', 'null', 0, 0, 136419.25, 126761.25, 123743, 482900, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 718 Candies'),
(56, 'sm5', 'sm5', 'Sausage Man', 'Sausage Man 1368 Candies', 'null', 0, 0, 271200, 252000, 246000, 960000, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 1368 Candies'),
(57, 'dana1', 'dana1', 'DANA', 'DANA 10.000', 'null', 0, 0, 11429.95, 10620.75, 10368, 40460, 0, 'Normal', 'DF', 'EMONEY', '-'),
(58, 'dana2', 'dana2', 'DANA', 'DANA 20.000', 'null', 0, 0, 22775.15, 21162.75, 20659, 80620, 0, 'Normal', 'DF', 'EMONEY', '-'),
(59, 'dana3', 'dana3', 'DANA', 'DANA 30.000', 'null', 0, 0, 33990.4, 31584, 30832, 120320, 0, 'Normal', 'DF', 'EMONEY', '-'),
(60, 'dana4', 'dana4', 'DANA', 'DANA 50.000', 'null', 0, 0, 56613, 52605, 51353, 200400, 0, 'Normal', 'DF', 'EMONEY', '-'),
(61, 'dana5', 'dana5', 'DANA', 'DANA 100.000', 'null', 0, 0, 113113, 105105, 102603, 400400, 0, 'Normal', 'DF', 'EMONEY', '-'),
(62, 'gp1', 'gp1', 'GO PAY', 'Go Pay 10.000', 'null', 0, 0, 11616.4, 10794, 10537, 41120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(63, 'gp2', 'gp2', 'GO PAY', 'Go Pay 20.000', 'null', 0, 0, 22724.3, 21115.5, 20613, 80440, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(64, 'gp3', 'gp3', 'GO PAY', 'Go Pay 50.000', 'null', 0, 0, 56641.25, 52631.25, 51378, 200500, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(65, 'gp4', 'gp4', 'GO PAY', 'Go Pay 70.000', 'null', 0, 0, 79241.25, 73631.25, 71878, 280500, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(66, 'gp5', 'gp5', 'GO PAY', 'Go Pay 100.000', 'null', 0, 0, 113141.25, 105131.25, 102628, 400500, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(67, 'sopay1', 'sopay1', 'SHOPEE PAY', 'SHOPEE PAY 10.000', 'null', 0, 0, 11390.4, 10584, 10332, 40320, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 10.000'),
(68, 'sopay2', 'sopay2', 'SHOPEE PAY', 'SHOPEE PAY 20.000', 'null', 0, 0, 22458.75, 20868.75, 20372, 79500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 20.000'),
(69, 'sopay3', 'sopay3', 'SHOPEE PAY', 'SHOPEE PAY 50.000', 'null', 0, 0, 56358.75, 52368.75, 51122, 199500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 50.000'),
(70, 'sopay4', 'sopay4', 'SHOPEE PAY', 'SHOPEE PAY 70.000', 'null', 0, 0, 78958.75, 73368.75, 71622, 279500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 70.000'),
(71, 'sopay5', 'sopay5', 'SHOPEE PAY', 'SHOPEE PAY 100.000', 'null', 0, 0, 112858.75, 104868.75, 102372, 399500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 100.000'),
(72, 'life1', 'life1', 'LifeAfter Credits', 'LifeAfter 65 Credits', 'null', 0, 0, 14475.3, 13450.5, 13130, 51240, 0, 'Normal', 'DF', 'VGAME', '-'),
(73, 'life2', 'life2', 'LifeAfter Credits', 'LifeAfter 330 Credits', 'null', 0, 0, 72433, 67305, 65703, 256400, 0, 'Normal', 'DF', 'VGAME', '-'),
(74, 'life3', 'life3', 'LifeAfter Credits', 'LifeAfter 558 Credits', 'null', 0, 0, 115825, 107625, 105063, 410000, 0, 'Normal', 'DF', 'VGAME', '-'),
(75, 'life4', 'life4', 'LifeAfter Credits', 'LifeAfter 1108 Credits', 'null', 0, 0, 217299, 201915, 197108, 769200, 0, 'Normal', 'DF', 'VGAME', '-'),
(76, 'life5', 'life5', 'LifeAfter Credits', 'LifeAfter 2268 Credits', 'null', 0, 0, 405105, 376425, 367463, 1434000, 0, 'Normal', 'DF', 'VGAME', '-'),
(77, 'life6', 'life6', 'LifeAfter Credits', 'LifeAfter 3468 Credits', 'null', 0, 0, 680486, 632310, 617255, 2408800, 0, 'Normal', 'DF', 'VGAME', '-'),
(78, 'life7', 'life7', 'LifeAfter Credits', 'LifeAfter 5768 Credits', 'null', 0, 0, 1130000, 1050000, 1025000, 4000000, 0, 'Normal', 'DF', 'VGAME', '-'),
(79, 'life8', 'life8', 'LifeAfter Credits', 'LifeAfter 7768 Credits', 'null', 0, 0, 1448660, 1346100, 1314050, 5128000, 0, 'Normal', 'DF', 'VGAME', '-'),
(94, 'ML2901', 'ML2901', 'MOBILE LEGEND', 'MOBILELEGEND - 2901 Diamond', '632b30b994974.png', 0, 0, 680757.2, 632562, 617501, 2409760, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(97, 'ML9288', 'ML9288', 'MOBILE LEGEND', 'MOBILELEGEND - 9288 Diamond', '632b30b994974.png', 0, 0, 2064566.5, 1918402.5, 1872726, 7308200, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(98, 'LM1', 'LM1', 'Lords Mobile', 'Lords Mobile 123 Diamonds', 'null', 0, 0, 18080, 16800, 16400, 64000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 123 Diamonds'),
(99, 'LM2', 'LM2', 'Lords Mobile', 'Lords Mobile 246 Diamonds', 'null', 0, 0, 36160, 33600, 32800, 128000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 246 Diamonds'),
(100, 'LM3', 'LM3', 'Lords Mobile', 'Lords Mobile 737 Diamonds', 'null', 0, 0, 106785, 99225, 96863, 378000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 737 Diamonds'),
(101, 'LM4', 'LM4', 'Lords Mobile', 'Lords Mobile 1228 Diamonds', 'null', 0, 0, 177410, 164850, 160925, 628000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 1228 Diamonds'),
(102, 'LM5', 'LM5', 'Lords Mobile', 'Lords Mobile 2455 Diamonds', 'null', 0, 0, 359340, 333900, 325950, 1272000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 2455 Diamonds'),
(103, 'cod1', 'cod1', 'Call of Duty MOBILE', 'Call of Duty Mobile 26 CP', 'null', 0, 0, 5085, 4725, 4613, 18000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 26CP'),
(104, 'cod2', 'cod2', 'Call of Duty MOBILE', 'Call of Duty Mobile 53 CP', 'null', 0, 0, 10170, 9450, 9225, 36000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 53CP'),
(105, 'cod3', 'cod3', 'Call of Duty MOBILE', 'Call of Duty Mobile 106 CP', 'null', 0, 0, 20340, 18900, 18450, 72000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 106CP'),
(106, 'cod4', 'cod4', 'Call of Duty MOBILE', 'Call of Duty Mobile 264 CP', 'null', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 264CP'),
(107, 'cod5', 'cod5', 'Call of Duty MOBILE', 'Call of Duty Mobile 528 CP', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 528CP'),
(108, 'cod6', 'cod6', 'Call of Duty MOBILE', 'Call of Duty Mobile 1056 CP', 'null', 0, 0, 203400, 189000, 184500, 720000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 1056CP'),
(109, 'cod7', 'cod7', 'Call of Duty MOBILE', 'Call of Duty Mobile 1584 CP', 'null', 0, 0, 320835.25, 298121.25, 291023, 1135700, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 1584'),
(110, 'cod8', 'cod8', 'Call of Duty MOBILE', 'Call of Duty Mobile 2640 CP', 'null', 0, 0, 508500, 472500, 461250, 1800000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 2640CP'),
(111, 'pb1', 'pb1', 'POINT BLANK', '1200 PB Cash', 'null', 0, 0, 10113.5, 9397.5, 9174, 35800, 0, 'Normal', 'DF', 'VGAME', '1200 Point Blank Cash'),
(112, 'pb2', 'pb2', 'POINT BLANK', '2400 PB Cash', 'null', 0, 0, 20227, 18795, 18348, 71600, 0, 'Normal', 'DF', 'VGAME', '2400 PB Cash'),
(113, 'pb3', 'pb3', 'POINT BLANK', '6000 PB Cash', 'null', 0, 0, 50567.5, 46987.5, 45869, 179000, 0, 'Normal', 'DF', 'VGAME', '6000 PB Cash'),
(114, 'pb4', 'pb4', 'POINT BLANK', '12000 PB Cash', 'null', 0, 0, 101135, 93975, 91738, 358000, 0, 'Normal', 'DF', 'VGAME', '12000 PB Cash'),
(115, 'pln1', 'pln1', 'PLN', 'PLN 5.000', 'null', 0, 0, 6469.25, 6011.25, 5868, 22900, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(116, 'pln2', 'pln2', 'PLN', 'PLN 10.000', 'null', 0, 0, 12119.25, 11261.25, 10993, 42900, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(117, 'pln3', 'pln3', 'PLN', 'PLN 15.000', 'null', 0, 0, 17769.25, 16511.25, 16118, 62900, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(118, 'pln4', 'pln4', 'PLN', 'PLN 20.000', 'null', 0, 0, 22600, 21000, 20500, 80000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(119, 'pln5', 'pln5', 'PLN', 'PLN 50.000', 'null', 0, 0, 56500, 52500, 51250, 200000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(120, 'pln6', 'pln6', 'PLN', 'PLN 100.000', 'null', 0, 0, 113000, 105000, 102500, 400000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(121, 'pln7', 'pln7', 'PLN', 'PLN 200.000', 'null', 0, 0, 226000, 210000, 205000, 800000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(122, 'pln8', 'pln8', 'PLN', 'PLN 500.000', 'null', 0, 0, 565000, 525000, 512500, 2000000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(123, 'pln9', 'pln9', 'PLN', 'PLN 1.000.000', 'null', 0, 0, 1130000, 1050000, 1025000, 4000000, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(125, 'pubg4', 'pubg4', 'PUBG MOBILE', 'PUBG MOBILE 50 UC', 'null', 0, 0, 9322.5, 8662.5, 8456, 33000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 50 UC'),
(126, 'pubg5', 'pubg5', 'PUBG MOBILE', 'PUBG MOBILE 70 UC', 'null', 0, 0, 14464, 13440, 13120, 51200, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 70 UC'),
(127, 'pubg6', 'pubg6', 'PUBG MOBILE', 'PUBG MOBILE 100 UC', 'null', 0, 0, 18645, 17325, 16913, 66000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 100 UC'),
(128, 'pubg7', 'pubg7', 'PUBG MOBILE', 'PUBG MOBILE 125 UC', 'null', 0, 0, 23165, 21525, 21013, 82000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 125 UC'),
(129, 'pubg8', 'pubg8', 'PUBG MOBILE', 'PUBG MOBILE 150 UC', 'null', 0, 0, 28758.5, 26722.5, 26086, 101800, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 150 UC'),
(130, 'pubg9', 'pubg9', 'PUBG MOBILE', 'PUBG MOBILE 210 UC', 'null', 0, 0, 38395.14, 35676.9, 34827, 135912, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 210 UC'),
(131, 'pubg10', 'pubg10', 'PUBG MOBILE', 'PUBG MOBILE 250 UC', 'null', 0, 0, 45200, 42000, 41000, 160000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 250 UC'),
(132, 'pubg11', 'pubg11', 'PUBG MOBILE', 'PUBG MOBILE 500 UC', 'null', 0, 0, 90400, 84000, 82000, 320000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 500 UC'),
(133, 'pubg12', 'pubg12', 'PUBG MOBILE', 'PUBG MOBILE 700 UC', 'null', 0, 0, 135842.95, 126225.75, 123220, 480860, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 700 UC'),
(135, 'pubg14', 'pubg14', 'PUBG MOBILE', 'PUBG MOBILE 1000 UC', 'null', 0, 0, 186450, 173250, 169125, 660000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 1000 UC'),
(136, 'pubg15', 'pubg15', 'PUBG MOBILE', 'PUBG MOBILE 1250 UC', 'null', 0, 0, 240068.5, 223072.5, 217761, 849800, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 1250 UC'),
(137, 'pubg16', 'pubg16', 'PUBG MOBILE', 'PUBG MOBILE 1750 UC', 'null', 0, 0, 339565, 315525, 308013, 1202000, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 1750 UC'),
(138, 'pubg17', 'pubg17', 'PUBG MOBILE', 'PUBG MOBILE 2500 UC', 'null', 0, 0, 480193.5, 446197.5, 435574, 1699800, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 2500 UC'),
(139, 'pubg18', 'pubg18', 'PUBG MOBILE', 'PUBG MOBILE 3500 UC', 'null', 0, 0, 630596.5, 585952.5, 572001, 2232200, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 3500 UC'),
(140, 'pubg1', 'pubg1', 'PUBG MOBILE', 'Pubg Royale Pass', 'null', 0, 0, 163883.9, 152281.5, 148656, 580120, 0, 'Normal', 'DF', 'VGAME', 'Kartu Upgrade Royal Pass + Bonus'),
(141, 'pubg2', 'pubg2', 'PUBG MOBILE', 'Pubg Elite Pass Plus', 'null', 0, 0, 392878.4, 365064, 356372, 1390720, 0, 'Normal', 'DF', 'VGAME', 'Kartu Upgrade Elite Pass Plus + Bonus'),
(142, 'aov1', 'aov1', 'ARENA OF VALOR', 'AOV 40 Vouchers', 'null', 0, 0, 10288.65, 9560.25, 9333, 36420, 0, 'Normal', 'DF', 'VGAME', 'AOV 40 Vouchers'),
(143, 'aov2', 'aov2', 'ARENA OF VALOR', 'AOV 90 Vouchers', 'null', 0, 0, 20464.3, 19015.5, 18563, 72440, 0, 'Normal', 'DF', 'VGAME', 'AOV 90 Vouchers'),
(144, 'aov3', 'aov3', 'ARENA OF VALOR', 'AOV 230 Vouchers', 'null', 0, 0, 51104.25, 47486.25, 46356, 180900, 0, 'Normal', 'DF', 'VGAME', 'AOV 230 Vouchers'),
(145, 'aov4', 'aov4', 'ARENA OF VALOR', 'AOV 470 Vouchers', 'null', 0, 0, 101954.25, 94736.25, 92481, 360900, 0, 'Normal', 'DF', 'VGAME', 'AOV 470 Vouchers'),
(146, 'aov5', 'aov5', 'ARENA OF VALOR', 'AOV 950 Vouchers', 'null', 0, 0, 203852, 189420, 184910, 721600, 0, 'Normal', 'DF', 'VGAME', 'AOV 950 Vouchers'),
(147, 'aov6', 'aov6', 'ARENA OF VALOR', 'AOV 1430 Vouchers', 'null', 0, 0, 306230, 284550, 277775, 1084000, 0, 'Normal', 'DF', 'VGAME', 'AOV 1430 Vouchers'),
(149, 'aov8', 'aov8', 'ARENA OF VALOR', 'AOV 4800 Vouchers', 'null', 0, 0, 1039571.75, 965973.75, 942974, 3679900, 0, 'Normal', 'DF', 'VGAME', 'AOV 4800 Vouchers'),
(150, 'tof1', 'tof1', 'Tower of Fantasy', 'Tower of Fantasy 60 Tanium Southeast Asia', 'null', 0, 0, 12858.27, 11947.95, 11663, 45516, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(151, 'tof2', 'tof2', 'Tower of Fantasy', 'Tower of Fantasy 300 Tanium + 20 Dark Crystal Southeast Asia', 'null', 0, 0, 65751.31, 61096.35, 59642, 232748, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(152, 'tof3', 'tof3', 'Tower of Fantasy', 'Tower of Fantasy 980 Tanium + 110 Dark Crystal Southeast Asia', 'null', 0, 0, 198001.99, 183984.15, 179604, 700892, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(153, 'tof4', 'tof4', 'Tower of Fantasy', 'Tower of Fantasy 1980 Tanium + 270 Dark Crystal Southeast Asia', 'null', 0, 0, 396319.25, 368261.25, 359493, 1402900, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(154, 'to6', 'to6', 'Tower of Fantasy', 'Tower of Fantasy 3280 Tanium + 530 Dark Crystal Southeast Asia', 'null', 0, 0, 673934.26, 626222.1, 611312, 2385608, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(155, 'tof5', 'tof5', 'Tower of Fantasy', 'Tower of Fantasy 6480 Tanium + 1300 Dark Crystal Southeast Asia', 'null', 0, 0, 1302912.6, 1210671, 1181846, 4612080, 0, 'Normal', 'DF', 'VGAME', 'masukkan nomor tujuan dengan format [userid][server], contoh nya jika userid Anda 123456789 dan server Anda Animus, maka tujuan diisi dengan 123456789Animus'),
(158, 'GPC20', 'GPC20', 'GO PAY', 'Go Pay 20.000', 'null', 0, 0, 22916.4, 21294, 20787, 81120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(159, 'GPC40', 'GPC40', 'GO PAY', 'Go Pay 40.000', 'null', 0, 0, 45516.4, 42294, 41287, 161120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(160, 'GPC50', 'GPC50', 'GO PAY', 'Go Pay 50.000', 'null', 0, 0, 56833.35, 52809.75, 51552, 201180, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(161, 'GPC25', 'GPC25', 'GO PAY', 'Go Pay 25.000', 'null', 0, 0, 28566.4, 26544, 25912, 101120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(162, 'GPC30', 'GPC30', 'GO PAY', 'Go Pay 30.000', 'null', 0, 0, 34216.4, 31794, 31037, 121120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(163, 'GPC35', 'GPC35', 'GO PAY', 'Go Pay 35.000', 'null', 0, 0, 39900.3, 37075.5, 36193, 141240, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(164, 'GPC45', 'GPC45', 'GO PAY', 'Go Pay 45.000', 'null', 0, 0, 51200.3, 47575.5, 46443, 181240, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(165, 'GPC55', 'GPC55', 'GO PAY', 'Go Pay 55.000', 'null', 0, 0, 62500.3, 58075.5, 56693, 221240, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(166, 'GPC60', 'GPC60', 'GO PAY', 'Go Pay 60.000', 'null', 0, 0, 68133.35, 63309.75, 61802, 241180, 0, 'Normal', 'DF', 'EMONEY', 'Masukkan no HP'),
(167, 'GPC15', 'GPC15', 'GO PAY', 'Go Pay 15.000', 'null', 0, 0, 17266.4, 16044, 15662, 61120, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(170, 'TSEL20', 'TSEL20', 'TELKOMSEL', 'Telkomsel 20.000', 'null', 0, 0, 19775, 18375, 17938, 70000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 20.000'),
(171, 'TSEL25', 'TSEL25', 'TELKOMSEL', 'Telkomsel 25.000', 'null', 0, 0, 28153.95, 26160.75, 25538, 99660, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 25.000'),
(174, 'TSEL95', 'TSEL95', 'TELKOMSEL', 'Telkomsel 95.000', 'null', 0, 0, 106474.25, 98936.25, 96581, 376900, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 95.000'),
(175, 'TSEL35', 'TSEL35', 'TELKOMSEL', 'Telkomsel 35.000', 'null', 0, 0, 39403.1, 36613.5, 35742, 139480, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 35.000'),
(177, 'TSEL45', 'TSEL45', 'TELKOMSEL', 'Telkomsel 45.000', 'null', 0, 0, 50708.75, 47118.75, 45997, 179500, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 45.000'),
(178, 'TSEL55', 'TSEL55', 'TELKOMSEL', 'Telkomsel 55.000', 'null', 0, 0, 61698, 57330, 55965, 218400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 55.000'),
(179, 'TSEL60', 'TSEL60', 'TELKOMSEL', 'Telkomsel 60.000', 'null', 0, 0, 67336.7, 62569.5, 61080, 238360, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 60.000'),
(180, 'TSEL65', 'TSEL65', 'TELKOMSEL', 'Telkomsel 65.000', 'null', 0, 0, 73054.5, 67882.5, 66266, 258600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 65.000'),
(181, 'TSEL70', 'TSEL70', 'TELKOMSEL', 'Telkomsel 70.000', 'null', 0, 0, 78506.75, 72948.75, 71212, 277900, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 70.000'),
(182, 'TSEL80', 'TSEL80', 'TELKOMSEL', 'Telkomsel 80.000', 'null', 0, 0, 89722, 83370, 81385, 317600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 80.000'),
(183, 'TSEL75', 'TSEL75', 'TELKOMSEL', 'Telkomsel 75.000', 'null', 0, 0, 83281, 77385, 75543, 294800, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 75.000'),
(184, 'TSEL85', 'TSEL85', 'TELKOMSEL', 'Telkomsel 85.000', 'null', 0, 0, 95394.6, 88641, 86531, 337680, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 85.000'),
(185, 'TSEL90', 'TSEL90', 'TELKOMSEL', 'Telkomsel 90.000', 'null', 0, 0, 100909, 93765, 91533, 357200, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 90.000'),
(189, 'MLBBST', 'MLBBST', 'MOBILE LEGEND', 'MOBILELEGEND - 4 Diamond + Starlight Member', 'null', 0, 0, 161731.25, 150281.25, 146703, 572500, 0, 'Normal', 'DF', 'VGAME', 'MOBILELEGEND - 4 Diamond + Starlight Member'),
(190, 'MLBB5', 'MLBB5', 'MOBILE LEGEND', 'MOBILELEGEND - 5 Diamond', '632b304460d78.png', 0, 0, 1693.87, 1573.95, 1536, 5996, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(191, 'MLBB12', 'MLBB12', 'MOBILE LEGEND', 'MOBILELEGEND - 12 Diamond', '632b304460d78.png', 0, 0, 3734.65, 3470.25, 3388, 13220, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(193, 'MLBB15', 'MLBB15', 'MOBILE LEGEND', 'MOBILELEGEND - 15 Diamond', '632b304460d78.png', 0, 0, 5593.5, 5197.5, 5074, 19800, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(194, 'MLBB28', 'MLBB28', 'MOBILE LEGEND', 'MOBILELEGEND - 28 Diamond', '632b304460d78.png', 0, 0, 7684, 7140, 6970, 27200, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(195, 'MLBB33', 'MLBB33', 'MOBILE LEGEND', 'MOBILELEGEND - 33 Diamond', '632b304460d78.png', 0, 0, 11164.4, 10374, 10127, 39520, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(196, 'MLBB42', 'MLBB42', 'MOBILE LEGEND', 'MOBILELEGEND - 42 Diamond', '632b304460d78.png', 0, 0, 11469.5, 10657.5, 10404, 40600, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(197, 'MLBB44', 'MLBB44', 'MOBILE LEGEND', 'MOBILELEGEND - 44 Diamond', '632b304460d78.png', 0, 0, 14407.5, 13387.5, 13069, 51000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(198, 'MLBB56', 'MLBB56', 'MOBILE LEGEND', 'MOBILELEGEND - 56 Diamond', '632b304460d78.png', 0, 0, 15311.5, 14227.5, 13889, 54200, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(199, 'MLBB84', 'MLBB84', 'MOBILE LEGEND', 'MOBILELEGEND - 84 Diamond', '632b304460d78.png', 0, 0, 22430.5, 20842.5, 20346, 79400, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(200, 'MLBB112', 'MLBB112', 'MOBILE LEGEND', 'MOBILELEGEND - 112 Diamond', '632b30544b0ef.png', 0, 0, 29899.8, 27783, 27122, 105840, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(201, 'MLBB70', 'MLBB70', 'MOBILE LEGEND', 'MOBILELEGEND - 70 Diamond', '632b304460d78.png', 0, 0, 17814.45, 16553.25, 16159, 63060, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(202, 'MLBB141', 'MLBB141', 'MOBILE LEGEND', 'MOBILELEGEND - 141 Diamond', '632b30544b0ef.png', 0, 0, 40115, 37275, 36388, 142000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(204, 'MLBB240', 'MLBB240', 'MOBILE LEGEND', 'MOBILELEGEND - 240 Diamond', '632b30676d92e.png', 0, 0, 66698.25, 61976.25, 60501, 236100, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(205, 'MLBB257', 'MLBB257', 'MOBILE LEGEND', 'MOBILELEGEND - 257 Diamond', '632b30676d92e.png', 0, 0, 63022.36, 58560.6, 57166, 223088, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(206, 'MLBB350', 'MLBB350', 'MOBILE LEGEND', 'MOBILELEGEND - 350 Diamond', '632b30676d92e.png', 0, 0, 94920, 88200, 86100, 336000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(207, 'MLBB514', 'MLBB514', 'MOBILE LEGEND', 'MOBILELEGEND - 514 Diamond', '632b30676d92e.png', 0, 0, 127771.36, 118725.6, 115899, 452288, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(208, 'MLBB716', 'MLBB716', 'MOBILE LEGEND', 'MOBILELEGEND - 716 Diamond', '632b30a4c4d29.png', 0, 0, 178156.93, 165544.05, 161603, 630644, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(209, 'MLBB1159', 'MLBB1159', 'MOBILE LEGEND', 'MOBILELEGEND - 1159 Diamond', '632b30b994974.png', 0, 0, 314733.25, 292451.25, 285488, 1114100, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(211, 'MLBBST2', 'MLBBST2', 'MOBILE LEGEND', 'MOBILELEGEND Startlight Member Plus', 'null', 0, 0, 340130, 316050, 308525, 1204000, 0, 'Normal', 'DF', 'VGAME', '-'),
(213, 'ISAT10', 'ISAT10', 'INDOSAT', 'Indosat 10.000', 'null', 0, 0, 11249.15, 10452.75, 10204, 39820, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 10.000'),
(214, 'ISAT20', 'ISAT20', 'INDOSAT', 'Indosat 20.000', 'null', 0, 0, 20227, 18795, 18348, 71600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 20.000'),
(215, 'ISAT50', 'ISAT50', 'INDOSAT', 'Indosat 50.000', 'null', 0, 0, 55624.25, 51686.25, 50456, 196900, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 50.000'),
(217, 'AX10', 'AX10', 'AXIS', 'Axis 10.000', 'null', 0, 0, 11509.05, 10694.25, 10440, 40740, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Axis Rp 10.000'),
(220, 'AX50', 'AX50', 'AXIS', 'Axis 50.000', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Axis Rp 50.000'),
(223, 'SMART20', 'SMART20', 'SMARTFREN', 'Smartfren 20.000', 'null', 0, 0, 21905.05, 20354.25, 19870, 77540, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 20.000'),
(225, 'SMART100', 'SMART100', 'SMARTFREN', 'Smartfren 100.000', 'null', 0, 0, 110316.25, 102506.25, 100066, 390500, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 100.000'),
(227, 'TRI50', 'TRI50', 'TRI', 'Three 50.000', 'null', 0, 0, 55285.25, 51371.25, 50148, 195700, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 50.000'),
(230, 'XL10', 'XL10', 'XL', 'Xl 10.000', 'null', 0, 0, 11418.65, 10610.25, 10358, 40420, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 10.000'),
(233, 'BYU10', 'BYU10', 'by.U', 'by.U 10.000', 'null', 0, 0, 11505.66, 10691.1, 10437, 40728, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 10.000'),
(234, 'BYU50', 'BYU50', 'by.U', 'by.U 50.000', 'null', 0, 0, 56415.25, 52421.25, 51173, 199700, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 50.000'),
(235, 'BYU20', 'BYU20', 'by.U', 'by.U 20.000', 'null', 0, 0, 22583.05, 20984.25, 20485, 79940, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 20.000'),
(236, 'BYU100', 'BYU100', 'by.U', 'by.U 100.000', 'null', 0, 0, 112745.75, 104763.75, 102269, 399100, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 100.000'),
(237, 'GS33', 'GS33', 'GARENA', 'Garena 330 Shell', 'null', 0, 0, 98310, 91350, 89175, 348000, 0, 'Normal', 'DF', 'VGAME', 'Tujuan = ID garena'),
(238, 'Gs165', 'Gs165', 'GARENA', 'Garena 165 Shell', 'null', 0, 0, 52008.25, 48326.25, 47176, 184100, 0, 'Normal', 'DF', 'VGAME', 'Tujuan = ID garena'),
(239, 'GS66', 'GS66', 'GARENA', 'Garena 66 Shell', 'null', 0, 0, 20831.55, 19356.75, 18896, 73740, 0, 'Normal', 'DF', 'VGAME', 'Tujuan = ID garena'),
(240, 'GS330', 'GS330', 'GARENA', 'Garena 33 Shell', 'null', 0, 0, 10627.65, 9875.25, 9640, 37620, 0, 'Normal', 'DF', 'VGAME', 'Tujuan = ID garena'),
(241, 'TSELTF50', 'TSELTF50', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 50.000', 'null', 0, 0, 52793.6, 49056, 47888, 186880, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 50.000 ( Tidak menambah masa aktif)'),
(243, 'TSELTF1JT', 'TSELTF1JT', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 1.000.000', 'null', 0, 0, 1005000.53, 933850.05, 911616, 3557524, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 1.000.000 ( Tidak menambah masa aktif)'),
(244, 'MET10', 'MET10', 'MANDIRI E-TOLL', 'Mandiri E-Toll 10.000', 'null', 0, 0, 12096.65, 11240.25, 10973, 42820, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(245, 'MET20', 'MET20', 'MANDIRI E-TOLL', 'Mandiri E-Toll 20.000', 'null', 0, 0, 22893.8, 21273, 20767, 81040, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(246, 'MET25', 'MET25', 'MANDIRI E-TOLL', 'Mandiri E-Toll 25.000', 'null', 0, 0, 28543.8, 26523, 25892, 101040, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(247, 'MET50', 'MET50', 'MANDIRI E-TOLL', 'Mandiri E-Toll 50.000', 'null', 0, 0, 56912.45, 52883.25, 51624, 201460, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(248, 'MET100', 'MET100', 'MANDIRI E-TOLL', 'Mandiri E-Toll 100.000', 'null', 0, 0, 113412.45, 105383.25, 102874, 401460, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(249, 'OVO20', 'OVO20', 'OVO', 'OVO 20.000', 'null', 0, 0, 21470, 19950, 19475, 76000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 20.000'),
(250, 'OVO30', 'OVO30', 'OVO', 'OVO 30.000', 'null', 0, 0, 32770, 30450, 29725, 116000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 30.000'),
(251, 'OVO50', 'OVO50', 'OVO', 'OVO 50.000', 'null', 0, 0, 55370, 51450, 50225, 196000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 50.000'),
(252, 'DANA20', 'DANA20', 'DANA', 'DANA 20.000', 'null', 0, 0, 22837.3, 21220.5, 20715, 80840, 0, 'Normal', 'DF', 'EMONEY', '-'),
(254, 'DANA50', 'DANA50', 'DANA', 'DANA 50.000', 'null', 0, 0, 56607.35, 52599.75, 51347, 200380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(255, 'DANA100', 'DANA100', 'DANA', 'DANA 100.000', 'null', 0, 0, 113107.35, 105099.75, 102597, 400380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(256, 'LINKAJA20', 'LINKAJA20', 'LinkAja', 'LinkAja Rp 20.000', 'null', 0, 0, 23786.5, 22102.5, 21576, 84200, 0, 'Normal', 'DF', 'EMONEY', '-'),
(257, 'LINKAJA100', 'LINKAJA100', 'LinkAja', 'LinkAja Rp 100.000', 'null', 0, 0, 113118.65, 105110.25, 102608, 400420, 0, 'Normal', 'DF', 'EMONEY', '-'),
(258, 'TPB10', 'TPB10', 'TAPCASH BNI', 'Tapcash BNI 10.000', 'null', 0, 0, 12486.5, 11602.5, 11326, 44200, 0, 'Normal', 'DF', 'EMONEY', 'Tapcash BNI 10.000. Wajib update saldo setelah pengisian sukses.'),
(259, 'TPB50', 'TPB50', 'TAPCASH BNI', 'Tapcash BNI 50.000', 'null', 0, 0, 57686.5, 53602.5, 52326, 204200, 0, 'Normal', 'DF', 'EMONEY', 'Tapcash BNI 50.000. Wajib update saldo setelah pengisian sukses.'),
(260, 'TPB100', 'TPB100', 'TAPCASH BNI', 'Tapcash BNI 100.000', 'null', 0, 0, 114271.25, 106181.25, 103653, 404500, 0, 'Normal', 'DF', 'EMONEY', 'Tapcash BNI 100.000. Wajib update saldo setelah pengisian sukses.'),
(262, 'BRIZI400', 'BRIZI400', 'BRI BRIZZI', 'BRIZZI 400.000', 'null', 0, 0, 452423.75, 420393.75, 410384, 1601500, 0, 'Normal', 'DF', 'EMONEY', 'Saldo BRIZZI 400.000. Wajib update saldo setelah pengisian sukses.'),
(263, 'BRIZI150', 'BRIZI150', 'BRI BRIZZI', 'BRIZZI 150.000', 'null', 0, 0, 169923.75, 157893.75, 154134, 601500, 0, 'Normal', 'DF', 'EMONEY', 'Saldo BRIZZI 150.000. Wajib update saldo setelah pengisian sukses.'),
(265, 'TPLN20', 'TPLN20', 'PLN', 'PLN 20.000', 'null', 0, 0, 22374, 20790, 20295, 79200, 0, 'Normal', 'DF', 'PLN', 'masukkan nomor meter/id pelanggan'),
(269, 'TSEL1', 'TSEL1', 'TELKOMSEL', 'Telkomsel 1.000', 'null', 0, 0, 2090.5, 1942.5, 1896, 7400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 1.000'),
(270, 'TSEL2', 'TSEL2', 'TELKOMSEL', 'Telkomsel 2.000', 'null', 0, 0, 2373, 2205, 2153, 8400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 2.000'),
(271, 'TSEL5', 'TSEL5', 'TELKOMSEL', 'Telkomsel 5.000', 'null', 0, 0, 4859, 4515, 4408, 17200, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 5.000'),
(272, 'TSEL3', 'TSEL3', 'TELKOMSEL', 'Telkomsel 3.000', 'null', 0, 0, 3785.5, 3517.5, 3434, 13400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 3.000'),
(273, 'TSEL4', 'TSEL4', 'TELKOMSEL', 'Telkomsel 4.000', 'null', 0, 0, 5373.15, 4992.75, 4874, 19020, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 4.000'),
(274, 'TSELTF20', 'TSELTF20', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 20.000', 'null', 0, 0, 22792.1, 21178.5, 20674, 80680, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 20.000 ( Tidak menambah masa aktif)'),
(275, 'TSELTF25', 'TSELTF25', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 25.000', 'null', 0, 0, 27512.11, 25564.35, 24956, 97388, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 25.000 ( Tidak menambah masa aktif)'),
(276, 'TSELTF30', 'TSELTF30', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 30.000', 'null', 0, 0, 32469.42, 30170.7, 29452, 114936, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 30.000 ( Tidak menambah masa aktif)'),
(280, 'TSELTF500', 'TSELTF500', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 500.000', 'null', 0, 0, 523190, 486150, 474575, 1852000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 500.000 ( Tidak menambah masa aktif)'),
(281, 'TSELTF400', 'TSELTF400', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 400.000', 'null', 0, 0, 418100, 388500, 379250, 1480000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 400.000 ( Tidak menambah masa aktif)'),
(282, 'TSELTF300', 'TSELTF300', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 300.000', 'null', 0, 0, 309184.95, 287295.75, 280455, 1094460, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 300.000 ( Tidak menambah masa aktif)'),
(283, 'TSELTF200', 'TSELTF200', 'TELKOMSEL', 'Telkomsel Pulsa Transfer 200.000', 'null', 0, 0, 214480.78, 199296.3, 194551, 759224, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 200.000 ( Tidak menambah masa aktif)'),
(284, 'ISAT5', 'ISAT5', 'INDOSAT', 'Indosat 5.000', 'null', 0, 0, 5599.15, 5202.75, 5079, 19820, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 5.000'),
(285, 'ISAT15', 'ISAT15', 'INDOSAT', 'Indosat 15.000', 'null', 0, 0, 16531.9, 15361.5, 14996, 58520, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 15.000'),
(286, 'ISAT30', 'ISAT30', 'INDOSAT', 'Indosat 30.000', 'null', 0, 0, 33419.75, 31053.75, 30314, 118300, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 30.000'),
(287, 'ISAT40', 'ISAT40', 'INDOSAT', 'Indosat 40.000', 'null', 0, 0, 43918.58, 40809.3, 39838, 155464, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 40.000'),
(289, 'ISAT70', 'ISAT70', 'INDOSAT', 'Indosat 70.000', 'null', 0, 0, 76811.75, 71373.75, 69674, 271900, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 70.000'),
(290, 'ISAT90', 'ISAT90', 'INDOSAT', 'Indosat 90.000', 'null', 0, 0, 98213.95, 91260.75, 89088, 347660, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 90.000'),
(291, 'ISAT80', 'ISAT80', 'INDOSAT', 'Indosat 80.000', 'null', 0, 0, 86916.21, 80762.85, 78840, 307668, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 80.000'),
(292, 'ISATTF200', 'ISATTF200', 'INDOSAT', 'Indosat Pulsa Transfer 200.000', 'null', 0, 0, 212468.25, 197426.25, 192726, 752100, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Transfer 200.000 + Masa Aktif 45 Hari'),
(293, 'ISATTF100', 'ISATTF100', 'INDOSAT', 'Indosat Pulsa Transfer 100.000', 'null', 0, 0, 107180.5, 99592.5, 97221, 379400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Transfer 100.000 + Masa Aktif 30 Hari'),
(294, 'ISATTF150', 'ISATTF150', 'INDOSAT', 'Indosat Pulsa Transfer 150.000', 'null', 0, 0, 163569.76, 151989.6, 148371, 579008, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Transfer 150.000 + Masa Aktif 30 Hari'),
(295, 'ISATTF90', 'ISATTF90', 'INDOSAT', 'Indosat Pulsa Transfer 90.000', 'null', 0, 0, 96050, 89250, 87125, 340000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Transfer 90.000 + Masa Aktif 22 Hari'),
(296, 'ISATTF80', 'ISATTF80', 'INDOSAT', 'Indosat Pulsa Transfer 80.000', 'null', 0, 0, 85541, 79485, 77593, 302800, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Transfer 80.000 + Masa Aktif 22 Hari'),
(301, 'AX15', 'AX15', 'AXIS', 'Axis 15.000', 'null', 0, 0, 16339.8, 15183, 14822, 57840, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Axis Rp 15.000'),
(302, 'XPT200', 'XPT200', 'AXIS', 'Axis Pulsa Transfer 200.000', 'null', 0, 0, 205191.05, 190664.25, 186125, 726340, 0, 'Normal', 'DF', 'PULSA', '-'),
(303, 'XPT150', 'XPT150', 'AXIS', 'Axis Pulsa Transfer 150.000', 'null', 0, 0, 156911.8, 145803, 142332, 555440, 0, 'Normal', 'DF', 'PULSA', '-'),
(304, 'XPT120', 'XPT120', 'AXIS', 'Axis Pulsa Transfer 120.000', 'null', 0, 0, 126108, 117180, 114390, 446400, 0, 'Normal', 'DF', 'PULSA', '-'),
(305, 'XPT115', 'XPT115', 'AXIS', 'Axis Pulsa Transfer 115.000', 'null', 0, 0, 120350.65, 111830.25, 109168, 426020, 0, 'Normal', 'DF', 'PULSA', '-'),
(306, 'XPT110', 'XPT110', 'AXIS', 'Axis Pulsa Transfer 110.000', 'null', 0, 0, 115938, 107730, 105165, 410400, 0, 'Normal', 'DF', 'PULSA', '-'),
(309, 'SMART15', 'SMART15', 'SMARTFREN', 'Smartfren 15.000', 'null', 0, 0, 16563.54, 15390.9, 15024, 58632, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 15.000'),
(310, 'SMART25', 'SMART25', 'SMARTFREN', 'Smartfren 25.000', 'null', 0, 0, 28007.05, 26024.25, 25405, 99140, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 25.000'),
(311, 'SMART30', 'SMART30', 'SMARTFREN', 'Smartfren 30.000', 'null', 0, 0, 33617.5, 31237.5, 30494, 119000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 30.000'),
(312, 'SMART35', 'SMART35', 'SMARTFREN', 'Smartfren 35.000', 'null', 0, 0, 38649.39, 35913.15, 35058, 136812, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 35.000'),
(313, 'SMART40', 'SMART40', 'SMARTFREN', 'Smartfren 40.000', 'null', 0, 0, 44578.5, 41422.5, 40436, 157800, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 40.000'),
(315, 'SMART70', 'SMART70', 'SMARTFREN', 'Smartfren 70.000', 'null', 0, 0, 77269.4, 71799, 70090, 273520, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 70.000'),
(316, 'SMART80', 'SMART80', 'SMARTFREN', 'Smartfren 80.000', 'null', 0, 0, 88303.85, 82052.25, 80099, 312580, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 80.000'),
(317, 'SMART90', 'SMART90', 'SMARTFREN', 'Smartfren 90.000', 'null', 0, 0, 99338.3, 92305.5, 90108, 351640, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Smart Rp 90.000'),
(318, 'TRI1', 'TRI1', 'TRI', 'Three 1.000', 'null', 0, 0, 1519.85, 1412.25, 1379, 5380, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 1.000'),
(321, 'TRI4', 'TRI4', 'TRI', 'Three 4.000', 'null', 0, 0, 5043.19, 4686.15, 4575, 17852, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 4.000'),
(322, 'TRI5', 'TRI5', 'TRI', 'Three 5.000', 'null', 0, 0, 6215, 5775, 5638, 22000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 5.000'),
(323, 'TRI20', 'TRI20', 'TRI', 'Three 20.000', 'null', 0, 0, 21916.35, 20364.75, 19880, 77580, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 20.000'),
(324, 'TRI30', 'TRI30', 'TRI', 'Three 30.000', 'null', 0, 0, 33278.5, 30922.5, 30186, 117800, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 30.000'),
(325, 'TRI75', 'TRI75', 'TRI', 'Three 75.000', 'null', 0, 0, 80004, 74340, 72570, 283200, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 75.000'),
(326, 'TRI80', 'TRI80', 'TRI', 'Three 80.000', 'null', 0, 0, 87123, 80955, 79028, 308400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Three Rp 80.000'),
(327, 'TRITF200', 'TRITF200', 'TRI', 'Three Pulsa Transfer 200.000', 'null', 0, 0, 213226.48, 198130.8, 193413, 754784, 0, 'Normal', 'DF', 'PULSA', '-'),
(328, 'TRITF125', 'TRITF125', 'TRI', 'Three Pulsa Transfer 125.000', 'null', 0, 0, 135978.55, 126351.75, 123343, 481340, 0, 'Normal', 'DF', 'PULSA', '-'),
(329, 'TRITF117', 'TRITF117', 'TRI', 'Three Pulsa Transfer 117.000', 'null', 0, 0, 125500.06, 116615.1, 113839, 444248, 0, 'Normal', 'DF', 'PULSA', '-'),
(331, 'TRITF100', 'TRITF100', 'TRI', 'Three Pulsa Transfer 100.000', 'null', 0, 0, 108028, 100380, 97990, 382400, 0, 'Normal', 'DF', 'PULSA', '-'),
(336, 'XL5', 'XL5', 'XL', 'Xl 5.000', 'null', 0, 0, 5768.65, 5360.25, 5233, 20420, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 5.000'),
(337, 'XLTF500', 'XLTF500', 'XL', 'Xl Pulsa Transfer 500.000', 'null', 0, 0, 516054.05, 479519.25, 468102, 1826740, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 500.000 ( Tidak menambah masa aktif)'),
(338, 'XLTF250', 'XLTF250', 'XL', 'Xl Pulsa Transfer 250.000', 'null', 0, 0, 263403, 244755, 238928, 932400, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 250.000 ( Tidak menambah masa aktif)'),
(339, 'XLTF300', 'XLTF300', 'XL', 'Xl Pulsa Transfer 300.000', 'null', 0, 0, 307772.45, 285983.25, 279174, 1089460, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 300.000 ( Tidak menambah masa aktif)'),
(340, 'XLTF400', 'XLTF400', 'XL', 'Xl Pulsa Transfer 400.000', 'null', 0, 0, 416049.05, 386594.25, 377390, 1472740, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 400.000 ( Tidak menambah masa aktif)'),
(341, 'XLTF200', 'XLTF200', 'XL', 'Xl Pulsa Transfer 200.000', 'null', 0, 0, 209502, 194670, 190035, 741600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 200.000 ( Tidak menambah masa aktif)'),
(342, 'XLTF175', 'XLTF175', 'XL', 'Xl Pulsa Transfer 175.000', 'null', 0, 0, 186450, 173250, 169125, 660000, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 175.000 ( Tidak menambah masa aktif)'),
(343, 'XLTF150', 'XLTF150', 'XL', 'Xl Pulsa Transfer 150.000', 'null', 0, 0, 158652, 147420, 143910, 561600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 150.000 ( Tidak menambah masa aktif)'),
(345, 'XLTF100', 'XLTF100', 'XL', 'Xl Pulsa Transfer 100.000', 'null', 0, 0, 104694.5, 97282.5, 94966, 370600, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Xl Rp 100.000 ( Tidak menambah masa aktif)'),
(346, 'BYU4', 'BYU4', 'by.U', 'by.U 4.000', 'null', 0, 0, 5316.65, 4940.25, 4823, 18820, 0, 'Normal', 'DF', 'PULSA', '-'),
(347, 'BYU5', 'BYU5', 'by.U', 'by.U 5.000', 'null', 0, 0, 5909.9, 5491.5, 5361, 20920, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 5.000'),
(348, 'BYU25', 'BYU25', 'by.U', 'by.U 25.000', 'null', 0, 0, 28057.9, 26071.5, 25451, 99320, 0, 'Normal', 'DF', 'PULSA', 'pulsa by.U Rp 25.000'),
(350, 'BYU35', 'BYU35', 'by.U', 'by.U 35.000', 'null', 0, 0, 39437, 36645, 35773, 139600, 0, 'Normal', 'DF', 'PULSA', '-'),
(351, 'BYU40', 'BYU40', 'by.U', 'by.U 40.000', 'null', 0, 0, 45200, 42000, 41000, 160000, 0, 'Normal', 'DF', 'PULSA', '-'),
(352, 'BYU90', 'BYU90', 'by.U', 'by.U 90.000', 'null', 0, 0, 101112.4, 93954, 91717, 357920, 0, 'Normal', 'DF', 'PULSA', '-'),
(353, 'BYU80', 'BYU80', 'by.U', 'by.U 80.000', 'null', 0, 0, 89665.5, 83317.5, 81334, 317400, 0, 'Normal', 'DF', 'PULSA', '-'),
(354, 'BYU70', 'BYU70', 'by.U', 'by.U 70.000', 'null', 0, 0, 78687.55, 73116.75, 71376, 278540, 0, 'Normal', 'DF', 'PULSA', '-'),
(355, 'BYU60', 'BYU60', 'by.U', 'by.U 60.000', 'null', 0, 0, 67461, 62685, 61193, 238800, 0, 'Normal', 'DF', 'PULSA', '-'),
(356, 'TSELU1', 'TSELU1', 'TELKOMSEL', 'Telkomsel Data 1 GB + 5 GB Videomax / 30 Hari', 'null', 0, 0, 27007, 25095, 24498, 95600, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(357, 'TSELU2', 'TSELU2', 'TELKOMSEL', 'Telkomsel Data 3 GB + 12 GB Videomax / 30 Hari', 'null', 0, 0, 57460.5, 53392.5, 52121, 203400, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(358, 'TSELU3', 'TSELU3', 'TELKOMSEL', 'Telkomsel Data 7 GB + 28 GB Videomax / 30 Hari', 'null', 0, 0, 114356, 106260, 103730, 404800, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(359, 'TSELU4', 'TSELU4', 'TELKOMSEL', 'Telkomsel Data 15 GB + 40 GB Videomax / 30 Hari', 'null', 0, 0, 170375.75, 158313.75, 154544, 603100, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(360, 'TSELU5', 'TSELU5', 'TELKOMSEL', 'Telkomsel Data 1 GB + 5 GB Ruang Guru / 30 Hari', 'null', 0, 0, 31103.25, 28901.25, 28213, 110100, 0, 'Normal', 'DF', 'DATA', 'masa aktif 30 hr'),
(361, 'TSELU7', 'TSELU7', 'TELKOMSEL', 'Telkomsel Data 1 GB + 10 GB Ilmu Pedia / 30 Hari', 'null', 0, 0, 31103.25, 28901.25, 28213, 110100, 0, 'Normal', 'DF', 'DATA', 'masa aktif 30 hr');
INSERT INTO `layanan_pulsa` (`id`, `service_id`, `provider_id`, `operator`, `layanan`, `img`, `min`, `max`, `harga`, `harga_reseller`, `harga_premium`, `harga_h2h`, `profit`, `status`, `provider`, `tipe`, `note`) VALUES
(362, 'TSELU6', 'TSELU6', 'TELKOMSEL', 'Telkomsel Data 2 GB + 10 GB Ruang Guru / 30 Hari', 'null', 0, 0, 48335.75, 44913.75, 43844, 171100, 0, 'Normal', 'DF', 'DATA', 'masa aktif 30 hr'),
(363, 'TSELU9', 'TSELU9', 'TELKOMSEL', 'Telkomsel Data 2 GB + 1.5 GB Youtube / 30 Hari', 'null', 0, 0, 56498.87, 52498.95, 51249, 199996, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(364, 'TSELU8', 'TSELU8', 'TELKOMSEL', 'Telkomsel Data 2 GB + 20 GB Ilmu Pedia / 30 Hari', 'null', 0, 0, 48335.75, 44913.75, 43844, 171100, 0, 'Normal', 'DF', 'DATA', 'masa aktif 30 hr'),
(365, 'TSELU10', 'TSELU10', 'TELKOMSEL', 'Telkomsel Data 4 GB + 2 GB Youtube / 30 Hari', 'null', 0, 0, 86473.25, 80351.25, 78438, 306100, 0, 'Normal', 'DF', 'DATA', 'Berlaku nasional, masa aktif 30 Hari'),
(366, 'TSELU12', 'TSELU12', 'TELKOMSEL', 'Telkomsel Data 1 GB + 2 GB Game / 30 Hari', 'null', 0, 0, 25933.5, 24097.5, 23524, 91800, 0, 'Normal', 'DF', 'DATA', 'Flash 1GB + 2GB Game (30 hari)'),
(367, 'TSELU11', 'TSELU11', 'TELKOMSEL', 'Telkomsel Data 1 GB + 500 MB Youtube / 30 Hari', 'null', 0, 0, 27261.25, 25331.25, 24728, 96500, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data 1GB + 500MB Youtube 30 Hari'),
(368, 'TSELU13', 'TSELU13', 'TELKOMSEL', 'Telkomsel COMBO 10 GB / 30 Hari', 'null', 0, 0, 112717.5, 104737.5, 102244, 399000, 0, 'Normal', 'DF', 'DATA', '10GB + 100 Menit Sesama + 100 sms Sesama (on net), berlaku 30 Hari'),
(372, 'TSELB8', 'TSELB8', 'TELKOMSEL', 'Telkomsel Data Bulk 17 GB / 30 Hari', 'null', 0, 0, 129215.5, 120067.5, 117209, 457400, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 17 GB + 2 GB OMG + 300 menit telepon + 100 sms (30 Hari)'),
(373, 'TSELB7', 'TSELB7', 'TELKOMSEL', 'Telkomsel Data Bulk 15 GB / 30 Hari', 'null', 0, 0, 146928.25, 136526.25, 133276, 520100, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 15 GB + 2 GB OMG + 300 menit telepon + 100 sms (30 Hari)'),
(374, 'TSELB6', 'TSELB6', 'TELKOMSEL', 'Telkomsel Data Bulk 12 GB / 30 Hari', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 8-12 GB (sesuai zona) + 2 GB OMG 30 Hari'),
(376, 'TSELB4', 'TSELB4', 'TELKOMSEL', 'Telkomsel Data Bulk 5 GB / 30 Hari', 'null', 0, 0, 62150, 57750, 56375, 220000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 5 GB + 2GB OMG 30 Hari'),
(377, 'TSELB3', 'TSELB3', 'TELKOMSEL', 'Telkomsel Data Bulk 4.5 GB / 30 Hari', 'null', 0, 0, 56528.25, 52526.25, 51276, 200100, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 2-4.5 GB (sesuai zona) + 2 GB OMG (30 Hari)'),
(378, 'TSELB1', 'TSELB1', 'TELKOMSEL', 'Telkomsel Data Bulk 1 GB / 30 Hari', 'null', 0, 0, 23176.3, 21535.5, 21023, 82040, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Bulk 1 GB / 30 Hari'),
(379, 'TSELB2', 'TSELB2', 'TELKOMSEL', 'Telkomsel Data Bulk 3 GB / 30 Hari', 'null', 0, 0, 40680, 37800, 36900, 144000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel 3 GB + 1GB OMG 30 Hari'),
(380, 'TSELF20', 'TSELF20', 'TELKOMSEL', 'Telkomsel Data Flash 18 GB / 30 Hari', 'null', 0, 0, 135543.5, 125947.5, 122949, 479800, 0, 'Normal', 'DF', 'DATA', '24jam 30hari'),
(381, 'TSELF19', 'TSELF19', 'TELKOMSEL', 'Telkomsel Data Flash 16 GB / 30 Hari', 'null', 0, 0, 192128.25, 178526.25, 174276, 680100, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Flash 16 GB / 30 Hari'),
(382, 'TSELF18', 'TSELF18', 'TELKOMSEL', 'Telkomsel Data Flash 15 GB / 30 Hari', 'null', 0, 0, 129950, 120750, 117875, 460000, 0, 'Normal', 'DF', 'DATA', '24 jam 30 hari'),
(383, 'TSELF17', 'TSELF17', 'TELKOMSEL', 'Telkomsel Data Flash 10 GB / 30 Hari', 'null', 0, 0, 84693.5, 78697.5, 76824, 299800, 0, 'Normal', 'DF', 'DATA', '24 jam 30 hari'),
(384, 'TSELF16', 'TSELF16', 'TELKOMSEL', 'Telkomsel Data Flash 9 GB / 30 Hari', 'null', 0, 0, 67800, 63000, 61500, 240000, 0, 'Normal', 'DF', 'DATA', '24 jam 30 hari'),
(385, 'TSELF15', 'TSELF15', 'TELKOMSEL', 'Telkomsel Data Flash 8 GB / 30 Hari', 'null', 0, 0, 63845, 59325, 57913, 226000, 0, 'Normal', 'DF', 'DATA', '24 jam 30 Hari'),
(387, 'TSELF13', 'TSELF13', 'TELKOMSEL', 'Telkomsel Data Flash 3 GB / 30 Hari', 'null', 0, 0, 28250, 26250, 25625, 100000, 0, 'Normal', 'DF', 'DATA', '24Jam 30Hari'),
(388, 'TSELF12', 'TSELF12', 'TELKOMSEL', 'Telkomsel Data Flash 2 GB / 30 Hari', 'null', 0, 0, 21470, 19950, 19475, 76000, 0, 'Normal', 'DF', 'DATA', '24Jam 30Hari'),
(389, 'TSELF11', 'TSELF11', 'TELKOMSEL', 'Telkomsel Data Flash 1 GB / 30 Hari', 'null', 0, 0, 17628, 16380, 15990, 62400, 0, 'Normal', 'DF', 'DATA', '24Jam 30Hari'),
(393, 'TSELF5', 'TSELF5', 'TELKOMSEL', 'Telkomsel Data Flash 250 MB / 7 Hari', 'null', 0, 0, 5113.25, 4751.25, 4638, 18100, 0, 'Normal', 'DF', 'DATA', '24 jam 7 hari'),
(394, 'TSELF4', 'TSELF4', 'TELKOMSEL', 'Telkomsel Data Flash 110 MB / 7 Hari', 'null', 0, 0, 4282.7, 3979.5, 3885, 15160, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Flash 110 MB / 7 Hari'),
(395, 'TSELF3', 'TSELF3', 'TELKOMSEL', 'Telkomsel Data Flash 100 MB / 7 Hari', 'null', 0, 0, 4130.15, 3837.75, 3746, 14620, 0, 'Normal', 'DF', 'DATA', '24 jam 7 hari'),
(396, 'TSELF1', 'TSELF1', 'TELKOMSEL', 'Telkomsel Data Flash 20 MB / 1 Hari', 'null', 0, 0, 1356, 1260, 1230, 4800, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Flash 20 MB / 1 Hari'),
(397, 'TSELF2', 'TSELF2', 'TELKOMSEL', 'Telkomsel Data Flash 50 MB / 7 Hari', 'null', 0, 0, 2627.25, 2441.25, 2383, 9300, 0, 'Normal', 'DF', 'DATA', '24 jam 7 hari'),
(399, 'TSELM15', 'TSELM15', 'TELKOMSEL', 'Telkomsel Data Mini 1.5 GB / 14 Hari', 'null', 0, 0, 29380, 27300, 26650, 104000, 0, 'Normal', 'DF', 'DATA', '-'),
(400, 'TSELM14', 'TSELM14', 'TELKOMSEL', 'Telkomsel Data Mini 10 GB / 7 Hari', 'null', 0, 0, 49155, 45675, 44588, 174000, 0, 'Normal', 'DF', 'DATA', '24 jam'),
(401, 'TSELM12', 'TSELM12', 'TELKOMSEL', 'Telkomsel Data Mini 3 GB / 7 Hari', 'null', 0, 0, 33900, 31500, 30750, 120000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 3 GB / 7 Hari'),
(402, 'TSELM9', 'TSELM9', 'TELKOMSEL', 'Telkomsel Data Mini 15 GB / 3 Hari', 'null', 0, 0, 56500, 52500, 51250, 200000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 15 GB / 3 Hari'),
(403, 'TSELM11', 'TSELM11', 'TELKOMSEL', 'Telkomsel Data Flash 2 GB / 7 Hari', 'null', 0, 0, 22939, 21315, 20808, 81200, 0, 'Normal', 'DF', 'DATA', '24 Jam 7 Hari'),
(405, 'TSELM13', 'TSELM13', 'TELKOMSEL', 'Telkomsel Data Mini 5 GB / 7 Hari', 'null', 0, 0, 39550, 36750, 35875, 140000, 0, 'Normal', 'DF', 'DATA', '24 jam'),
(406, 'TSELM16', 'TSELM16', 'TELKOMSEL', 'Telkomsel Data Mini 15 GB / 7 Hari', 'null', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 15 GB / 7 Hari'),
(408, 'TSELM7', 'TSELM7', 'TELKOMSEL', 'Telkomsel Data Mini 7 GB / 3 Hari', 'null', 0, 0, 22600, 21000, 20500, 80000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 7 GB / 3 Hari'),
(409, 'TSELM6', 'TSELM6', 'TELKOMSEL', 'Telkomsel Data Mini 5 GB / 3 Hari', 'null', 0, 0, 29380, 27300, 26650, 104000, 0, 'Normal', 'DF', 'DATA', '-'),
(410, 'TSELM5', 'TSELM5', 'TELKOMSEL', 'Telkomsel Data Mini 3 GB / 3 Hari', 'null', 0, 0, 36301.25, 33731.25, 32928, 128500, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 3 GB / 3 Hari'),
(412, 'TSELM2', 'TSELM2', 'TELKOMSEL', 'Telkomsel Data Mini 3 GB / 1 Hari', 'null', 0, 0, 18902.64, 17564.4, 17146, 66912, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Mini 3 GB / 1 Hari'),
(414, 'TDMG5', 'TDMG5', 'TELKOMSEL', 'Telkomsel Data Maxstream 12 GB / 30 Hari', 'null', 0, 0, 56782.5, 52762.5, 51506, 201000, 0, 'Normal', 'DF', 'DATA', '12 GB Maxstream, 30 Hari. untuk mengakses aplikasi video MAXstream yang menampilkan ribuan film dan serial TV dari HBO GO, iflix, MyPlay, NOMO dan VIU'),
(415, 'TDMG3', 'TDMG3', 'TELKOMSEL', 'Telkomsel Data Maxstream 5 GB / 30 Hari', 'null', 0, 0, 22882.5, 21262.5, 20756, 81000, 0, 'Normal', 'DF', 'DATA', '5 GB Maxstream, 30 Hari. untuk mengakses aplikasi video MAXstream yang menampilkan ribuan film dan serial TV dari HBO GO, iflix, MyPlay, NOMO dan VIU'),
(416, 'TDMG4', 'TDMG4', 'TELKOMSEL', 'Telkomsel Data Maxstream 10 GB / 30 Hari', 'null', 0, 0, 33109, 30765, 30033, 117200, 0, 'Normal', 'DF', 'DATA', '10 GB Maxstream, 30 Hari. untuk mengakses aplikasi video MAXstream yang menampilkan ribuan film dan serial TV dari HBO GO, iflix, MyPlay, NOMO dan VIU'),
(417, 'TDMG2', 'TDMG2', 'TELKOMSEL', 'Telkomsel Data Maxstream 5 GB / 3 Hari', 'null', 0, 0, 9040, 8400, 8200, 32000, 0, 'Normal', 'DF', 'DATA', '5 GB Maxstream, 3 Hari. untuk mengakses aplikasi video MAXstream yang menampilkan ribuan film dan serial TV dari HBO GO, iflix, MyPlay, NOMO dan VIU'),
(418, 'TDMG1', 'TDMG1', 'TELKOMSEL', 'Telkomsel Data MAXstream GALA 40 GB / 30 Hari', 'null', 0, 0, 162748.25, 151226.25, 147626, 576100, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 10GB dan Kuota MAXstream 30GB berlaku 30 hari'),
(419, 'TDCS12', 'TDCS12', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 80 GB', 'null', 0, 0, 277443.25, 257801.25, 251663, 982100, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 80 GB, 30 Hari'),
(420, 'TDCS11', 'TDCS11', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 70 GB', 'null', 0, 0, 237300, 220500, 215250, 840000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 70 GB, 30 Hari'),
(421, 'TDCS10', 'TDCS10', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 49 GB', 'null', 0, 0, 152550, 141750, 138375, 540000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 49 GB, 30 Hari'),
(422, 'TDCS9', 'TDCS9', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 45 GB', 'null', 0, 0, 146900, 136500, 133250, 520000, 0, 'Normal', 'DF', 'DATA', 'Internet 45 GB, Nelpon sesama 600 Menit, SMS sesama 400 SMS, Unlimited(SosChat, Video, Games, Music, TikTok), berlaku 30 Hari'),
(423, 'TDCS8', 'TDCS8', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 35 GB', 'null', 0, 0, 135600, 126000, 123000, 480000, 0, 'Normal', 'DF', 'DATA', 'Internet 35 GB, Nelpon sesama 600 Menit, SMS sesama 400 SMS, Unlimited(SosChat, Video, Games, Music, TikTok), berlaku 30 Hari'),
(424, 'TDCS7', 'TDCS7', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 32 GB', 'null', 0, 0, 141702, 131670, 128535, 501600, 0, 'Normal', 'DF', 'DATA', 'Internet 32 GB, Nelpon sesama 600 Menit, SMS sesama 400 SMS, Unlimited(SosChat, Video, Games, Music, TikTok), berlaku 30 Hari'),
(425, 'TDCS6', 'TDCS6', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 30 GB', 'null', 0, 0, 113000, 105000, 102500, 400000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 30 GB, 30 Hari'),
(426, 'TDCS5', 'TDCS5', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 28 GB', 'null', 0, 0, 129526.25, 120356.25, 117491, 458500, 0, 'Normal', 'DF', 'DATA', 'Tsel Data Combo Sakti 28 GB, 30 Hari'),
(427, 'TDCS4', 'TDCS4', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 25 GB', 'null', 0, 0, 103960, 96600, 94300, 368000, 0, 'Normal', 'DF', 'DATA', 'Internet 25 GB, Nelpon sesama 300 Menit, SMS sesama 400 SMS, Unlimited(SosChat, Video, Games, Music, TikTok), berlaku 30 Hari'),
(428, 'TDCS3', 'TDCS3', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 20 GB', 'null', 0, 0, 62150, 57750, 56375, 220000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 20 GB, 30 Hari'),
(429, 'TDCS2', 'TDCS2', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 15 GB', 'null', 0, 0, 58760, 54600, 53300, 208000, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 15 GB, 30 Hari'),
(430, 'TDCS1', 'TDCS1', 'TELKOMSEL', 'Telkomsel Data Combo Sakti 10 GB', 'null', 0, 0, 36894.5, 34282.5, 33466, 130600, 0, 'Normal', 'DF', 'DATA', 'Telkomsel Data Combo Sakti 10 GB, 30 Hari'),
(431, 'TGMUPG', 'TGMUPG', 'TELKOMSEL', 'Telkomsel GamesMAX Unlimited Play Gold Mobile Legends', 'null', 0, 0, 52545, 48825, 47663, 186000, 0, 'Normal', 'DF', 'DATA', 'cek di website https://www.telkomsel.com/en/games'),
(432, 'TGMUPG1', 'TGMUPG1', 'TELKOMSEL', 'Telkomsel GamesMAX Unlimited Play Diamond Mobile Legends', 'null', 0, 0, 81360, 75600, 73800, 288000, 0, 'Normal', 'DF', 'DATA', 'cek di website https://www.telkomsel.com/en/games'),
(433, 'TGMUPG2', 'TGMUPG2', 'TELKOMSEL', 'Telkomsel GamesMAX Unlimited Play Diamond Free Fire', 'null', 0, 0, 81360, 75600, 73800, 288000, 0, 'Normal', 'DF', 'DATA', 'cek di website https://www.telkomsel.com/en/games'),
(434, 'TDSD100', 'TDSD100', 'TELKOMSEL', 'Telkomsel Data Surpise Deal 100.000', 'null', 0, 0, 119243.25, 110801.25, 108163, 422100, 0, 'Normal', 'DF', 'DATA', '#SurpriseDeal FUP 50GB, 30 Hari'),
(435, 'TSELH4', 'TSELH4', 'TELKOMSEL', 'Telkomsel Data Harian 40.000', 'null', 0, 0, 44102.77, 40980.45, 40005, 156116, 0, 'Normal', 'DF', 'DATA', '4GB s/d 17GB (3 Hari) Sesuai Zona'),
(436, 'TSELH2', 'TSELH2', 'TELKOMSEL', 'Telkomsel Data Harian 20.000', 'null', 0, 0, 18091.3, 16810.5, 16410, 64040, 0, 'Normal', 'DF', 'DATA', '6GB s/d 8GB (1 Hari) Sesuai Zona'),
(437, 'TSELH1', 'TSELH1', 'TELKOMSEL', 'Telkomsel Data Harian 10.000', 'null', 0, 0, 9045.65, 8405.25, 8205, 32020, 0, 'Normal', 'DF', 'DATA', '0,8GB s/d 2GB (1 Hari) Sesuai Zona'),
(438, 'TSELH3', 'TSELH3', 'TELKOMSEL', 'Telkomsel Data Harian 25.000', 'null', 0, 0, 23345.8, 21693, 21177, 82640, 0, 'Normal', 'DF', 'DATA', '2GB s/d 3,8GB (3 Hari) Sesuai Zona'),
(441, 'TSELBLN5', 'TSELBLN5', 'TELKOMSEL', 'Telkomsel Data Bulanan OMG 210.000', 'null', 0, 0, 229045.35, 212829.75, 207762, 810780, 0, 'Normal', 'DF', 'DATA', '43GB s/d 83GB + 2GB OMG! (30 Hari) Sesuai Zona'),
(442, 'TSELBLN3', 'TSELBLN3', 'TELKOMSEL', 'Telkomsel Data Bulanan OMG 110.000', 'null', 0, 0, 113593.25, 105551.25, 103038, 402100, 0, 'Normal', 'DF', 'DATA', '7GB s/d 23GB + 2GB OMG! (30 Hari) Sesuai Zona'),
(443, 'TSELBLN4', 'TSELBLN4', 'TELKOMSEL', 'Telkomsel Data Bulanan OMG 160.000', 'null', 0, 0, 174517.2, 162162, 158301, 617760, 0, 'Normal', 'DF', 'DATA', '19GB s/d 48GB + 2GB OMG! (30 Hari) Sesuai Zona'),
(444, 'TSELBLN1', 'TSELBLN1', 'TELKOMSEL', 'Telkomsel Data Bulanan OMG 55.000', 'null', 0, 0, 59918.25, 55676.25, 54351, 212100, 0, 'Normal', 'DF', 'DATA', '3,3GB s/d 7GB + 1GB OMG! (30 Hari) Sesuai Zona'),
(445, 'TSELBLN2', 'TSELBLN2', 'TELKOMSEL', 'Telkomsel Data Bulanan OMG 75.000', 'null', 0, 0, 82243.66, 76421.1, 74602, 291128, 0, 'Normal', 'DF', 'DATA', '4GB s/d 13GB + 2GB OMG! (30 Hari) Sesuai Zona'),
(446, 'UKMC10', 'UKMC10', 'TELKOMSEL', 'Telkomsel Data UKM Combo 10 GB / 30 Hari', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'DATA', '8 GB nasional + 2 GB whatsapp + 60 menit all op + 60 sms sesama, 30 Hari.'),
(448, 'TSELK4', 'TSELK4', 'TELKOMSEL', 'Telkomsel Data 500 MB / 7 Hari', 'null', 0, 0, 11876.3, 11035.5, 10773, 42040, 0, 'Normal', 'DF', 'DATA', '-'),
(449, 'TSELK2', 'TSELK2', 'TELKOMSEL', 'Telkomsel Data 500 MB / 3 Hari', 'null', 0, 0, 8107.75, 7533.75, 7354, 28700, 0, 'Normal', 'DF', 'DATA', '-'),
(451, 'ISATU1', 'ISATU1', 'INDOSAT', 'Indosat 750 MB / 30 Hari', 'null', 0, 0, 6412.75, 5958.75, 5817, 22700, 0, 'Normal', 'DF', 'DATA', 'Indosat 750MB 30 Hari'),
(452, 'ISATU3', 'ISATU3', 'INDOSAT', 'Indosat 2 GB / 30 Hari', 'null', 0, 0, 18266.45, 16973.25, 16569, 64660, 0, 'Normal', 'DF', 'DATA', 'KUOTA 2GB 30 hari'),
(453, 'ISATU4', 'ISATU4', 'INDOSAT', 'Indosat 3 GB / 30 Hari', 'null', 0, 0, 24735.7, 22984.5, 22437, 87560, 0, 'Normal', 'DF', 'DATA', 'KUOTA 3GB 30 hari'),
(454, 'ISATU5', 'ISATU5', 'INDOSAT', 'Indosat 4 GB / 30 Hari', 'null', 0, 0, 30510, 28350, 27675, 108000, 0, 'Normal', 'DF', 'DATA', 'kuota 4GB 30 hari'),
(455, 'ISATU6', 'ISATU6', 'INDOSAT', 'Indosat 5 GB / 30 Hari', 'null', 0, 0, 38250.5, 35542.5, 34696, 135400, 0, 'Normal', 'DF', 'DATA', 'KUOTA 5GB 30 hari'),
(456, 'ISATU8', 'ISATU8', 'INDOSAT', 'Indosat 50 GB / 30 Hari', 'null', 0, 0, 123168.87, 114448.95, 111724, 435996, 0, 'Normal', 'DF', 'DATA', 'Kuota 50 GB 30 hari'),
(457, 'ISATU7', 'ISATU7', 'INDOSAT', 'Indosat 10 GB / 30 Hari', 'null', 0, 0, 90626, 84210, 82205, 320800, 0, 'Normal', 'DF', 'DATA', 'Kuota 10GB 30 hari'),
(458, 'ISATGD7', 'ISATGD7', 'INDOSAT', 'Indosat GIFT DATA 10 GB 30 Hari', 'null', 0, 0, 62300.29, 57889.65, 56511, 220532, 0, 'Normal', 'DF', 'DATA', 'Kuota 24 jam, masa aktif 30 hari, bisa digabung dengan paket data yang sudah ada'),
(459, 'ISATGD6', 'ISATGD6', 'INDOSAT', 'Indosat GIFT DATA 8.5 GB 30 Hari', 'null', 0, 0, 71896.25, 66806.25, 65216, 254500, 0, 'Normal', 'DF', 'DATA', 'Kuota 24 jam, masa aktif 30 hari, bisa digabung dengan paket data yang sudah ada'),
(460, 'ISATGD5', 'ISATGD5', 'INDOSAT', 'Indosat GIFT DATA 7.5 GB 30 Hari', 'null', 0, 0, 65116.25, 60506.25, 59066, 230500, 0, 'Normal', 'DF', 'DATA', 'Kuota 24 jam, masa aktif 30 hari, bisa digabung dengan paket data yang sudah ada'),
(461, 'ISATY9', 'ISATY9', 'INDOSAT', 'Indosat Yellow 1 GB / 15 Hari', 'null', 0, 0, 12260.5, 11392.5, 11121, 43400, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(462, 'ISATY8', 'ISATY8', 'INDOSAT', 'Indosat Yellow 2 GB / 7 Hari', 'null', 0, 0, 8757.5, 8137.5, 7944, 31000, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(463, 'ISATY7', 'ISATY7', 'INDOSAT', 'Indosat Yellow 1 GB / 7 Hari', 'null', 0, 0, 9271.65, 8615.25, 8410, 32820, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(464, 'ISATY6', 'ISATY6', 'INDOSAT', 'Indosat Yellow 2 GB / 3 Hari', 'null', 0, 0, 4294, 3990, 3895, 15200, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(467, 'ISATY4', 'ISATY4', 'INDOSAT', 'Indosat Yellow 6 GB / 1 Hari', 'null', 0, 0, 6791.3, 6310.5, 6160, 24040, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(468, 'ISATY5', 'ISATY5', 'INDOSAT', 'Indosat Yellow 1 GB / 2 Hari', 'null', 0, 0, 5034.15, 4677.75, 4566, 17820, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psyellowplan'),
(471, 'IFH7', 'IFH7', 'INDOSAT', 'Indosat Freedom Kuota Harian 7 GB / 7 Hari', 'null', 0, 0, 28306.5, 26302.5, 25676, 100200, 0, 'Normal', 'DF', 'DATA', 'Total Kuota 7GB dengan batas pemakaian harian 1GB/hari. Setelah batas pemakaian harian, pemakaian internet gratis dgn Pulsa Safe kecepatan s.d 64Kbps. Masa aktif 7 hari'),
(473, 'ISATM1', 'ISATM1', 'INDOSAT', 'Indosat Data Mini 2.5 GB / 30 Hari', 'null', 0, 0, 22571.75, 20973.75, 20474, 79900, 0, 'Normal', 'DF', 'DATA', '1 GB kuota utama + 1 GB kuota malam (01.00 - 06.00) + 0.5 GB kuota apps, berlaku 30 Hari'),
(475, 'IFI4', 'IFI4', 'INDOSAT', 'Indosat Freedom Internet 1.5 GB / 5 Hari', 'null', 0, 0, 10622, 9870, 9635, 37600, 0, 'Normal', 'DF', 'DATA', 'INDOSAT DATA FREEDOM 1.5 GB FULL 24 JAM NASIONAL, 5 Hari'),
(477, 'IFI5', 'IFI5', 'INDOSAT', 'Indosat Freedom Internet 4 GB / 30 Hari', 'null', 0, 0, 24860, 23100, 22550, 88000, 0, 'Normal', 'DF', 'DATA', '24 Jam, Nasional'),
(479, 'IFI7', 'IFI7', 'INDOSAT', 'Indosat Freedom Internet 8 GB / 30 Hari', 'null', 0, 0, 43618, 40530, 39565, 154400, 0, 'Normal', 'DF', 'DATA', 'INDOSAT DATA FREEDOM 8 GB FULL 24 JAM NASIONAL, 30 HARI'),
(480, 'IFI8', 'IFI8', 'INDOSAT', 'Indosat Freedom Internet 10 GB / 30 Hari', 'null', 0, 0, 45030.5, 41842.5, 40846, 159400, 0, 'Normal', 'DF', 'DATA', 'INDOSAT DATA FREEDOM 10GB FULL 24 JAM NASIONAL, 30HARI'),
(481, 'ISATUN2', 'ISATUN2', 'INDOSAT', 'Indosat Unlimited JUMBO / 30 Hari', 'null', 0, 0, 146900, 136500, 133250, 520000, 0, 'Normal', 'DF', 'DATA', 'Kuota Utama JUMBO + Unlimited Aplikasi sehari-hari + Unlimited Streaming Spotify dan iFlix + 100 SMS ke Semua Operator + Unlimited Nelpon + SMS ke Indosat + Unlimited Youtube'),
(482, 'ISATUN1', 'ISATUN1', 'INDOSAT', 'Indosat Internet Unlimited + 36GB, 12 bulan', 'null', 0, 0, 498350.34, 463068.9, 452043, 1764072, 0, 'Normal', 'DF', 'DATA', 'Kuota Utama 3GB/bulan(3G/4G) 24 Jam + Unlimited Aplikasi sehari-hari + Unlimited Streaming Youtube, Spotify, dan iFlix + Unlimited SMS ke IM3 Ooredoo Masa Aktif 12 bulan'),
(483, 'ISATFU5', 'ISATFU5', 'INDOSAT', 'Indosat Freedom U JUMBO / 30 Hari', 'null', 0, 0, 166612.85, 154817.25, 151131, 589780, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psfreedomu'),
(487, 'ISATFU1', 'ISATFU1', 'INDOSAT', 'Indosat Freedom U 5 GB / 30 Hari', 'null', 0, 0, 56500, 52500, 51250, 200000, 0, 'Normal', 'DF', 'DATA', 'cek di https://www.indosatooredoo.com/portal/id/psfreedomu'),
(488, 'IGIFT3', 'IGIFT3', 'INDOSAT', 'Indosat Yellow Gift 3 GB / 7 Hari', 'null', 0, 0, 10961, 10185, 9943, 38800, 0, 'Normal', 'DF', 'DATA', 'Indosat Yellow Gift 3 GB / 7 Hari, Jalur gift'),
(489, 'IGIFT2', 'IGIFT2', 'INDOSAT', 'Indosat Yellow Gift 2 GB / 7 Hari', 'null', 0, 0, 8757.5, 8137.5, 7944, 31000, 0, 'Normal', 'DF', 'DATA', 'Indosat Yellow Gift 2 GB / 7 Hari, Jalur gift'),
(490, 'IGIFT1', 'IGIFT1', 'INDOSAT', 'Indosat Yellow Gift 1 GB / 7 Hari', 'null', 0, 0, 9158.65, 8510.25, 8308, 32420, 0, 'Normal', 'DF', 'DATA', 'Indosat Yellow 1 GB / 7 Hari, Jalur Gift'),
(491, 'AXU4', 'AXU4', 'AXIS', 'Axis Data 2 GB / 30 Hari', 'null', 0, 0, 18080, 16800, 16400, 64000, 0, 'Normal', 'DF', 'DATA', '2 GB, 30 Hari'),
(492, 'AXU2', 'AXU2', 'AXIS', 'Axis Data 800 MB / 30 Hari', 'null', 0, 0, 8932.65, 8300.25, 8103, 31620, 0, 'Normal', 'DF', 'DATA', '800 MB, 30 Hari'),
(493, 'AXU1', 'AXU1', 'AXIS', 'Axis Data 500 MB / 30 Hari', 'null', 0, 0, 5650, 5250, 5125, 20000, 0, 'Normal', 'DF', 'DATA', '500 MB, 30 Hari'),
(494, 'AXU3', 'AXU3', 'AXIS', 'Axis Data 1 GB / 30 Hari', 'null', 0, 0, 9011.75, 8373.75, 8174, 31900, 0, 'Normal', 'DF', 'DATA', '1 GB, 30 Hari'),
(495, 'AXM15', 'AXM15', 'AXIS', 'Axis Data Mini 14 GB / 15 Hari', 'null', 0, 0, 56556.5, 52552.5, 51301, 200200, 0, 'Normal', 'DF', 'DATA', '-'),
(496, 'AXM14', 'AXM14', 'AXIS', 'Axis Data Mini 5 GB / 15 Hari', 'null', 0, 0, 33928.25, 31526.25, 30776, 120100, 0, 'Normal', 'DF', 'DATA', '-'),
(497, 'AXM12', 'AXM12', 'AXIS', 'Axis Data Mini 10 GB / 7 Hari', 'null', 0, 0, 35182.55, 32691.75, 31913, 124540, 0, 'Normal', 'DF', 'DATA', '-'),
(498, 'AXM13', 'AXM13', 'AXIS', 'Axis Data Mini 3 GB / 15 Hari', 'null', 0, 0, 22091.5, 20527.5, 20039, 78200, 0, 'Normal', 'DF', 'DATA', '-'),
(500, 'AXM10', 'AXM10', 'AXIS', 'Axis Data Mini 3 GB / 7 Hari', 'null', 0, 0, 20068.8, 18648, 18204, 71040, 0, 'Normal', 'DF', 'DATA', '-'),
(501, 'AXM2', 'AXM2', 'AXIS', 'Axis Data Mini 4 GB / 3 Hari', 'null', 0, 0, 16735.3, 15550.5, 15180, 59240, 0, 'Normal', 'DF', 'DATA', '-'),
(502, 'AXM1', 'AXM1', 'AXIS', 'Axis Data Mini 1.5 GB / 3 Hari', 'null', 0, 0, 8814, 8190, 7995, 31200, 0, 'Normal', 'DF', 'DATA', '-'),
(503, 'AXM3', 'AXM3', 'AXIS', 'Axis Data Mini 1 GB / 5 Hari', 'null', 0, 0, 9271.65, 8615.25, 8410, 32820, 0, 'Normal', 'DF', 'DATA', '-'),
(505, 'AXM6', 'AXM6', 'AXIS', 'Axis Data Mini 3 GB / 5 Hari', 'null', 0, 0, 21368.3, 19855.5, 19383, 75640, 0, 'Normal', 'DF', 'DATA', '-'),
(506, 'AXM4', 'AXM4', 'AXIS', 'Axis Data Mini 1.5 GB / 5 Hari', 'null', 0, 0, 9271.65, 8615.25, 8410, 32820, 0, 'Normal', 'DF', 'DATA', '-'),
(507, 'AXM8', 'AXM8', 'AXIS', 'Axis Data Mini 1 GB / 7 Hari', 'null', 0, 0, 10254.75, 9528.75, 9302, 36300, 0, 'Normal', 'DF', 'DATA', '-'),
(508, 'AXM9', 'AXM9', 'AXIS', 'Axis Data Mini 2 GB / 7 Hari', 'null', 0, 0, 18656.3, 17335.5, 16923, 66040, 0, 'Normal', 'DF', 'DATA', '-'),
(509, 'AXM7', 'AXM7', 'AXIS', 'Axis Data Mini 5 GB / 5 Hari', 'null', 0, 0, 18202.04, 16913.4, 16511, 64432, 0, 'Normal', 'DF', 'DATA', '-'),
(510, 'AKZLC7', 'AKZLC7', 'AXIS', 'Axis Data KZL Sosmed + Chat / 7 Hari', 'null', 0, 0, 7684, 7140, 6970, 27200, 0, 'Normal', 'DF', 'DATA', 'Unlimited Sosmed (FB/IG/Twitter) + Chat (WhatsApp/LINE/BBM), masa aktif 7 hari'),
(511, 'AKZLC30', 'AKZLC30', 'AXIS', 'Axis Data KZL Chat / 30 Hari', 'null', 0, 0, 16565.8, 15393, 15027, 58640, 0, 'Normal', 'DF', 'DATA', 'Unlimited chat (WhatsApp/LINE/BBM), masa aktif 30 hari'),
(512, 'AXO4', 'AXO4', 'AXIS', 'Axis OWSEM 80 GB + Unlimited Games / 30 Hari', 'null', 0, 0, 105787.21, 98297.85, 95957, 374468, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 24jam 10Gb + Kuota Sosmed 20Gb (FB, Twitter, IG, Tiktok) + Kuota Musik 20Gb (Joox, Smule) + 30Gb Kuota Malam 00-06 + Kuota Games Unlimited 1Gb /day (FreeFire, Mobile Legends, AOV, ASPHALT Legends, Vain Glory, Modern Combat 5)'),
(513, 'AXO2', 'AXO2', 'AXIS', 'Axis OWSEM 48 GB + Unlimited Games / 30 Hari', 'null', 0, 0, 65788.6, 61131, 59676, 232880, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 24jam 6Gb + Kuota Sosmed 12Gb (FB, Twitter, IG, Tiktok) + Kuota Musik 12Gb (Joox, Smule) + 18Gb Kuota Malam 00-06 + Kuota Games Unlimited 1Gb /day (FreeFire, Mobile Legends, AOV, ASPHALT Legends, Vain Glory, Modern Combat 5)'),
(514, 'AXO1', 'AXO1', 'AXIS', 'Axis OWSEM 32 GB + Unlimited Games / 30 Hari', 'null', 0, 0, 52842.19, 49101.15, 47932, 187052, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 24jam 4Gb + Kuota Sosmed 8Gb (FB, Twitter, IG, Tiktok) + Kuota Musik 8Gb (Joox, Smule) + 12Gb Kuota Malam 00-06 + Kuota Games Unlimited 1Gb /day (FreeFire, Mobile Legends, AOV, ASPHALT Legends, Vain Glory, Modern Combat 5)'),
(515, 'AXO5', 'AXO5', 'AXIS', 'Axis OWSEM 24 GB + Unlimited Games / 30 Hari', 'null', 0, 0, 45289.27, 42082.95, 41081, 160316, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 24jam 3Gb + Kuota Sosmed 6Gb (FB, Twitter, IG, Tiktok) + Kuota Musik 6Gb (Joox, Smule) +  9Gb Kuota Malam 00-06 + Kuota Games Unlimited 1Gb /day (FreeFire, Mobile Legends, AOV, ASPHALT Legends, Vain Glory, Modern Combat 5)'),
(516, 'AXO3', 'AXO3', 'AXIS', 'Axis OWSEM 16 GB + Unlimited Games / 30 Hari', 'null', 0, 0, 43505, 40425, 39463, 154000, 0, 'Normal', 'DF', 'DATA', 'Kuota Internet 24jam 2Gb + Kuota Sosmed 4Gb (FB, Twitter, IG, Tiktok) + Kuota Musik 4Gb (Joox, Smule) + 6Gb Kuota Malam 00-06 + Kuota Games Unlimited 1Gb /day (FreeFire, Mobile Legends, AOV, ASPHALT Legends, Vain Glory, Modern Combat 5)'),
(520, 'SMART7', 'SMART7', 'SMARTFREN', 'Smartfren 2 GB / 7 Hari', 'null', 0, 0, 8169.9, 7591.5, 7411, 28920, 0, 'Normal', 'DF', 'DATA', '1GB Kuota Utama + 1GB Kuota Chat'),
(521, 'SMARTU4', 'SMARTU4', 'SMARTFREN', 'Smartfren 2.5 GB / 7 Hari', 'null', 0, 0, 10825.4, 10059, 9820, 38320, 0, 'Normal', 'DF', 'DATA', '1.5GB Kuota Utama + 1GB Kuota Chat'),
(522, 'SMARTU8', 'SMARTU8', 'SMARTFREN', 'Smartfren 3 GB / 7 Hari', 'null', 0, 0, 11243.5, 10447.5, 10199, 39800, 0, 'Normal', 'DF', 'DATA', '1.5GB Regular + 1.5GB Malam, 7 Hari'),
(523, 'SMARTU2', 'SMARTU2', 'SMARTFREN', 'Smartfren 8 GB / 14 Hari', 'null', 0, 0, 33335, 30975, 30238, 118000, 0, 'Normal', 'DF', 'DATA', '4GB Regular + 4GB Malam'),
(524, 'SMARTU7', 'SMARTU7', 'SMARTFREN', 'Smartfren 12 GB Kuota Malam / 30 Hari', 'null', 0, 0, 22552.54, 20955.9, 20457, 79832, 0, 'Normal', 'DF', 'DATA', 'Hanya kuota malam'),
(525, 'SMARTU5', 'SMARTU5', 'SMARTFREN', 'Smartfren 10 GB / 30 Hari', 'null', 0, 0, 37290, 34650, 33825, 132000, 0, 'Normal', 'DF', 'DATA', '5GB Regular + 5GB Malam'),
(526, 'SMARTU3', 'SMARTU3', 'SMARTFREN', 'Smartfren 16 GB / 30 Hari', 'null', 0, 0, 54579, 50715, 49508, 193200, 0, 'Normal', 'DF', 'DATA', '8GB Regular + 8GB Malam'),
(527, 'SMARTU6', 'SMARTU6', 'SMARTFREN', 'Smartfren 60 GB / 30 Hari', 'null', 0, 0, 109610, 101850, 99425, 388000, 0, 'Normal', 'DF', 'DATA', '30 GB Regular + 30 GB Malam'),
(528, 'SMARTU', 'SMARTU', 'SMARTFREN', 'Smartfren 30 GB / 30 Hari', 'null', 0, 0, 67517.5, 62737.5, 61244, 239000, 0, 'Normal', 'DF', 'DATA', '15GB Regular + 15GB Malam'),
(529, 'SMARTUNL1', 'SMARTUNL1', 'SMARTFREN', 'Smartfren Unlimited Booster 2.000', 'null', 0, 0, 2293.9, 2131.5, 2081, 8120, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 500MB/hari, Unlimited 24 Jam, Berlaku 1 hari'),
(530, 'SMARTUNL2', 'SMARTUNL2', 'SMARTFREN', 'Smartfren Unlimited Booster 5.000', 'null', 0, 0, 5627.4, 5229, 5105, 19920, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 500MB/hari, Unlimited 24 Jam, Berlaku 3 hari'),
(531, 'SMARTUNL3', 'SMARTUNL3', 'SMARTFREN', 'Smartfren Unlimited Booster 10.000', 'null', 0, 0, 12576.9, 11686.5, 11408, 44520, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 500MB/hari, Unlimited 24 Jam, Berlaku 7 hari'),
(533, 'SMARTUNL8', 'SMARTUNL8', 'SMARTFREN', 'Smartfren Unlimited 100.000', 'null', 0, 0, 105971.4, 98469, 96125, 375120, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 3GB/hari, Unlimited 24 Jam, Gratis Nelpon ke sesama smartfren, Berlaku 28 hari'),
(534, 'SMARTUNL7', 'SMARTUNL7', 'SMARTFREN', 'Smartfren Unlimited 80.000', 'null', 0, 0, 86428.05, 80309.25, 78397, 305940, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 2GB/hari, Unlimited 24 Jam, Gratis Nelpon ke sesama smartfren, Berlaku 28 hari'),
(535, 'SMARTUNL6', 'SMARTUNL6', 'SMARTFREN', 'Smartfren Unlimited 70.000', 'null', 0, 0, 65568.25, 60926.25, 59476, 232100, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 700MB/hari, Unlimited 24 Jam, Gratis Nelpon ke sesama smartfren, Berlaku 28 hari'),
(536, 'SMARTUNL5', 'SMARTUNL5', 'SMARTFREN', 'Smartfren Unlimited 60.000', 'null', 0, 0, 64438.25, 59876.25, 58451, 228100, 0, 'Normal', 'DF', 'DATA', 'Batas pemakaian wajar 500MB/hari, Unlimited 24 Jam, Gratis Nelpon ke sesama smartfren, Berlaku 28 hari'),
(537, 'SMARTUNLN7', 'SMARTUNLN7', 'SMARTFREN', 'Smartfren Unlimited Nonstop 125.000', 'null', 0, 0, 135707.35, 126099.75, 123097, 480380, 0, 'Normal', 'DF', 'DATA', '60 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 30 Hari.'),
(538, 'SMARTUNLN6', 'SMARTUNLN6', 'SMARTFREN', 'Smartfren Unlimited Nonstop 100.000', 'null', 0, 0, 107293.5, 99697.5, 97324, 379800, 0, 'Normal', 'DF', 'DATA', '45 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 30 Hari.'),
(539, 'SMARTUNLN5', 'SMARTUNLN5', 'SMARTFREN', 'Smartfren Unlimited Nonstop 70.000', 'null', 0, 0, 75597, 70245, 68573, 267600, 0, 'Normal', 'DF', 'DATA', '30 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 30 Hari.'),
(540, 'SMARTUNLN4', 'SMARTUNLN4', 'SMARTFREN', 'Smartfren Unlimited Nonstop 45.000', 'null', 0, 0, 47827.25, 44441.25, 43383, 169300, 0, 'Normal', 'DF', 'DATA', '12 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 30 Hari.'),
(541, 'SMARTUNLN3', 'SMARTUNLN3', 'SMARTFREN', 'Smartfren Unlimited Nonstop 30.000', 'null', 0, 0, 32724.8, 30408, 29684, 115840, 0, 'Normal', 'DF', 'DATA', '6 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 30 Hari.'),
(542, 'SMARTUNLN1', 'SMARTUNLN1', 'SMARTFREN', 'Smartfren Unlimited Nonstop 10.000', 'null', 0, 0, 11017.5, 10237.5, 9994, 39000, 0, 'Normal', 'DF', 'DATA', '2 GB 24 jam, akses nonstop, gratis nelpon semua smartfren, berlaku 10 Hari.'),
(543, 'TRIU1', 'TRIU1', 'TRI', 'Tri Data 4G 10 GB / 30 Hari', 'null', 0, 0, 55539.5, 51607.5, 50379, 196600, 0, 'Normal', 'DF', 'DATA', '2 GB + 8GB 4G + Content, 30 Hari'),
(545, 'TRIU5', 'TRIU5', 'TRI', 'Tri Data 4G 85 GB / 30 Hari', 'null', 0, 0, 222638.25, 206876.25, 201951, 788100, 0, 'Normal', 'DF', 'DATA', '15 GB + 70GB 4G, 30 Hari'),
(546, 'TRIU4', 'TRIU4', 'TRI', 'Tri Data 4G 38 GB / 30 Hari', 'null', 0, 0, 133255.25, 123821.25, 120873, 471700, 0, 'Normal', 'DF', 'DATA', '8 GB + 30GB 4G, 30 Hari'),
(547, 'TRIU7', 'TRIU7', 'TRI', 'Tri Data 10 GB / 30 Hari', 'null', 0, 0, 51980, 48300, 47150, 184000, 0, 'Normal', 'DF', 'DATA', 'Kuota 10GB ( 2G/3G/4G ) 24 JAM masa aktif 30 hari'),
(548, 'TRIU6', 'TRIU6', 'TRI', 'Tri Data 5 GB / 30 Hari', 'null', 0, 0, 34606.25, 32156.25, 31391, 122500, 0, 'Normal', 'DF', 'DATA', 'Tri Data 5 GB / 30 Hari'),
(549, 'TRIU9', 'TRIU9', 'TRI', 'Tri Data 30 GB / 30 Hari', 'null', 0, 0, 107350, 99750, 97375, 380000, 0, 'Normal', 'DF', 'DATA', 'Kuota 30GB ( 2G/3G/4G ) 24 JAM masa aktif 30 hari'),
(550, 'TRIU8', 'TRIU8', 'TRI', 'Tri Data 20 GB / 30 Hari', 'null', 0, 0, 76275, 70875, 69188, 270000, 0, 'Normal', 'DF', 'DATA', 'Kuota 20GB ( 2G/3G/4G ) 24 JAM masa aktif 30 hari'),
(551, 'TRIU10', 'TRIU10', 'TRI', 'Tri Data 50 GB / 30 Hari', 'null', 0, 0, 124300, 115500, 112750, 440000, 0, 'Normal', 'DF', 'DATA', 'Kuota 50GB ( 2G/3G/4G ) 24 JAM masa aktif 30 hari'),
(552, 'TRIM4', 'TRIM4', 'TRI', 'Tri Data Mini 5 GB / 7 Hari', 'null', 0, 0, 16948.87, 15748.95, 15374, 59996, 0, 'Normal', 'DF', 'DATA', '2.5 GB Nasional, 2.5 GB (01.00 - 09.00), 7 Hari'),
(554, 'TRIM2', 'TRIM2', 'TRI', 'Tri Data Mini 1.5 GB / 5 Hari', 'null', 0, 0, 15311.5, 14227.5, 13889, 54200, 0, 'Normal', 'DF', 'DATA', '1.5 GB Nasional, 5 Hari'),
(555, 'TRIAON14', 'TRIAON14', 'TRI', 'AlwaysOn 16 GB + Unlimited', 'null', 0, 0, 126560, 117600, 114800, 448000, 0, 'Normal', 'DF', 'DATA', '16 GB Nasional, Mengikuti Masa Aktif Kartu, Unlimited Aplikasi 30 Hari Pukul 01.00 - 17.00 WIB, batas pemakaian wajar 1,5GB per hari.'),
(556, 'TRIAON13', 'TRIAON13', 'TRI', 'AlwaysOn 10 GB + Unlimited', 'null', 0, 0, 104939.71, 97510.35, 95189, 371468, 0, 'Normal', 'DF', 'DATA', '10 GB Nasional, Mengikuti Masa Aktif Kartu. Unlimited Aplikasi 30 Hari Pukul 01.00 - 17.00 WIB, batas pemakaian wajar 1,5GB per hari.'),
(558, 'TRIAON11', 'TRIAON11', 'TRI', 'AlwaysOn Unlimited 26 GB', 'null', 0, 0, 77546.25, 72056.25, 70341, 274500, 0, 'Normal', 'DF', 'DATA', '6 GB Nasional, Mengikuti Masa Aktif Kartu. Unlimited Aplikasi 30 Hari Pukul 01.00 - 17.00 WIB, batas pemakaian wajar 20GB per bulan.'),
(559, 'TRIAON9', 'TRIAON9', 'TRI', 'AlwaysOn 150 GB', 'null', 0, 0, 536009.85, 498062.25, 486204, 1897380, 0, 'Normal', 'DF', 'DATA', '150 GB Nasional, Mengikuti Masa Aktif Kartu'),
(564, 'TRIAON1', 'TRIAON1', 'TRI', 'AlwaysOn 1.5 GB', 'null', 0, 0, 15594, 14490, 14145, 55200, 0, 'Normal', 'DF', 'DATA', '1.5 GB Nasional, Mengikuti Masa Aktif Kartu'),
(565, 'TRIAON2', 'TRIAON2', 'TRI', 'AlwaysOn 2 GB', 'null', 0, 0, 16950, 15750, 15375, 60000, 0, 'Normal', 'DF', 'DATA', '2 GB Nasional, Mengikuti Masa Aktif Kartu'),
(566, 'TRIH10', 'TRIH10', 'TRI', 'Tri Data Happy 18 GB / 30 Hari', 'null', 0, 0, 75568.75, 70218.75, 68547, 267500, 0, 'Normal', 'DF', 'DATA', 'Tri Data Happy 18 GB / 30 Hari'),
(568, 'TRIH7', 'TRIH7', 'TRI', 'Tri Data Happy 5 GB / 7 Hari', 'null', 0, 0, 28786.75, 26748.75, 26112, 101900, 0, 'Normal', 'DF', 'DATA', 'Tri Data Happy 5 GB / 7 Hari'),
(569, 'TRIH6', 'TRIH6', 'TRI', 'Tri Data Happy 6 GB / 5 Hari', 'null', 0, 0, 19041.63, 17693.55, 17272, 67404, 0, 'Normal', 'DF', 'DATA', 'Tri Data Happy 6 GB / 5 Hari'),
(570, 'TRIH5', 'TRIH5', 'TRI', 'Tri Data Happy 3.5 GB / 5 Hari', 'null', 0, 0, 13978.1, 12988.5, 12679, 49480, 0, 'Normal', 'DF', 'DATA', 'Tri Data Happy 3.5 GB / 5 Hari'),
(571, 'TRIH4', 'TRIH4', 'TRI', 'Tri Data Happy 2 GB / 5 Hari', 'null', 0, 0, 13458.3, 12505.5, 12208, 47640, 0, 'Normal', 'DF', 'DATA', 'Tri Data Happy 2 GB / 5 Hari'),
(573, 'XLU12', 'XLU12', 'XL', 'XL Data 30 GB / 30 Hari', 'null', 0, 0, 214700, 199500, 194750, 760000, 0, 'Normal', 'DF', 'DATA', 'XL Data 30 GB / 30 Hari'),
(574, 'XLU10', 'XLU10', 'XL', 'XL Data 20 GB / 30 Hari', 'null', 0, 0, 163850, 152250, 148625, 580000, 0, 'Normal', 'DF', 'DATA', 'XL Data 20 GB / 30 Hari'),
(575, 'XLU11', 'XLU11', 'XL', 'XL Data 25 GB / 30 Hari', 'null', 0, 0, 192100, 178500, 174250, 680000, 0, 'Normal', 'DF', 'DATA', 'XL Data 25 GB / 30 Hari'),
(576, 'XLU9', 'XLU9', 'XL', 'XL Data 15 GB / 30 Hari', 'null', 0, 0, 135600, 126000, 123000, 480000, 0, 'Normal', 'DF', 'DATA', 'XL Data 15 GB / 30 Hari'),
(577, 'XLU8', 'XLU8', 'XL', 'XL Data 14 GB / 30 Hari', 'null', 0, 0, 127690, 118650, 115825, 452000, 0, 'Normal', 'DF', 'DATA', 'XL Data 14 GB / 30 Hari'),
(578, 'XLU1', 'XLU1', 'XL', 'XL Data 100 MB / 30 Hari', 'null', 0, 0, 2107.45, 1958.25, 1912, 7460, 0, 'Normal', 'DF', 'DATA', '100MB 30 Hari'),
(579, 'XLU2', 'XLU2', 'XL', 'XL Data 200 MB / 30 Hari', 'null', 0, 0, 5000.25, 4646.25, 4536, 17700, 0, 'Normal', 'DF', 'DATA', '200 MB, 30 Hari'),
(580, 'XLU3', 'XLU3', 'XL', 'XL Data 300 MB / 30 Hari', 'null', 0, 0, 6469.25, 6011.25, 5868, 22900, 0, 'Normal', 'DF', 'DATA', '300 MB, 30 Hari'),
(581, 'XLU4', 'XLU4', 'XL', 'XL Data 400 MB / 30 Hari', 'null', 0, 0, 8401.55, 7806.75, 7621, 29740, 0, 'Normal', 'DF', 'DATA', '400 MB, 30 Hari'),
(582, 'XLU5', 'XLU5', 'XL', 'XL Data 500 MB / 30 Hari', 'null', 0, 0, 5107.6, 4746, 4633, 18080, 0, 'Normal', 'DF', 'DATA', 'XL Data 500MB 30 Hari'),
(583, 'XLU7', 'XLU7', 'XL', 'XL Data 600 MB / 30 Hari', 'null', 0, 0, 11158.75, 10368.75, 10122, 39500, 0, 'Normal', 'DF', 'DATA', '600 MB, 30 Hari'),
(584, 'XLM5', 'XLM5', 'XL', 'XL Data Mini 6 GB / 7 Hari', 'null', 0, 0, 20820.25, 19346.25, 18886, 73700, 0, 'Normal', 'DF', 'DATA', '6GB FULL24 JAM  NASIONAL, 7 HARI'),
(585, 'XLM4', 'XLM4', 'XL', 'XL Data Mini 4 GB / 7 Hari', 'null', 0, 0, 16950, 15750, 15375, 60000, 0, 'Normal', 'DF', 'DATA', '4GB FULL 24 JAM NASIONAL, 7 HARI'),
(586, 'XLM3', 'XLM3', 'XL', 'XL Data Mini 2.5 GB / 7 Hari', 'null', 0, 0, 13079.75, 12153.75, 11864, 46300, 0, 'Normal', 'DF', 'DATA', '2,5GB FULL 24 JAM NASIONAL, 7 HARI'),
(587, 'XLM2', 'XLM2', 'XL', 'XL Data Mini 1.5 GB / 7 Hari', 'null', 0, 0, 9492, 8820, 8610, 33600, 0, 'Normal', 'DF', 'DATA', '1,5GB  FULL 24 JAM NASIONAL, 7 HARI'),
(588, 'XLM1', 'XLM1', 'XL', 'XL Data Mini 1 GB / 7 Hari', 'null', 0, 0, 11593.8, 10773, 10517, 41040, 0, 'Normal', 'DF', 'DATA', '1GB NASIONAL SEMUA JARINGAN, 7 HARI'),
(589, 'MLBB153', 'MLBB153', 'MOBILE LEGEND', 'MOBILELEGEND - 153 Diamond', '632b30544b0ef.png', 0, 0, 40448.35, 37584.75, 36690, 143180, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(590, 'MLBB172', 'MLBB172', 'MOBILE LEGEND', 'MOBILELEGEND - 172 Diamond', '632b30676d92e.png', 0, 0, 46584.25, 43286.25, 42256, 164900, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(591, 'MLBB183', 'MLBB183', 'MOBILE LEGEND', 'MOBILELEGEND - 183 Diamond', '632b30676d92e.png', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(592, 'MLBB12994', 'MLBB12994', 'MOBILE LEGEND', 'MOBILELEGEND - 12994 Diamond', '632b30b994974.png', 0, 0, 3169650, 2945250, 2875125, 11220000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(593, 'MLBB12984', 'MLBB12984', 'MOBILE LEGEND', 'MOBILELEGEND - 12984 Diamond', '632b30b994974.png', 0, 0, 3164000, 2940000, 2870000, 11200000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(594, 'MLBB9288', 'MLBB9288', 'MOBILE LEGEND', 'MOBILELEGEND - 9288 Diamond', '632b30b994974.png', 0, 0, 2220495.2, 2063292, 2014166, 7860160, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(595, 'MLBB7727', 'MLBB7727', 'MOBILE LEGEND', 'MOBILELEGEND - 7727 Diamond', '632b30b994974.png', 0, 0, 1777335.19, 1651506.15, 1612185, 6291452, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(596, 'MLBB6966', 'MLBB6966', 'MOBILE LEGEND', 'MOBILELEGEND - 6966 Diamond', '632b30b994974.png', 0, 0, 1689350, 1569750, 1532375, 5980000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(597, 'MLBB6050', 'MLBB6050', 'MOBILE LEGEND', 'MOBILELEGEND - 6050 Diamond', '632b30b994974.png', 0, 0, 1582028.25, 1470026.25, 1435026, 5600100, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(598, 'MLBB5545', 'MLBB5545', 'MOBILE LEGEND', 'MOBILELEGEND - 5545 Diamond', '632b30b994974.png', 0, 0, 1412500, 1312500, 1281250, 5000000, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(599, 'MLBB4026', 'MLBB4026', 'MOBILE LEGEND', 'MOBILELEGEND - 4026 Diamond', '632b30b994974.png', 0, 0, 982563.25, 913001.25, 891263, 3478100, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(600, 'MLBB2010', 'MLBB2010', 'MOBILE LEGEND', 'MOBILELEGEND - 2010 Diamond', '632b30b994974.png', 0, 0, 536778.25, 498776.25, 486901, 1900100, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(601, 'PB60000', 'PB60000', 'POINT BLANK', '60000 PB Cash', 'null', 0, 0, 508500, 472500, 461250, 1800000, 0, 'Normal', 'DF', 'VGAME', '-'),
(603, 'PB36000', 'PB36000', 'POINT BLANK', '36000 PB Cash', 'null', 0, 0, 299450, 278250, 271625, 1060000, 0, 'Normal', 'DF', 'VGAME', '-'),
(607, 'RAGNAROK748', 'RAGNAROK748', 'Ragnarok M: Eternal Love', '748 Big Cat Coins', 'null', 0, 0, 1633439.86, 1517798.1, 1481660, 5782088, 0, 'Normal', 'DF', 'VGAME', '748 Big Cat Coins'),
(608, 'RAGNAROK400', 'RAGNAROK400', 'Ragnarok M: Eternal Love', '400 Big Cat Coins', 'null', 0, 0, 1073810.75, 997788.75, 974032, 3801100, 0, 'Normal', 'DF', 'VGAME', '400 Big Cat Coins'),
(609, 'RAGNAROK373', 'RAGNAROK373', 'Ragnarok M: Eternal Love', '373 Big Cat Coins', 'null', 0, 0, 816719.93, 758899.05, 740830, 2891044, 0, 'Normal', 'DF', 'VGAME', '373 Big Cat Coins'),
(610, 'RAGNAROK289', 'RAGNAROK289', 'Ragnarok M: Eternal Love', '298 Big Cat Coins', 'null', 0, 0, 793570.75, 737388.75, 719832, 2809100, 0, 'Normal', 'DF', 'VGAME', '298 Big Cat Coins'),
(611, 'RAGNAROK120', 'RAGNAROK120', 'Ragnarok M: Eternal Love', '120 Big Cat Coins', 'null', 0, 0, 321230.75, 298488.75, 291382, 1137100, 0, 'Normal', 'DF', 'VGAME', '120 Big Cat Coins'),
(612, 'RAGNAROK40', 'RAGNAROK40', 'Ragnarok M: Eternal Love', '40 Big Cat Coins', 'null', 0, 0, 107604.25, 99986.25, 97606, 380900, 0, 'Normal', 'DF', 'VGAME', '40 Big Cat Coins'),
(613, 'RAGNAROK20', 'RAGNAROK20', 'Ragnarok M: Eternal Love', '20 Big Cat Coins', 'null', 0, 0, 53929.25, 50111.25, 48918, 190900, 0, 'Normal', 'DF', 'VGAME', '20 Big Cat Coins'),
(615, 'FF30', 'FF30', 'FREE FIRE', 'Free Fire 30 Diamond', 'null', 0, 0, 4773.12, 4435.2, 4330, 16896, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 30 Diamond'),
(618, 'FF145', 'FF145', 'FREE FIRE', 'Free Fire 145 Diamond', 'null', 0, 0, 20475.6, 19026, 18573, 72480, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 145 Diamond'),
(619, 'FF160', 'FF160', 'FREE FIRE', 'Free Fire 160 Diamond', 'null', 0, 0, 22738.99, 21129.15, 20626, 80492, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 160 Diamond'),
(620, 'FF190', 'FF190', 'FREE FIRE', 'Free Fire 190 Diamond', 'null', 0, 0, 26950.5, 25042.5, 24446, 95400, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 190 Diamond'),
(621, 'FF200', 'FF200', 'FREE FIRE', 'Free Fire 200 Diamond', 'null', 0, 0, 28722.34, 26688.9, 26053, 101672, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 200 Diamond'),
(622, 'FF350', 'FF350', 'FREE FIRE', 'Free Fire 350 Diamond', 'null', 0, 0, 48844.25, 45386.25, 44306, 172900, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 350 Diamond'),
(624, 'FF515', 'FF515', 'FREE FIRE', 'Free Fire 512 Diamond', 'null', 0, 0, 71804.72, 66721.2, 65133, 254176, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 512 Diamond'),
(625, 'FF73100', 'FF73100', 'FREE FIRE', 'Free Fire 73100 Diamond', 'null', 0, 0, 10170000, 9450000, 9225000, 36000000, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 73100 Diamond'),
(626, 'FF5500', 'FF5500', 'FREE FIRE', 'Free Fire 5500 Diamond', 'null', 0, 0, 737217.65, 685025.25, 668715, 2609620, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 5500 Diamond'),
(627, 'FF2575', 'FF2575', 'FREE FIRE', 'Free Fire 2575 Diamond', 'null', 0, 0, 346418.45, 321893.25, 314229, 1226260, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 2575 Diamond'),
(628, 'FF2225', 'FF2225', 'FREE FIRE', 'Free Fire 2225 Diamond', 'null', 0, 0, 298456.73, 277327.05, 270724, 1056484, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 2225 Diamond'),
(629, 'FFMM', 'FFMM', 'FREE FIRE', 'Free Fire Membership Mingguan', 'null', 0, 0, 30171, 28035, 27368, 106800, 0, 'Normal', 'DF', 'VGAME', 'Instant 100 diamond dan 50 diamond per hari selama 7 hari (Wajib Login untuk mendapatkan diamond)'),
(630, 'FFMB', 'FFMB', 'FREE FIRE', 'Free Fire Membership Bulanan', 'null', 0, 0, 90626, 84210, 82205, 320800, 0, 'Normal', 'DF', 'VGAME', 'Instant 500 diamond dan 70 diamond per hari selama 30 hari (Wajib Login untuk mendapatkan diamond)'),
(631, 'AOV1430', 'AOV1430', 'ARENA OF VALOR', 'AOV 1430 Vouchers', 'null', 0, 0, 303405, 281925, 275213, 1074000, 0, 'Normal', 'DF', 'VGAME', 'AOV 1430 Vouchers'),
(632, 'AOV920', 'AOV920', 'ARENA OF VALOR', 'AOV 950 Vouchers', 'null', 0, 0, 203400, 189000, 184500, 720000, 0, 'Normal', 'DF', 'VGAME', 'AOV 950 Vouchers'),
(633, 'AOV470', 'AOV470', 'ARENA OF VALOR', 'AOV 470 Vouchers', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'VGAME', 'AOV 470 Vouchers'),
(634, 'AOV90', 'AOV90', 'ARENA OF VALOR', 'AOV 90 Vouchers', 'null', 0, 0, 20340, 18900, 18450, 72000, 0, 'Normal', 'DF', 'VGAME', 'AOV 90 Vouchers'),
(635, 'AOV40', 'AOV40', 'ARENA OF VALOR', 'AOV 40 Vouchers', 'null', 0, 0, 10170, 9450, 9225, 36000, 0, 'Normal', 'DF', 'VGAME', 'AOV 40 Vouchers'),
(636, 'AOV230', 'AOV230', 'ARENA OF VALOR', 'AOV 230 Vouchers', 'null', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'VGAME', 'AOV 230 Vouchers'),
(637, 'AOV18', 'AOV18', 'ARENA OF VALOR', 'AOV 18 Vouchers', 'null', 0, 0, 5367.5, 4987.5, 4869, 19000, 0, 'Normal', 'DF', 'VGAME', 'AOV 18 Vouchers'),
(638, 'PUBGRP', 'PUBGRP', 'PUBG MOBILE', 'Pubg Royale Pass', 'null', 0, 0, 98310, 91350, 89175, 348000, 0, 'Normal', 'DF', 'VGAME', 'Kartu Upgrade Royal Pass + Bonus'),
(639, 'PUBGELPP', 'PUBGELPP', 'PUBG MOBILE', 'Pubg Elite Pass Plus', 'null', 0, 0, 231650, 215250, 210125, 820000, 0, 'Normal', 'DF', 'VGAME', 'Kartu Upgrade Elite Pass Plus + Bonus'),
(649, 'PUBG12263', 'PUBG12263', 'PUBG MOBILE', 'PUBG MOBILE 12263 UC', 'null', 0, 0, 2187002, 2032170, 1983785, 7741600, 0, 'Normal', 'DF', 'VGAME', 'PUBG MOBILE 12263 UC'),
(650, 'AU2M7776', 'AU2M7776', 'AU2 MOBILE', 'AU2 7776 Diamonds', 'null', 0, 0, 1609543.75, 1495593.75, 1459984, 5697500, 0, 'Normal', 'DF', 'VGAME', 'AU2 Mobile 7776 Diamonds'),
(651, 'AU2M2376', 'AU2M2376', 'AU2 MOBILE', 'AU2 2376 Diamonds', 'null', 0, 0, 471407.75, 438033.75, 427604, 1668700, 0, 'Normal', 'DF', 'VGAME', 'AU2 Mobile 2376 Diamonds'),
(652, 'AU2M816', 'AU2M816', 'AU2 MOBILE', 'AU2 816 Diamonds', 'null', 0, 0, 160064.5, 148732.5, 145191, 566600, 0, 'Normal', 'DF', 'VGAME', 'AU2 Mobile 816 Diamonds'),
(653, 'AU2M144', 'AU2M144', 'AU2 MOBILE', 'AU2 144 Diamonds', 'null', 0, 0, 31204.95, 28995.75, 28305, 110460, 0, 'Normal', 'DF', 'VGAME', 'AU2 Mobile 144 Diamonds'),
(656, 'CODM1584', 'CODM1584', 'Call of Duty MOBILE', 'Call of Duty Mobile 1584 CP', 'null', 0, 0, 320835.25, 298121.25, 291023, 1135700, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 1584'),
(657, 'CODM1056', 'CODM1056', 'Call of Duty MOBILE', 'Call of Duty Mobile 1056 CP', 'null', 0, 0, 203400, 189000, 184500, 720000, 0, 'Normal', 'DF', 'VGAME', 'Call of Duty Mobile 1056CP'),
(662, 'LORDSM3352', 'LORDSM3352', 'Lords Mobile', 'Lords Mobile 3352 Diamonds', 'null', 0, 0, 508500, 472500, 461250, 1800000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 3352 Diamonds'),
(663, 'LORDSM670', 'LORDSM670', 'Lords Mobile', 'Lords Mobile 670 Diamonds', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 670 Diamonds'),
(664, 'LORDSM246', 'LORDSM246', 'Lords Mobile', 'Lords Mobile 246 Diamonds', 'null', 0, 0, 45313, 42105, 41103, 160400, 0, 'Normal', 'DF', 'VGAME', 'Lords Mobile 246 Diamonds'),
(665, 'SAUSAGEMAN6480', 'SAUSAGEMAN6480', 'Sausage Man', 'Sausage Man 6480 Candies', 'null', 0, 0, 1514200, 1407000, 1373500, 5360000, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 6480 Candies'),
(666, 'SAUSAGEMAN1280', 'SAUSAGEMAN1280', 'Sausage Man', 'Sausage Man 1280 Candies', 'null', 0, 0, 298320, 277200, 270600, 1056000, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 1280 Candies'),
(667, 'SAUSAGEMAN300', 'SAUSAGEMAN300', 'Sausage Man', 'Sausage Man 300 Candies', 'null', 0, 0, 74580, 69300, 67650, 264000, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 300 Candies'),
(668, 'SAUSAGEMAN180', 'SAUSAGEMAN180', 'Sausage Man', 'Sausage Man 180 Candies', 'null', 0, 0, 43957, 40845, 39873, 155600, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 180 Candies'),
(669, 'SAUSAGEMAN60', 'SAUSAGEMAN60', 'Sausage Man', 'Sausage Man 60 Candies', 'null', 0, 0, 13401.8, 12453, 12157, 47440, 0, 'Normal', 'DF', 'VGAME', 'Sausage Man 60 Candies'),
(670, 'MET200', 'MET200', 'MANDIRI E-TOLL', 'Mandiri E-Toll 200.000', 'null', 0, 0, 226310.75, 210288.75, 205282, 801100, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(671, 'MET150', 'MET150', 'MANDIRI E-TOLL', 'Mandiri E-Toll 150.000', 'null', 0, 0, 169810.75, 157788.75, 154032, 601100, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(672, 'MET75', 'MET75', 'MANDIRI E-TOLL', 'Mandiri E-Toll 75.000', 'null', 0, 0, 85060.75, 79038.75, 77157, 301100, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(673, 'MET40', 'MET40', 'MANDIRI E-TOLL', 'Mandiri E-Toll 40.000', 'null', 0, 0, 46301.75, 43023.75, 41999, 163900, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(674, 'MET30', 'MET30', 'MANDIRI E-TOLL', 'Mandiri E-Toll 30.000', 'null', 0, 0, 34719.25, 32261.25, 31493, 122900, 0, 'Normal', 'DF', 'EMONEY', 'Wajib update saldo setelah pengisian sukses.'),
(675, 'OVO25', 'OVO25', 'OVO', 'OVO 25.000', 'null', 0, 0, 27120, 25200, 24600, 96000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 25.000'),
(676, 'OVO35', 'OVO35', 'OVO', 'OVO 35.000', 'null', 0, 0, 38561.25, 35831.25, 34978, 136500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 35.000'),
(677, 'OVO40', 'OVO40', 'OVO', 'OVO 40.000', 'null', 0, 0, 44070, 40950, 39975, 156000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 40.000'),
(678, 'OVO45', 'OVO45', 'OVO', 'OVO 45.000', 'null', 0, 0, 49861.25, 46331.25, 45228, 176500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 45.000'),
(679, 'OVO55', 'OVO55', 'OVO', 'OVO 55.000', 'null', 0, 0, 61161.25, 56831.25, 55478, 216500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 55.000'),
(681, 'OVO70', 'OVO70', 'OVO', 'OVO 70.000', 'null', 0, 0, 78111.25, 72581.25, 70853, 276500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 70.000'),
(682, 'OVO75', 'OVO75', 'OVO', 'OVO 75.000', 'null', 0, 0, 83620, 77700, 75850, 296000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 75.000'),
(685, 'OVO90', 'OVO90', 'OVO', 'OVO 90.000', 'null', 0, 0, 100711.25, 93581.25, 91353, 356500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 90.000'),
(686, 'OVO95', 'OVO95', 'OVO', 'OVO 95.000', 'null', 0, 0, 106361.25, 98831.25, 96478, 376500, 0, 'Normal', 'DF', 'EMONEY', 'OVO 95.000'),
(687, 'OVO100', 'OVO100', 'OVO', 'OVO 100.000', 'null', 0, 0, 111870, 103950, 101475, 396000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 100.000'),
(688, 'OVO150', 'OVO150', 'OVO', 'OVO 150.000', 'null', 0, 0, 168370, 156450, 152725, 596000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 150.000'),
(689, 'OVO200', 'OVO200', 'OVO', 'OVO 200.000', 'null', 0, 0, 224870, 208950, 203975, 796000, 0, 'Normal', 'DF', 'EMONEY', 'OVO 200.000'),
(690, 'GBC150', 'GBC150', 'GRAB', 'Grab penumpang 150.000', 'null', 0, 0, 168652.5, 156712.5, 152981, 597000, 0, 'Normal', 'DF', 'EMONEY', '-'),
(691, 'GBC200', 'GBC200', 'GRAB', 'Grab penumpang 200.000', 'null', 0, 0, 225152.5, 209212.5, 204231, 797000, 0, 'Normal', 'DF', 'EMONEY', '-');
INSERT INTO `layanan_pulsa` (`id`, `service_id`, `provider_id`, `operator`, `layanan`, `img`, `min`, `max`, `harga`, `harga_reseller`, `harga_premium`, `harga_h2h`, `profit`, `status`, `provider`, `tipe`, `note`) VALUES
(692, 'GBC75', 'GBC75', 'GRAB', 'Grab penumpang 75.000', 'null', 0, 0, 83902.5, 77962.5, 76106, 297000, 0, 'Normal', 'DF', 'EMONEY', '-'),
(693, 'GBC100', 'GBC100', 'GRAB', 'Grab penumpang 100.000', 'null', 0, 0, 112124.25, 104186.25, 101706, 396900, 0, 'Normal', 'DF', 'EMONEY', '-'),
(694, 'GBC50', 'GBC50', 'GRAB', 'Grab penumpang 50.000', 'null', 0, 0, 55624.25, 51686.25, 50456, 196900, 0, 'Normal', 'DF', 'EMONEY', '-'),
(695, 'GBC40', 'GBC40', 'GRAB', 'Grab penumpang 40.000', 'null', 0, 0, 44731.05, 41564.25, 40575, 158340, 0, 'Normal', 'DF', 'EMONEY', '-'),
(696, 'GBC25', 'GBC25', 'GRAB', 'Grab penumpang 25.000', 'null', 0, 0, 27402.5, 25462.5, 24856, 97000, 0, 'Normal', 'DF', 'EMONEY', '-'),
(697, 'GBC20', 'GBC20', 'GRAB', 'Grab penumpang 20.000', 'null', 0, 0, 21707.3, 20170.5, 19690, 76840, 0, 'Normal', 'DF', 'EMONEY', '-'),
(698, 'DANA10', 'DANA10', 'DANA', 'DANA 10.000', 'null', 0, 0, 11446.9, 10636.5, 10383, 40520, 0, 'Normal', 'DF', 'EMONEY', '-'),
(699, 'DANA25', 'DANA25', 'DANA', 'DANA 25.000', 'null', 0, 0, 28487.3, 26470.5, 25840, 100840, 0, 'Normal', 'DF', 'EMONEY', '-'),
(701, 'DANA55', 'DANA55', 'DANA', 'DANA 55.000', 'null', 0, 0, 62257.35, 57849.75, 56472, 220380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(702, 'DANA65', 'DANA65', 'DANA', 'DANA 65.000', 'null', 0, 0, 73557.35, 68349.75, 66722, 260380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(704, 'DANA75', 'DANA75', 'DANA', 'DANA 75.000', 'null', 0, 0, 84857.35, 78849.75, 76972, 300380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(705, 'DANA70', 'DANA70', 'DANA', 'DANA 70.000', 'null', 0, 0, 79275.15, 73662.75, 71909, 280620, 0, 'Normal', 'DF', 'EMONEY', '-'),
(706, 'DANA80', 'DANA80', 'DANA', 'DANA 80.000', 'null', 0, 0, 90507.35, 84099.75, 82097, 320380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(707, 'DANA85', 'DANA85', 'DANA', 'DANA 85.000', 'null', 0, 0, 96157.35, 89349.75, 87222, 340380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(708, 'DANA90', 'DANA90', 'DANA', 'DANA 90.000', 'null', 0, 0, 101807.35, 94599.75, 92347, 360380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(709, 'DANA95', 'DANA95', 'DANA', 'DANA 95.000', 'null', 0, 0, 107457.35, 99849.75, 97472, 380380, 0, 'Normal', 'DF', 'EMONEY', '--'),
(710, 'DANA150', 'DANA150', 'DANA', 'DANA 150.000', 'null', 0, 0, 169607.35, 157599.75, 153847, 600380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(711, 'DANA200', 'DANA200', 'DANA', 'DANA 200.000', 'null', 0, 0, 226107.35, 210099.75, 205097, 800380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(712, 'DANA250', 'DANA250', 'DANA', 'DANA 250.000', 'null', 0, 0, 282607.35, 262599.75, 256347, 1000380, 0, 'Normal', 'DF', 'EMONEY', '-'),
(713, 'LINKAJA10', 'LINKAJA10', 'LinkAja', 'LinkAja Rp 10.000', 'null', 0, 0, 12480.85, 11597.25, 11321, 44180, 0, 'Normal', 'DF', 'EMONEY', '-'),
(714, 'LINKAJA25', 'LINKAJA25', 'LinkAja', 'LinkAja Rp 25.000', 'null', 0, 0, 29436.5, 27352.5, 26701, 104200, 0, 'Normal', 'DF', 'EMONEY', '-'),
(715, 'LINKAJA15', 'LINKAJA15', 'LinkAja', 'LinkAja Rp 15.000', 'null', 0, 0, 18136.5, 16852.5, 16451, 64200, 0, 'Normal', 'DF', 'EMONEY', '-'),
(716, 'LINKAJA35', 'LINKAJA35', 'LinkAja', 'LinkAja Rp 35.000', 'null', 0, 0, 40747.8, 37863, 36962, 144240, 0, 'Normal', 'DF', 'EMONEY', '-'),
(717, 'LINKAJA30', 'LINKAJA30', 'LinkAja', 'LinkAja Rp 30.000', 'null', 0, 0, 33967.8, 31563, 30812, 120240, 0, 'Normal', 'DF', 'EMONEY', '-'),
(718, 'LINKAJA40', 'LINKAJA40', 'LinkAja', 'LinkAja Rp 40.000', 'null', 0, 0, 45267.8, 42063, 41062, 160240, 0, 'Normal', 'DF', 'EMONEY', '-'),
(719, 'LINKAJA45', 'LINKAJA45', 'LinkAja', 'LinkAja Rp 45.000', 'null', 0, 0, 52047.8, 48363, 47212, 184240, 0, 'Normal', 'DF', 'EMONEY', '-'),
(720, 'LA55', 'LA55', 'LinkAja', 'LinkAja Rp 55.000', 'null', 0, 0, 63421.25, 58931.25, 57528, 224500, 0, 'Normal', 'DF', 'EMONEY', '-'),
(721, 'LINKAJA80', 'LINKAJA80', 'LinkAja', 'LinkAja Rp 80.000', 'null', 0, 0, 90518.65, 84110.25, 82108, 320420, 0, 'Normal', 'DF', 'EMONEY', '-'),
(729, 'TSELST5', 'TSELST5', 'TELKOMSEL', 'Telkomsel Telepon Pas 5.000', 'null', 0, 0, 5079.35, 4719.75, 4607, 17980, 0, 'Normal', 'DF', 'SMSDANTELPON', 'Telepon 80 menit sesama, 20 menit semua op 1 Hari (sesuai zona)'),
(730, 'TSELST100', 'TSELST100', 'TELKOMSEL', 'Telkomsel Telepon Pas 100.000', 'null', 0, 0, 109073.25, 101351.25, 98938, 386100, 0, 'Normal', 'DF', 'SMSDANTELPON', 'Telepon 2250 menit sesama, 250 menit semua op 30 Hari (sesuai zona)'),
(731, 'SHD4', 'SHD4', 'Transvision', 'Samsung HD Paket Sport / 1 Bulan', 'null', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'VGAME', 'Fox sport Hd 1,2 dan 3, Fight sport'),
(732, 'SHD2', 'SHD2', 'Transvision', 'Samsung HD Paket Jepang / 1 Bulan', 'null', 0, 0, 15255, 14175, 13838, 54000, 0, 'Normal', 'DF', 'VGAME', 'ANIMAX, ANIPLUS, WAKU WAKU JAPAN'),
(735, 'CN100', 'CN100', 'CHINA TOPUP', 'China 100', 'null', 0, 0, 376318.25, 349676.25, 341351, 1332100, 0, 'Normal', 'DF', 'VGAME', 'China 100'),
(736, 'CN50', 'CN50', 'CHINA TOPUP', 'China 50', 'null', 0, 0, 188173.25, 174851.25, 170688, 666100, 0, 'Normal', 'DF', 'VGAME', 'China 50'),
(737, 'CN30', 'CN30', 'CHINA TOPUP', 'China 30', 'null', 0, 0, 112915.25, 104921.25, 102423, 399700, 0, 'Normal', 'DF', 'VGAME', 'China 30'),
(738, 'LOL420', 'LOL420', 'League of Legends Wild Rift', 'League of Legends Wild Rift 420 Wild Cores', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(739, 'LOL700', 'LOL700', 'League of Legends Wild Rift', 'League of Legends Wild Rift 700 Wild Cores', 'null', 0, 0, 87688, 81480, 79540, 310400, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(740, 'LOL2400', 'LOL2400', 'League of Legends Wild Rift', 'League of Legends Wild Rift 2400 Wild Cores', 'null', 0, 0, 274025, 254625, 248563, 970000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(741, 'LOL1375', 'LOL1375', 'League of Legends Wild Rift', 'League of Legends Wild Rift 1375 Wild Cores', 'null', 0, 0, 164415, 152775, 149138, 582000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(742, 'LOL4000', 'LOL4000', 'League of Legends Wild Rift', 'League of Legends Wild Rift 4000 Wild Cores', 'null', 0, 0, 438468.25, 407426.25, 397726, 1552100, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Riot Id Anda + Tag. Buka halaman profil akun dan salin Riot ID+Tag menggunakan tombol yang tersedia disamping Riot ID. (Contoh: contohriotid#SEA)'),
(743, 'V420', 'V420', 'Valorant', 'Valorant 420 Points', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(744, 'V700', 'V700', 'Valorant', 'Valorant 700 Points', 'null', 0, 0, 87688, 81480, 79540, 310400, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(745, 'V1375', 'V1375', 'Valorant', 'Valorant 1375 Points', 'null', 0, 0, 164415, 152775, 149138, 582000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(746, 'V2400', 'V2400', 'Valorant', 'Valorant 2400 Points', 'null', 0, 0, 274025, 254625, 248563, 970000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(747, 'V4000', 'V4000', 'Valorant', 'Valorant 4000 Points', 'null', 0, 0, 438468.25, 407426.25, 397726, 1552100, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(748, 'V8150', 'V8150', 'Valorant', 'Valorant 8150 Points', 'null', 0, 0, 876908.25, 814826.25, 795426, 3104100, 0, 'Normal', 'DF', 'VGAME', 'masukkan username akun game anda.'),
(749, 'GI60', 'GI60', 'Genshin Impact', 'Genshin Impact 60 Genesis Crystals', 'null', 0, 0, 13221, 12285, 11993, 46800, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(750, 'GI300', 'GI300', 'Genshin Impact', 'Genshin Impact 300+30 Genesis Crystals', 'null', 0, 0, 66331, 61635, 60168, 234800, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(751, 'GI1980', 'GI1980', 'Genshin Impact', 'Genshin Impact 1980+260 Genesis Crystals', 'null', 0, 0, 433920, 403200, 393600, 1536000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(752, 'GI980', 'GI980', 'Genshin Impact', 'Genshin Impact 980+110 Genesis Crystals', 'null', 0, 0, 203400, 189000, 184500, 720000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(753, 'GI6480', 'GI6480', 'Genshin Impact', 'Genshin Impact 6480+1600 Genesis Crystals', 'null', 0, 0, 1333400, 1239000, 1209500, 4720000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(754, 'GI3280', 'GI3280', 'Genshin Impact', 'Genshin Impact 3280+600 Genesis Crystals', 'null', 0, 0, 678000, 630000, 615000, 2400000, 0, 'Normal', 'DF', 'VGAME', 'Gabungan id server dan UID'),
(755, 'ALM90', 'ALM90', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 1 (90 Gold)', 'null', 0, 0, 16356.75, 15198.75, 14837, 57900, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(756, 'APM500', 'APM500', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 4 (500 Gold)', 'null', 0, 0, 66331, 61635, 60168, 234800, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(757, 'APM5650', 'APM5650', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 16 (5650 Gold)', 'null', 0, 0, 660033, 613305, 598703, 2336400, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(758, 'APM1050', 'APM1050', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 6 (1050 Gold)', 'null', 0, 0, 132775, 123375, 120438, 470000, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(759, 'APM280', 'APM280', 'Apex Legends Mobile', 'Apex Legends Mobile Syndicate Gold Pack 2 (280 Gold)', 'null', 0, 0, 35934, 33390, 32595, 127200, 0, 'Normal', 'DF', 'VGAME', 'Masukan ID Apex Legends Mobile'),
(760, 'SP10', 'SP10', 'SHOPEE PAY', 'SHOPEE PAY 10.000', 'null', 0, 0, 11526, 10710, 10455, 40800, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 10.000'),
(761, 'Sp20', 'Sp20', 'SHOPEE PAY', 'SHOPEE PAY 20.000', 'null', 0, 0, 23854.3, 22165.5, 21638, 84440, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 20.000'),
(762, 'Sp30', 'Sp30', 'SHOPEE PAY', 'SHOPEE PAY 30.000', 'null', 0, 0, 33758.75, 31368.75, 30622, 119500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 30.000'),
(763, 'Sp50', 'Sp50', 'SHOPEE PAY', 'SHOPEE PAY 50.000', 'null', 0, 0, 56358.75, 52368.75, 51122, 199500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 50.000'),
(764, 'Sp80', 'Sp80', 'SHOPEE PAY', 'SHOPEE PAY 80.000', 'null', 0, 0, 90258.75, 83868.75, 81872, 319500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 80.000'),
(765, 'Sp100', 'Sp100', 'SHOPEE PAY', 'SHOPEE PAY 100.000', 'null', 0, 0, 112858.75, 104868.75, 102372, 399500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 100.000'),
(766, 'Sp150', 'Sp150', 'SHOPEE PAY', 'SHOPEE PAY 150.000', 'null', 0, 0, 169358.75, 157368.75, 153622, 599500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 150.000'),
(767, 'Sp200', 'Sp200', 'SHOPEE PAY', 'SHOPEE PAY 200.000', 'null', 0, 0, 225858.75, 209868.75, 204872, 799500, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 200.000'),
(768, 'Sp300', 'Sp300', 'SHOPEE PAY', 'SHOPEE PAY 300.000', 'null', 0, 0, 338779.65, 314795.25, 307300, 1199220, 0, 'Normal', 'DF', 'EMONEY', 'SHOPEE PAY 300.000'),
(769, 'D10', 'D10', 'DOKU', 'Doku 10.000', 'null', 0, 0, 11780.25, 10946.25, 10686, 41700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(770, 'D15', 'D15', 'DOKU', 'Doku 15.000', 'null', 0, 0, 17430.25, 16196.25, 15811, 61700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(771, 'D20', 'D20', 'DOKU', 'Doku 20.000', 'null', 0, 0, 23080.25, 21446.25, 20936, 81700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(772, 'D50', 'D50', 'DOKU', 'Doku 50.000', 'null', 0, 0, 56980.25, 52946.25, 51686, 201700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(773, 'D70', 'D70', 'DOKU', 'Doku 70.000', 'null', 0, 0, 79580.25, 73946.25, 72186, 281700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(774, 'D80', 'D80', 'DOKU', 'Doku 80.000', 'null', 0, 0, 90880.25, 84446.25, 82436, 321700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(775, 'D100', 'D100', 'DOKU', 'Doku 100.000', 'null', 0, 0, 113480.25, 105446.25, 102936, 401700, 0, 'Normal', 'DF', 'EMONEY', 'masukkan DOKU ID sebagai nomor tujuan'),
(776, 'HF60', 'HF60', 'Hyper Front', 'Hyper Front SEA 60 Star Quartz', 'null', 0, 0, 15006.4, 13944, 13612, 53120, 0, 'Normal', 'DF', 'VGAME', 'Input User Id Hyper Front SEA'),
(777, 'HF1280', 'HF1280', 'Hyper Front', 'Hyper Front SEA 1.280 Star Quartz', 'null', 0, 0, 302550.72, 281131.2, 274438, 1070976, 0, 'Normal', 'DF', 'VGAME', 'Input User Id Hyper Front SEA'),
(778, 'HF300', 'HF300', 'Hyper Front', 'Hyper Front SEA 300 Star Quartz', 'null', 0, 0, 75538.24, 70190.4, 68519, 267392, 0, 'Normal', 'DF', 'VGAME', 'Input User Id Hyper Front SEA'),
(779, 'HF1980', 'HF1980', 'Hyper Front', 'Hyper Front SEA 1.980 Star Quartz', 'null', 0, 0, 453880.32, 421747.2, 411706, 1606656, 0, 'Normal', 'DF', 'VGAME', 'Input User Id Hyper Front SEA'),
(780, 'LC120', 'LC120', 'LUDO CLUB', 'Ludo Club 120 Cash', 'null', 0, 0, 15085.5, 14017.5, 13684, 53400, 0, 'Normal', 'DF', 'VGAME', 'masukkan user id di game ludo'),
(781, 'LC700', 'LC700', 'LUDO CLUB', 'Ludo Club 700 Cash', 'null', 0, 0, 74184.5, 68932.5, 67291, 262600, 0, 'Normal', 'DF', 'VGAME', 'masukkan user id di game ludo'),
(782, 'LC250', 'LC250', 'LUDO CLUB', 'Ludo Club 250 Cash', 'null', 0, 0, 30142.75, 28008.75, 27342, 106700, 0, 'Normal', 'DF', 'VGAME', 'masukkan user id di game ludo'),
(783, 'LC3200', 'LC3200', 'LUDO CLUB', 'Ludo Club 3.200 Cash', 'null', 0, 0, 284675.25, 264521.25, 258223, 1007700, 0, 'Normal', 'DF', 'VGAME', 'masukkan user id di game ludo'),
(784, 'LOT90', 'LOT90', 'Light of Thel', 'Light of Thel 90 Crystals', 'null', 0, 0, 14012, 13020, 12710, 49600, 0, 'Normal', 'DF', 'VGAME', 'masukkan id game'),
(785, 'LOT450', 'LOT450', 'Light of Thel', 'Light of Thel 450 Crystals', 'null', 0, 0, 69608, 64680, 63140, 246400, 0, 'Normal', 'DF', 'VGAME', 'masukkan id game'),
(786, 'LOT900', 'LOT900', 'Light of Thel', 'Light of Thel 900 Crystals', 'null', 0, 0, 146900, 136500, 133250, 520000, 0, 'Normal', 'DF', 'VGAME', 'masukkan id game'),
(787, 'LOT1800', 'LOT1800', 'Light of Thel', 'Light of Thel 1800 Crystals', 'null', 0, 0, 282500, 262500, 256250, 1000000, 0, 'Normal', 'DF', 'VGAME', 'masukkan id game'),
(794, 'LS15k', 'LS15k', 'LOST SAGA', 'Lost Saga 15.000 Gold', 'null', 0, 0, 16385, 15225, 14863, 58000, 0, 'Normal', 'DF', 'VGAME', 'masukkan username game'),
(795, 'LS30K', 'LS30K', 'LOST SAGA', 'Lost Saga 30.000 Gold', 'null', 0, 0, 32657, 30345, 29623, 115600, 0, 'Normal', 'DF', 'VGAME', 'masukkan username game'),
(796, 'LS50K', 'LS50K', 'LOST SAGA', 'Lost Saga 50.000 Gold', 'null', 0, 0, 54353, 50505, 49303, 192400, 0, 'Normal', 'DF', 'VGAME', 'masukkan username game'),
(797, 'MOL5K', 'MOL5K', 'Mango Live', 'Mango Live 5000 Diamonds', 'null', 0, 0, 22029.35, 20469.75, 19982, 77980, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(798, 'MOL10k', 'MOL10k', 'Mango Live', 'Mango Live 10000 Diamonds', 'null', 0, 0, 44070, 40950, 39975, 156000, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(799, 'MOL20K', 'MOL20K', 'Mango Live', 'Mango Live 20000 Diamonds', 'null', 0, 0, 88083.5, 81847.5, 79899, 311800, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(800, 'MOL50K', 'MOL50K', 'Mango Live', 'Mango Live 50000 Diamonds', 'null', 0, 0, 220180.5, 204592.5, 199721, 779400, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(801, 'MOL100K', 'MOL100K', 'Mango Live', 'Mango Live 100000 Diamonds', 'null', 0, 0, 440304.5, 409132.5, 399391, 1558600, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(802, 'MOL250K', 'MOL250K', 'Mango Live', 'Mango Live 250000 Diamonds', 'null', 0, 0, 1100535.25, 1022621.25, 998273, 3895700, 0, 'Normal', 'DF', 'VGAME', 'masukan ID Mango Live'),
(803, 'BA75', 'BA75', 'Bullet Angel', 'Bullet Angel 75 gems', 'null', 0, 0, 10825.4, 10059, 9820, 38320, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(804, 'BA220', 'BA220', 'Bullet Angel', 'Bullet Angel 220 gems', 'null', 0, 0, 32374.5, 30082.5, 29366, 114600, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(805, 'BA146', 'BA146', 'Bullet Angel', 'Bullet Angel 146 gems', 'null', 0, 0, 21922, 20370, 19885, 77600, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(806, 'BA660', 'BA660', 'Bullet Angel', 'Bullet Angel 660 gems', 'null', 0, 0, 96841, 89985, 87843, 342800, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(807, 'BA366', 'BA366', 'Bullet Angel', 'Bullet Angel 366 gems', 'null', 0, 0, 53872.75, 50058.75, 48867, 190700, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(808, 'BA1100', 'BA1100', 'Bullet Angel', 'Bullet Angel 1100 gems', 'null', 0, 0, 161335.75, 149913.75, 146344, 571100, 0, 'Normal', 'DF', 'VGAME', 'langsung masuk ke akun.'),
(809, 'OM6', 'OM6', 'One Punch Man', 'One Punch Man 6 Dana', 'null', 0, 0, 10735, 9975, 9738, 38000, 0, 'Normal', 'DF', 'VGAME', '-'),
(810, 'OM109', 'OM109', 'One Punch Man', 'One Punch Man 109 Dana', 'null', 0, 0, 217525, 202125, 197313, 770000, 0, 'Normal', 'DF', 'VGAME', '-'),
(811, 'OM37', 'OM37', 'One Punch Man', 'One Punch Man 37 Dana', 'null', 0, 0, 72885, 67725, 66113, 258000, 0, 'Normal', 'DF', 'VGAME', '-'),
(812, 'OM904', 'OM904', 'One Punch Man', 'One Punch Man 904 Dana', 'null', 0, 0, 1813650, 1685250, 1645125, 6420000, 0, 'Normal', 'DF', 'VGAME', '-'),
(813, 'OM362', 'OM362', 'One Punch Man', 'One Punch Man 362 Dana', 'null', 0, 0, 728850, 677250, 661125, 2580000, 0, 'Normal', 'DF', 'VGAME', '-'),
(814, 'KOV44', 'KOV44', 'Knights of Valour', 'Knights of Valour 44 Gold', 'null', 0, 0, 8768.8, 8148, 7954, 31040, 0, 'Normal', 'DF', 'VGAME', '-'),
(815, 'KOV55', 'KOV55', 'Knights of Valour', 'Knights of Valour 55 Gold', 'null', 0, 0, 10961, 10185, 9943, 38800, 0, 'Normal', 'DF', 'VGAME', '-'),
(816, 'KOV110', 'KOV110', 'Knights of Valour', 'Knights of Valour 110 Gold', 'null', 0, 0, 21922, 20370, 19885, 77600, 0, 'Normal', 'DF', 'VGAME', '-'),
(817, 'KOV275', 'KOV275', 'Knights of Valour', 'Knights of Valour 275 Gold', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', '-'),
(818, 'TAJ60', 'TAJ60', 'Tom and Jerry : Chase', 'Tom and Jerry: Chase 60 Diamond', 'null', 0, 0, 14023.3, 13030.5, 12720, 49640, 0, 'Normal', 'DF', 'VGAME', '-'),
(819, 'TAJ300', 'TAJ300', 'Tom and Jerry : Chase', 'Tom and Jerry: Chase 300 Diamond', 'null', 0, 0, 71218.25, 66176.25, 64601, 252100, 0, 'Normal', 'DF', 'VGAME', '-'),
(820, 'TAJ180', 'TAJ180', 'Tom and Jerry : Chase', 'Tom and Jerry: Chase 180 Diamond', 'null', 0, 0, 44889.25, 41711.25, 40718, 158900, 0, 'Normal', 'DF', 'VGAME', '-'),
(821, 'TAJ600', 'TAJ600', 'Tom and Jerry : Chase', 'Tom and Jerry: Chase 600 Diamond', 'null', 0, 0, 143538.25, 133376.25, 130201, 508100, 0, 'Normal', 'DF', 'VGAME', '-'),
(822, 'TAJ1200', 'TAJ1200', 'Tom and Jerry : Chase', 'Tom and Jerry: Chase 1200 Diamond', 'null', 0, 0, 245888, 228480, 223040, 870400, 0, 'Normal', 'DF', 'VGAME', '-'),
(823, 'H60', 'H60', 'HAGO', 'Hago 60 Diamonds', 'null', 0, 0, 18509.4, 17199, 16790, 65520, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(824, 'H10K', 'H10K', 'HAGO', 'Hago 10000 Diamonds', 'null', 0, 0, 3062808.5, 2845972.5, 2778211, 10841800, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(825, 'H3K', 'H3K', 'HAGO', 'Hago 3000 Diamonds', 'null', 0, 0, 918882.1, 853828.5, 833499, 3252680, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(826, 'H2900', 'H2900', 'HAGO', 'Hago 2900 Diamonds', 'null', 0, 0, 888254.58, 825369.3, 805718, 3144264, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(827, 'H1800', 'H1800', 'HAGO', 'Hago 1800 Diamonds', 'null', 0, 0, 551351.86, 512318.1, 500120, 1951688, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(828, 'H800', 'H800', 'HAGO', 'Hago 800 Diamonds', 'null', 0, 0, 245076.66, 227726.1, 222304, 867528, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(829, 'H375', 'H375', 'HAGO', 'Hago 375 Diamonds', 'null', 0, 0, 141250, 131250, 128125, 500000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID Hago Anda'),
(830, 'MSW6k', 'MSW6k', 'Marvel Super War', 'Marvel Super War 6000 Star Credits', 'null', 0, 0, 1525500, 1417500, 1383750, 5400000, 0, 'Normal', 'DF', 'VGAME', 'Marvel Super War 6000 Star Credits'),
(831, 'MSW2950', 'MSW2950', 'Marvel Super War', 'Marvel Super War 2950 Star Credits', 'null', 0, 0, 757100, 703500, 686750, 2680000, 0, 'Normal', 'DF', 'VGAME', 'Marvel Super War 2950 Star Credits'),
(832, 'MSW1155', 'MSW1155', 'Marvel Super War', 'Marvel Super War 1155 Star Credits', 'null', 0, 0, 305100, 283500, 276750, 1080000, 0, 'Normal', 'DF', 'VGAME', 'Marvel Super War 1155 Star Credits'),
(833, 'MSW565', 'MSW565', 'Marvel Super War', 'Marvel Super War 565 Star Credits', 'null', 0, 0, 152550, 141750, 138375, 540000, 0, 'Normal', 'DF', 'VGAME', 'Marvel Super War 565 Star Credits'),
(834, 'MSW1765', 'MSW1765', 'Marvel Super War', 'Marvel Super War 1765 Star Credits', 'null', 0, 0, 464430, 431550, 421275, 1644000, 0, 'Normal', 'DF', 'VGAME', 'Marvel Super War 1765 Star Credits'),
(835, 'TOJ90', 'TOJ90', 'Tales of Jades: Hwarang Diamonds', 'Hwarang 90 Diamonds', 'null', 0, 0, 15594, 14490, 14145, 55200, 0, 'Normal', 'DF', 'VGAME', 'Hwarang 90 Diamonds'),
(836, 'TOJ900', 'TOJ900', 'Tales of Jades: Hwarang Diamonds', 'Hwarang 900 Diamonds', 'null', 0, 0, 155702.7, 144679.5, 141235, 551160, 0, 'Normal', 'DF', 'VGAME', 'Hwarang 900 Diamonds'),
(837, 'TOJ450', 'TOJ450', 'Tales of Jades: Hwarang Diamonds', 'Hwarang 450 Diamonds', 'null', 0, 0, 77873.95, 72360.75, 70638, 275660, 0, 'Normal', 'DF', 'VGAME', 'Hwarang 450 Diamonds'),
(838, 'SOO90', 'SOO90', 'Scroll of Onmyoji', 'Sakura & Sword 90 Gioks', 'null', 0, 0, 15893.45, 14768.25, 14417, 56260, 0, 'Normal', 'DF', 'VGAME', 'Sakura & Sword 90 Gioks'),
(839, 'SOO450', 'SOO450', 'Scroll of Onmyoji', 'Sakura & Sword 450 Gioks', 'null', 0, 0, 79467.25, 73841.25, 72083, 281300, 0, 'Normal', 'DF', 'VGAME', 'Sakura & Sword 450 Gioks'),
(840, 'SOO900', 'SOO900', 'Scroll of Onmyoji', 'Sakura & Sword 900 Gioks', 'null', 0, 0, 158934.5, 147682.5, 144166, 562600, 0, 'Normal', 'DF', 'VGAME', 'Sakura & Sword 900 Gioks'),
(841, 'SOO1350', 'SOO1350', 'Scroll of Onmyoji', 'Sakura & Sword 1350 Gioks', 'null', 0, 0, 238401.75, 221523.75, 216249, 843900, 0, 'Normal', 'DF', 'VGAME', 'Sakura & Sword 1350 Gioks'),
(842, 'LMS22', 'LMS22', 'Lumia Saga', 'Lumia Saga 22 Diamonds', 'null', 0, 0, 4853.35, 4509.75, 4402, 17180, 0, 'Normal', 'DF', 'VGAME', 'Lumia Saga 22 Diamonds'),
(843, 'LMS95', 'LMS95', 'Lumia Saga', 'Lumia Saga 95 Diamonds', 'null', 0, 0, 21498.25, 19976.25, 19501, 76100, 0, 'Normal', 'DF', 'VGAME', 'Lumia Saga 95 Diamonds'),
(844, 'LMS190', 'LMS190', 'Lumia Saga', 'Lumia Saga 190 Diamonds', 'null', 0, 0, 42985.2, 39942, 38991, 152160, 0, 'Normal', 'DF', 'VGAME', 'Lumia Saga 190 Diamonds'),
(845, 'LMS350', 'LMS350', 'Lumia Saga', 'Lumia Saga 350 Diamonds', 'null', 0, 0, 75190.2, 69867, 68204, 266160, 0, 'Normal', 'DF', 'VGAME', 'Lumia Saga 350 Diamonds'),
(846, 'LMS960', 'LMS960', 'Lumia Saga', 'Lumia Saga 960 Diamonds', 'null', 0, 0, 214745.2, 199542, 194791, 760160, 0, 'Normal', 'DF', 'VGAME', 'Lumia Saga 960 Diamonds'),
(849, 'IP200', 'IP200', 'IndoPlay', 'IndoPlay 200 Mango', 'null', 0, 0, 21922, 20370, 19885, 77600, 0, 'Normal', 'DF', 'VGAME', '-'),
(851, 'IP100', 'IP100', 'IndoPlay', 'IndoPlay 100 Mango', 'null', 0, 0, 10961, 10185, 9943, 38800, 0, 'Normal', 'DF', 'VGAME', '-'),
(852, 'LAC65', 'LAC65', 'LifeAfter Credits', 'LifeAfter 65 Credits', 'null', 0, 0, 14204.1, 13198.5, 12884, 50280, 0, 'Normal', 'DF', 'VGAME', '-'),
(853, 'LAC558', 'LAC558', 'LifeAfter Credits', 'LifeAfter 558 Credits', 'null', 0, 0, 115825, 107625, 105063, 410000, 0, 'Normal', 'DF', 'VGAME', '-'),
(854, 'LAC330', 'LAC330', 'LifeAfter Credits', 'LifeAfter 330 Credits', 'null', 0, 0, 72433, 67305, 65703, 256400, 0, 'Normal', 'DF', 'VGAME', '-'),
(855, 'LAC1108', 'LAC1108', 'LifeAfter Credits', 'LifeAfter 1108 Credits', 'null', 0, 0, 217299, 201915, 197108, 769200, 0, 'Normal', 'DF', 'VGAME', '-'),
(856, 'CC90', 'CC90', 'Chaos Crisis', 'Chaos Crisis 90 Diamonds', 'null', 0, 0, 15594, 14490, 14145, 55200, 0, 'Normal', 'DF', 'VGAME', '-'),
(857, 'CC450', 'CC450', 'Chaos Crisis', 'Chaos Crisis 450 Diamonds', 'null', 0, 0, 77873.95, 72360.75, 70638, 275660, 0, 'Normal', 'DF', 'VGAME', '-'),
(858, 'CC900', 'CC900', 'Chaos Crisis', 'Chaos Crisis 900 Diamonds', 'null', 0, 0, 155702.7, 144679.5, 141235, 551160, 0, 'Normal', 'DF', 'VGAME', '-'),
(859, 'CC1840', 'CC1840', 'Chaos Crisis', 'Chaos Crisis 1840 Diamonds', 'null', 0, 0, 311360.2, 289317, 282429, 1102160, 0, 'Normal', 'DF', 'VGAME', '-'),
(860, 'ROH500', 'ROH500', 'Ride Out Heroes', 'Ride Out Heroes 500 Token', 'null', 0, 0, 79439, 73815, 72058, 281200, 0, 'Normal', 'DF', 'VGAME', '-'),
(861, 'ROH100', 'ROH100', 'Ride Out Heroes', 'Ride Out Heroes 100 Tokens', 'null', 0, 0, 15831.3, 14710.5, 14360, 56040, 0, 'Normal', 'DF', 'VGAME', '-'),
(862, 'ROH1k', 'ROH1k', 'Ride Out Heroes', 'Ride Out Heroes 1000 Tokens', 'null', 0, 0, 158793.25, 147551.25, 144038, 562100, 0, 'Normal', 'DF', 'VGAME', '-'),
(863, 'ROH3k', 'ROH3k', 'Ride Out Heroes', 'Ride Out Heroes 3000 Tokens', 'null', 0, 0, 476323.25, 442601.25, 432063, 1686100, 0, 'Normal', 'DF', 'VGAME', '-'),
(864, 'ROH2k', 'ROH2k', 'Ride Out Heroes', 'Ride Out Heroes 2000 Tokens', 'null', 0, 0, 317558.25, 295076.25, 288051, 1124100, 0, 'Normal', 'DF', 'VGAME', '-'),
(865, 'PT45', 'PT45', 'Poker Texas', 'Poker Texas 4.5B Koin', 'null', 0, 0, 536795.2, 498792, 486916, 1900160, 0, 'Normal', 'DF', 'VGAME', '-'),
(866, 'PT16', 'PT16', 'Poker Texas', 'Poker Texas 1.6B Koin', 'null', 0, 0, 214745.2, 199542, 194791, 760160, 0, 'Normal', 'DF', 'VGAME', '-'),
(867, 'PT450', 'PT450', 'Poker Texas', 'Poker Texas 450M Koin', 'null', 0, 0, 80557.7, 74854.5, 73072, 285160, 0, 'Normal', 'DF', 'VGAME', '-'),
(868, 'PT700', 'PT700', 'Poker Texas', 'Poker Texas 700M Koin', 'null', 0, 0, 107395.2, 99792, 97416, 380160, 0, 'Normal', 'DF', 'VGAME', '-'),
(869, 'SST20', 'SST20', 'Shining Spirit', 'Shining Spirit 20 Diamonds', 'null', 0, 0, 5412.7, 5029.5, 4910, 19160, 0, 'Normal', 'DF', 'VGAME', '-'),
(870, 'SST400', 'SST400', 'Shining Spirit', 'Shining Spirit 400 Diamonds', 'null', 0, 0, 107534.19, 99921.15, 97542, 380652, 0, 'Normal', 'DF', 'VGAME', '-'),
(871, 'SST1200', 'SST1200', 'Shining Spirit', 'Shining Spirit 1200 Diamonds', 'null', 0, 0, 322247.75, 299433.75, 292304, 1140700, 0, 'Normal', 'DF', 'VGAME', '-'),
(872, 'SST4k', 'SST4k', 'Shining Spirit', 'Shining Spirit 4000 Diamonds', 'null', 0, 0, 1073754.25, 997736.25, 973981, 3800900, 0, 'Normal', 'DF', 'VGAME', '-'),
(873, 'SG54', 'SG54', 'Snail Games', '54 Snail Coins', 'null', 0, 0, 21498.25, 19976.25, 19501, 76100, 0, 'Normal', 'DF', 'VGAME', '-'),
(874, 'SG203', 'SG203', 'Snail Games', '203 Snail Coins', 'null', 0, 0, 80557.7, 74854.5, 73072, 285160, 0, 'Normal', 'DF', 'VGAME', '-'),
(875, 'SG541', 'SG541', 'Snail Games', '541 Snail Coins', 'null', 0, 0, 214745.2, 199542, 194791, 760160, 0, 'Normal', 'DF', 'VGAME', '-'),
(876, 'SG1351', 'SG1351', 'Snail Games', '1351 Snail Coins', 'null', 0, 0, 536795.2, 498792, 486916, 1900160, 0, 'Normal', 'DF', 'VGAME', '-'),
(877, 'Wa495', 'Wa495', 'Werewolf (Party Game)', 'Werewolf 495 Diamonds', 'null', 0, 0, 180856.5, 168052.5, 164051, 640200, 0, 'Normal', 'DF', 'VGAME', '-'),
(878, 'WW165', 'WW165', 'Werewolf (Party Game)', 'Werewolf 165 Diamonds', 'null', 0, 0, 60285.5, 56017.5, 54684, 213400, 0, 'Normal', 'DF', 'VGAME', '-'),
(879, 'WW99', 'WW99', 'Werewolf (Party Game)', 'Werewolf 99 Diamonds', 'null', 0, 0, 36171.3, 33610.5, 32810, 128040, 0, 'Normal', 'DF', 'VGAME', '-'),
(880, 'WW30', 'WW30', 'Werewolf (Party Game)', 'Werewolf 30 Diamonds', 'null', 0, 0, 10961, 10185, 9943, 38800, 0, 'Normal', 'DF', 'VGAME', '-'),
(881, 'BC533', 'BC533', 'Boyaa Capsa Susun', 'Boyaa Capsa Susun 533M Koin', 'null', 0, 0, 54805, 50925, 49713, 194000, 0, 'Normal', 'DF', 'VGAME', '-'),
(882, 'BC112', 'BC112', 'Boyaa Capsa Susun', 'Boyaa Capsa Susun 1.12B Koin', 'null', 0, 0, 107745.5, 100117.5, 97734, 381400, 0, 'Normal', 'DF', 'VGAME', '-'),
(883, 'BC229', 'BC229', 'Boyaa Capsa Susun', 'Boyaa Capsa Susun 2.29B Koin', 'null', 0, 0, 219220, 203700, 198850, 776000, 0, 'Normal', 'DF', 'VGAME', '-'),
(884, 'BC123', 'BC123', 'Boyaa Capsa Susun', 'Boyaa Capsa Susun 1.23B Koin', 'null', 0, 0, 119215, 110775, 108138, 422000, 0, 'Normal', 'DF', 'VGAME', '-'),
(885, 'ROFPC60', 'ROFPC60', 'Rules of Survival PC', 'Rules of Survival PC 60 Diamond', 'null', 0, 0, 16260.7, 15109.5, 14750, 57560, 0, 'Normal', 'DF', 'VGAME', '-'),
(886, 'ROFPC300', 'ROFPC300', 'Rules of Survival PC', 'Rules of Survival PC 300 Diamond', 'null', 0, 0, 80851.5, 75127.5, 73339, 286200, 0, 'Normal', 'DF', 'VGAME', '-'),
(887, 'ROFPC3000', 'ROFPC3000', 'Rules of Survival PC', 'Rules of Survival PC 3000 Diamond', 'null', 0, 0, 805774.75, 748728.75, 730902, 2852300, 0, 'Normal', 'DF', 'VGAME', '-'),
(888, 'ROFPC600', 'ROFPC600', 'Rules of Survival PC', 'Rules of Survival PC 600 Diamond', 'null', 0, 0, 161420.5, 149992.5, 146421, 571400, 0, 'Normal', 'DF', 'VGAME', '-'),
(889, 'ROFPC120', 'ROFPC120', 'Rules of Survival PC', 'Rules of Survival PC 120 Diamond', 'null', 0, 0, 32487.5, 30187.5, 29469, 115000, 0, 'Normal', 'DF', 'VGAME', '-'),
(890, 'HE100', 'HE100', 'Heroes Evolved', 'Heroes Evolved 100 Tokens', 'null', 0, 0, 18304.87, 17008.95, 16604, 64796, 0, 'Normal', 'DF', 'VGAME', '-'),
(891, 'HE2500', 'HE2500', 'Heroes Evolved', 'Heroes Evolved 2500 Tokens', 'null', 0, 0, 367193.5, 341197.5, 333074, 1299800, 0, 'Normal', 'DF', 'VGAME', '-'),
(892, 'HE14K', 'HE14K', 'Heroes Evolved', 'Heroes Evolved 14000 Tokens', 'null', 0, 0, 1819526, 1690710, 1650455, 6440800, 0, 'Normal', 'DF', 'VGAME', '-'),
(893, 'KOK255', 'KOK255', 'King of Kings', 'King of Kings 255 Coupons', 'null', 0, 0, 65104.95, 60495.75, 59055, 230460, 0, 'Normal', 'DF', 'VGAME', '-'),
(894, 'KOK638', 'KOK638', 'King of Kings', 'King of Kings 638 Coupons', 'null', 0, 0, 162397.95, 150900.75, 147308, 574860, 0, 'Normal', 'DF', 'VGAME', '-'),
(895, 'KOK1064', 'KOK1064', 'King of Kings', 'King of Kings 1064 Coupons', 'null', 0, 0, 269747.95, 250650.75, 244683, 954860, 0, 'Normal', 'DF', 'VGAME', '-'),
(896, 'JD64', 'JD64', 'Jade Dynasty', 'Jade Dynasty 64 Tael', 'null', 0, 0, 10881.9, 10111.5, 9871, 38520, 0, 'Normal', 'DF', 'VGAME', '-'),
(897, 'JD636', 'JD636', 'Jade Dynasty', 'Jade Dynasty 636 Tael', 'null', 0, 0, 108028, 100380, 97990, 382400, 0, 'Normal', 'DF', 'VGAME', '-'),
(898, 'JD1598', 'JD1598', 'Jade Dynasty', 'Jade Dynasty 1598 Tael', 'null', 0, 0, 268770.5, 249742.5, 243796, 951400, 0, 'Normal', 'DF', 'VGAME', '-'),
(899, 'JD3179', 'JD3179', 'Jade Dynasty', 'Jade Dynasty 3179 Tael', 'null', 0, 0, 537173.75, 499143.75, 487259, 1901500, 0, 'Normal', 'DF', 'VGAME', '-'),
(900, 'LOD100', 'LOD100', 'Legacy of Discord - Furious Wings', 'Legacy Of Discord 100 Diamonds', 'null', 0, 0, 15893.45, 14768.25, 14417, 56260, 0, 'Normal', 'DF', 'VGAME', '-'),
(901, 'LOD1k', 'LOD1k', 'Legacy of Discord - Furious Wings', 'Legacy Of Discord 1000 Diamonds', 'null', 0, 0, 158934.5, 147682.5, 144166, 562600, 0, 'Normal', 'DF', 'VGAME', '-'),
(902, 'LOD3k', 'LOD3k', 'Legacy of Discord - Furious Wings', 'Legacy Of Discord 3000 Diamonds', 'null', 0, 0, 476803.5, 443047.5, 432499, 1687800, 0, 'Normal', 'DF', 'VGAME', '-'),
(903, 'LOD5k', 'LOD5k', 'Legacy of Discord - Furious Wings', 'Legacy Of Discord 5000 Diamonds', 'null', 0, 0, 794672.5, 738412.5, 720831, 2813000, 0, 'Normal', 'DF', 'VGAME', '-'),
(904, 'EOC100', 'EOC100', 'Era of Celestial', 'Era of Celestial 100 Diamonds', 'null', 0, 0, 15893.45, 14768.25, 14417, 56260, 0, 'Normal', 'DF', 'VGAME', '-'),
(905, 'EOC1000', 'EOC1000', 'Era of Celestial', 'Era of Celestial 1000 Diamonds', 'null', 0, 0, 158934.5, 147682.5, 144166, 562600, 0, 'Normal', 'DF', 'VGAME', '-'),
(906, 'EOC500', 'EOC500', 'Era of Celestial', 'Era of Celestial 500 Diamonds', 'null', 0, 0, 79467.25, 73841.25, 72083, 281300, 0, 'Normal', 'DF', 'VGAME', '-'),
(907, 'DNM1800', 'DNM1800', 'Dragon Nest M - SEA Koram', 'Dragon Nest 1800 Berlian', 'null', 0, 0, 322530.25, 299696.25, 292561, 1141700, 0, 'Normal', 'DF', 'VGAME', '-'),
(908, 'DNM900', 'DNM900', 'Dragon Nest M - SEA Koram', 'Dragon Nest 900 Berlian', 'null', 0, 0, 161335.75, 149913.75, 146344, 571100, 0, 'Normal', 'DF', 'VGAME', '-'),
(910, 'DNM450', 'DNM450', 'Dragon Nest M - SEA Koram', 'Dragon Nest 450 Berlian', 'null', 0, 0, 80823.25, 75101.25, 73313, 286100, 0, 'Normal', 'DF', 'VGAME', '-'),
(911, 'BM120', 'BM120', 'Bleach Mobile 3D', 'Bleach Mobile 3D 120 Kristal', 'null', 0, 0, 21594.3, 20065.5, 19588, 76440, 0, 'Normal', 'DF', 'VGAME', '-'),
(912, 'BM30', 'BM30', 'Bleach Mobile 3D', 'Bleach Mobile 3D 30 Kristal', 'null', 0, 0, 5480.5, 5092.5, 4971, 19400, 0, 'Normal', 'DF', 'VGAME', '-'),
(913, 'BM300', 'BM300', 'Bleach Mobile 3D', 'Bleach Mobile 3D 300 Kristal', 'null', 0, 0, 53816.25, 50006.25, 48816, 190500, 0, 'Normal', 'DF', 'VGAME', '-'),
(914, 'DLNAC', 'DLNAC', 'Dancing Love', 'Dancing Love Normal Advanced Card', 'null', 0, 0, 95767.5, 88987.5, 86869, 339000, 0, 'Normal', 'DF', 'VGAME', '-'),
(915, 'DL499', 'DL499', 'Dancing Love', 'Dancing Love Investment 4.99', 'null', 0, 0, 80851.5, 75127.5, 73339, 286200, 0, 'Normal', 'DF', 'VGAME', '-'),
(916, 'DL099', 'DL099', 'Dancing Love', 'Dancing Love Investment 0.99', 'null', 0, 0, 16368.05, 15209.25, 14847, 57940, 0, 'Normal', 'DF', 'VGAME', '-'),
(917, 'DL999', 'DL999', 'Dancing Love', 'Dancing Love 9.99', 'null', 0, 0, 160403.5, 149047.5, 145499, 567800, 0, 'Normal', 'DF', 'VGAME', '-'),
(918, 'DLGM', 'DLGM', 'Dancing Love', 'Dancing Love Gold Member', 'null', 0, 0, 192495.5, 178867.5, 174609, 681400, 0, 'Normal', 'DF', 'VGAME', '-'),
(919, 'LN85', 'LN85', 'Love Nikki', '85 Diamonds', 'null', 0, 0, 16130.75, 14988.75, 14632, 57100, 0, 'Normal', 'DF', 'VGAME', 'Love Nikki 85 Diamonds'),
(920, 'LN440', 'LN440', 'Love Nikki', '440 Diamonds', 'null', 0, 0, 80557.7, 74854.5, 73072, 285160, 0, 'Normal', 'DF', 'VGAME', 'Love Nikki 440 Diamonds'),
(921, 'LN285', 'LN285', 'Love Nikki', '258 Diamonds', 'null', 0, 0, 48352.7, 44929.5, 43860, 171160, 0, 'Normal', 'DF', 'VGAME', 'Love Nikki 258 Diamonds'),
(922, 'LN880', 'LN880', 'Love Nikki', '880 Diamonds', 'null', 0, 0, 159996.7, 148669.5, 145130, 566360, 0, 'Normal', 'DF', 'VGAME', 'Love Nikki 880 Diamonds'),
(923, 'LN1760', 'LN1760', 'Love Nikki', '1760 Diamonds', 'null', 0, 0, 321021.7, 298294.5, 291192, 1136360, 0, 'Normal', 'DF', 'VGAME', 'Love Nikki 1760 Diamonds'),
(924, 'S80', 'S80', 'Starpass', '80 Goldstar', 'null', 0, 0, 10757.6, 9996, 9758, 38080, 0, 'Normal', 'DF', 'VGAME', '80 Goldstar'),
(925, 'S200', 'S200', 'Starpass', '200 Goldstar', 'null', 0, 0, 32250.2, 29967, 29254, 114160, 0, 'Normal', 'DF', 'VGAME', '200 Goldstar'),
(926, 'S400', 'S400', 'Starpass', '400 Goldstar', 'null', 0, 0, 53720.2, 49917, 48729, 190160, 0, 'Normal', 'DF', 'VGAME', '400 Goldstar'),
(927, 'S800', 'S800', 'Starpass', '800 Goldstar', 'null', 0, 0, 107395.2, 99792, 97416, 380160, 0, 'Normal', 'DF', 'VGAME', '800 Goldstar'),
(928, 'SD10', 'SD10', 'Speed Drifters', 'Speed Drifters 10 Diamonds', 'null', 0, 0, 2169.6, 2016, 1968, 7680, 0, 'Normal', 'DF', 'VGAME', '10 Diamonds'),
(930, 'SD3134', 'SD3134', 'Speed Drifters', 'Speed Drifters 3134 Diamonds', 'null', 0, 0, 536795.2, 498792, 486916, 1900160, 0, 'Normal', 'DF', 'VGAME', '3134 Diamonds'),
(931, 'SD1845', 'SD1845', 'Speed Drifters', 'Speed Drifters 1845 Diamonds', 'null', 0, 0, 322095.2, 299292, 292166, 1140160, 0, 'Normal', 'DF', 'VGAME', '1845 Diamonds'),
(932, 'SD25', 'SD25', 'Speed Drifters', 'Speed Drifters 25 Diamonds', 'null', 0, 0, 5390.1, 5008.5, 4889, 19080, 0, 'Normal', 'DF', 'VGAME', '25 Diamonds'),
(933, 'SD1230', 'SD1230', 'Speed Drifters', 'Speed Drifters 1230 Diamonds', 'null', 0, 0, 214745.2, 199542, 194791, 760160, 0, 'Normal', 'DF', 'VGAME', '1230 Diamonds'),
(934, 'ROFM60', 'ROFM60', 'Rules of Survival Mobile', '60 Diamonds', 'null', 0, 0, 16130.75, 14988.75, 14632, 57100, 0, 'Normal', 'DF', 'VGAME', '60 Diamonds'),
(935, 'ROFM180', 'ROFM180', 'Rules of Survival Mobile', '180 Diamonds', 'null', 0, 0, 48352.7, 44929.5, 43860, 171160, 0, 'Normal', 'DF', 'VGAME', '180 Diamonds'),
(936, 'ROFM120', 'ROFM120', 'Rules of Survival Mobile', '120 Diamonds', 'null', 0, 0, 32250.2, 29967, 29254, 114160, 0, 'Normal', 'DF', 'VGAME', '120 Diamonds'),
(937, 'ROFM600', 'ROFM600', 'Rules of Survival Mobile', '600 Diamonds', 'null', 0, 0, 161070.2, 149667, 146104, 570160, 0, 'Normal', 'DF', 'VGAME', '600 Diamonds'),
(938, 'ROFM300', 'ROFM300', 'Rules of Survival Mobile', '300 Diamonds', 'null', 0, 0, 80557.7, 74854.5, 73072, 285160, 0, 'Normal', 'DF', 'VGAME', '300 Diamonds'),
(939, 'ROFM1200', 'ROFM1200', 'Rules of Survival Mobile', '1200 Diamonds', 'null', 0, 0, 322095.2, 299292, 292166, 1140160, 0, 'Normal', 'DF', 'VGAME', '1200 Diamonds'),
(940, 'MT100', 'MT100', 'MangaToon', 'MangaToon 100 Coins', 'null', 0, 0, 16999.72, 15796.2, 15420, 60176, 0, 'Normal', 'DF', 'VGAME', 'MangaToon 100 Coins'),
(941, 'MT600', 'MT600', 'MangaToon', 'MangaToon 600 Coins', 'null', 0, 0, 95275.95, 88530.75, 86423, 337260, 0, 'Normal', 'DF', 'VGAME', 'MangaToon 600 Coins'),
(942, 'MT1000', 'MT1000', 'MangaToon', 'MangaToon 1000 Coins', 'null', 0, 0, 158103.95, 146910.75, 143413, 559660, 0, 'Normal', 'DF', 'VGAME', 'MangaToon 1000 Coins'),
(943, 'MT10K', 'MT10K', 'MangaToon', 'MangaToon 10000 Coins', 'null', 0, 0, 1686101.25, 1566731.25, 1529428, 5968500, 0, 'Normal', 'DF', 'VGAME', 'MangaToon 10000 Coins'),
(944, 'MT6000', 'MT6000', 'MangaToon', 'MangaToon 6000 Coins', 'null', 0, 0, 989117.25, 919091.25, 897208, 3501300, 0, 'Normal', 'DF', 'VGAME', 'MangaToon 6000 Coins'),
(945, 'LM60', 'LM60', 'Laplace M', 'Laplace M 60 Spirals', 'null', 0, 0, 15938.65, 14810.25, 14458, 56420, 0, 'Normal', 'DF', 'VGAME', 'Laplace M 60 Spirals'),
(946, 'LM980', 'LM980', 'Laplace M', 'Laplace M 980 Spirals', 'null', 0, 0, 235141.7, 218494.5, 213292, 832360, 0, 'Normal', 'DF', 'VGAME', 'Laplace M 980 Spirals'),
(947, 'LM3280', 'LM3280', 'Laplace M', 'Laplace M 3280 Spirals', 'null', 0, 0, 793361.7, 737194.5, 719642, 2808360, 0, 'Normal', 'DF', 'VGAME', 'Laplace M 3280 Spirals'),
(948, 'LM1980', 'LM1980', 'Laplace M', 'Laplace M 1980 Spirals', 'null', 0, 0, 471311.7, 437944.5, 427517, 1668360, 0, 'Normal', 'DF', 'VGAME', 'Laplace M 1980 Spirals'),
(949, 'LM300', 'LM300', 'Laplace M', 'Laplace M 300 Spirals', 'null', 0, 0, 80557.7, 74854.5, 73072, 285160, 0, 'Normal', 'DF', 'VGAME', 'Laplace M 300 Spirals'),
(950, 'EC70', 'EC70', 'Eternal City', 'Eternal City 70 Gems', 'null', 0, 0, 16226.8, 15078, 14719, 57440, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 70 Gems'),
(951, 'EC1118', 'EC1118', 'Eternal City', 'Eternal City 1118 Gems', 'null', 0, 0, 256679.5, 238507.5, 232829, 908600, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 1118 Gems'),
(952, 'EC558', 'EC558', 'Eternal City', 'Eternal City 558 Gems', 'null', 0, 0, 127944.25, 118886.25, 116056, 452900, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 558 Gems'),
(953, 'EC3800', 'EC3800', 'Eternal City', 'Eternal City 3800 Gems', 'null', 0, 0, 857967.19, 797226.15, 778245, 3037052, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 3800 Gems'),
(954, 'EC1398', 'EC1398', 'Eternal City', 'Eternal City 1398 Gems', 'null', 0, 0, 321174.25, 298436.25, 291331, 1136900, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 1398 Gems'),
(955, 'EC358', 'EC358', 'Eternal City', 'Eternal City 358 Gems', 'null', 0, 0, 80653.75, 74943.75, 73159, 285500, 0, 'Normal', 'DF', 'VGAME', 'Eternal City 358 Gems'),
(956, 'RG10', 'RG10', 'Razer Gold', 'Razer Gold 10.000', 'null', 0, 0, 10684.15, 9927.75, 9691, 37820, 0, 'Normal', 'DF', 'VGAME', '-'),
(957, 'RG20', 'RG20', 'Razer Gold', 'Razer Gold 20.000', 'null', 0, 0, 21368.3, 19855.5, 19383, 75640, 0, 'Normal', 'DF', 'VGAME', '-'),
(958, 'RG50', 'RG50', 'Razer Gold', 'Razer Gold 50.000', 'null', 0, 0, 53392.5, 49612.5, 48431, 189000, 0, 'Normal', 'DF', 'VGAME', '-'),
(959, 'RG100', 'RG100', 'Razer Gold', 'Razer Gold 100.000', 'null', 0, 0, 105655, 98175, 95838, 374000, 0, 'Normal', 'DF', 'VGAME', '-'),
(960, 'SWID12K', 'SWID12K', 'Steam Wallet (IDR)', 'Steam Wallet Code Rp 12.000', 'null', 0, 0, 13588.25, 12626.25, 12326, 48100, 0, 'Normal', 'DF', 'VGAME', '-'),
(961, 'SWID60k', 'SWID60k', 'Steam Wallet (IDR)', 'Steam Wallet Code Rp 60.000', 'null', 0, 0, 67828.25, 63026.25, 61526, 240100, 0, 'Normal', 'DF', 'VGAME', '-'),
(962, 'SWID120k', 'SWID120k', 'Steam Wallet (IDR)', 'Steam Wallet Code Rp 120.000', 'null', 0, 0, 135628.25, 126026.25, 123026, 480100, 0, 'Normal', 'DF', 'VGAME', '-'),
(963, 'SWID400K', 'SWID400K', 'Steam Wallet (IDR)', 'Steam Wallet Code Rp 400.000', 'null', 0, 0, 452028.25, 420026.25, 410026, 1600100, 0, 'Normal', 'DF', 'VGAME', '-'),
(964, 'SWID250k', 'SWID250k', 'Steam Wallet (IDR)', 'Steam Wallet Code Rp 250.000', 'null', 0, 0, 282528.25, 262526.25, 256276, 1000100, 0, 'Normal', 'DF', 'VGAME', '-'),
(965, 'STY1', 'STY1', 'SPOTIFY', 'Spotify Premium Subscription Voucher - 1 Bulan', 'null', 0, 0, 63280, 58800, 57400, 224000, 0, 'Normal', 'DF', 'VGAME', '-'),
(966, 'STY3', 'STY3', 'SPOTIFY', 'Spotify Premium Subscription Voucher - 3 Bulan', 'null', 0, 0, 189840, 176400, 172200, 672000, 0, 'Normal', 'DF', 'VGAME', '-'),
(967, 'STY6', 'STY6', 'SPOTIFY', 'Spotify Premium Subscription Voucher - 6 Bulan', 'null', 0, 0, 343520, 319200, 311600, 1216000, 0, 'Normal', 'DF', 'VGAME', '-'),
(968, 'PUBGVPUBGVEBK', 'PUBGVPUBGVEBK', 'PUBG', 'PUBG Early Bird Key', 'null', 0, 0, 37685.5, 35017.5, 34184, 133400, 0, 'Normal', 'DF', 'VGAME', '-'),
(969, 'PUBGVSGK', 'PUBGVSGK', 'PUBG', 'PUBG Steam Game Key', 'null', 0, 0, 236339.5, 219607.5, 214379, 836600, 0, 'Normal', 'DF', 'VGAME', '-'),
(970, 'VU10', 'VU10', 'Unipin Voucher', 'Voucher Unipin 10.000', 'null', 0, 0, 10283, 9555, 9328, 36400, 0, 'Normal', 'DF', 'VGAME', 'Voucher Unipin 10.000'),
(971, 'VU50', 'VU50', 'Unipin Voucher', 'Voucher Unipin 50.000', 'null', 0, 0, 52093, 48405, 47253, 184400, 0, 'Normal', 'DF', 'VGAME', 'Voucher Unipin 50.000'),
(972, 'VU20', 'VU20', 'Unipin Voucher', 'Voucher Unipin 20.000', 'null', 0, 0, 20837.2, 19362, 18901, 73760, 0, 'Normal', 'DF', 'VGAME', 'Voucher Unipin 20.000'),
(973, 'VU100', 'VU100', 'Unipin Voucher', 'Voucher Unipin 100.000', 'null', 0, 0, 104157.75, 96783.75, 94479, 368700, 0, 'Normal', 'DF', 'VGAME', 'Voucher Unipin 100.000'),
(975, 'V1', 'V1', 'Vidio', 'Voucher Vidio Platinum 1 Tahun', 'null', 0, 0, 238740.75, 221838.75, 216557, 845100, 0, 'Normal', 'DF', 'VGAME', 'Nomor tujuan diisi dengan nomor hp yang terdaftar di Vidio'),
(976, 'XX5', 'XX5', 'XBOX', 'XBOX $5', 'null', 0, 0, 87010, 80850, 78925, 308000, 0, 'Normal', 'DF', 'VGAME', 'Xbox Card US $5'),
(977, 'XX10', 'XX10', 'XBOX', 'XBOX $10', 'null', 0, 0, 171760, 159600, 155800, 608000, 0, 'Normal', 'DF', 'VGAME', 'Xbox Card US $10'),
(978, 'XX15', 'XX15', 'XBOX', 'XBOX $15', 'null', 0, 0, 256510, 238350, 232675, 908000, 0, 'Normal', 'DF', 'VGAME', 'Xbox Card US $15'),
(979, 'XX25', 'XX25', 'XBOX', 'XBOX $25', 'null', 0, 0, 412450, 383250, 374125, 1460000, 0, 'Normal', 'DF', 'VGAME', 'Xbox Card US $25'),
(980, 'GM10', 'GM10', 'HOTELMURAH', 'Voucher Hotel Hotelmurah 10.000', 'null', 0, 0, 2260, 2100, 2050, 8000, 0, 'Normal', 'DF', 'VGAME', 'Berlaku untuk semua hotel di hotelmurah.com. Expire date 6 bulan sejak pembelian'),
(981, 'GM50', 'GM50', 'HOTELMURAH', 'voucher Hotel Hotelmurah 50.000', 'null', 0, 0, 45200, 42000, 41000, 160000, 0, 'Normal', 'DF', 'VGAME', 'Berlaku untuk semua hotel di hotelmurah.com. Expire date 6 bulan sejak pembelian'),
(982, 'HM20', 'HM20', 'HOTELMURAH', 'Voucher Hotel Hotelmurah 20.000', 'null', 0, 0, 5650, 5250, 5125, 20000, 0, 'Normal', 'DF', 'VGAME', 'Berlaku untuk semua hotel di hotelmurah.com. Expire date 6 bulan sejak pembelian'),
(983, 'HM100', 'HM100', 'HOTELMURAH', 'Voucher Hotel Hotelmurah 100.000', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'VGAME', 'Berlaku untuk semua hotel di hotelmurah.com. Expire date 6 bulan sejak pembelian'),
(985, 'RBX10', 'RBX10', 'Roblox', 'Roblox 10 USD', 'null', 0, 0, 153680, 142800, 139400, 544000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Roblox 10 USD'),
(986, 'RBX25', 'RBX25', 'Roblox', 'Roblox 25 USD', 'null', 0, 0, 388155, 360675, 352088, 1374000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Roblox 25 USD'),
(987, 'VI10', 'VI10', 'IMVU', 'Voucher IMVU $10', 'null', 0, 0, 169528.25, 157526.25, 153776, 600100, 0, 'Normal', 'DF', 'VGAME', 'Voucher IMVU $10'),
(988, 'VI25', 'VI25', 'IMVU', 'Voucher IMVU $25', 'null', 0, 0, 418128.25, 388526.25, 379276, 1480100, 0, 'Normal', 'DF', 'VGAME', 'Voucher IMVU $25'),
(989, 'VI50', 'VI50', 'IMVU', 'Voucher IMVU $50', 'null', 0, 0, 847528.25, 787526.25, 768776, 3000100, 0, 'Normal', 'DF', 'VGAME', 'Voucher IMVU $50'),
(990, 'NE10', 'NE10', 'Nintendo eShop', 'Voucher Nintendo eShop $10', 'null', 0, 0, 158228.25, 147026.25, 143526, 560100, 0, 'Normal', 'DF', 'VGAME', 'Voucher Nintendo eShop $10'),
(991, 'NE35', 'NE35', 'Nintendo eShop', 'Voucher Nintendo eShop $35', 'null', 0, 0, 525450, 488250, 476625, 1860000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Nintendo eShop $35'),
(992, 'NE20', 'NE20', 'Nintendo eShop', 'Voucher Nintendo eShop $20', 'null', 0, 0, 305100, 283500, 276750, 1080000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Nintendo eShop $20'),
(993, 'NE50', 'NE50', 'Nintendo eShop', 'Voucher Nintendo eShop $50', 'null', 0, 0, 745800, 693000, 676500, 2640000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Nintendo eShop $50'),
(994, 'MXS10', 'MXS10', 'MEGAXUS', 'Megaxus 10.000 MI-Cash', 'null', 0, 0, 11300, 10500, 10250, 40000, 0, 'Normal', 'DF', 'VGAME', '-'),
(995, 'MXS20', 'MXS20', 'MEGAXUS', 'Megaxus 20.000 MI-Cash', 'null', 0, 0, 22600, 21000, 20500, 80000, 0, 'Normal', 'DF', 'VGAME', '-'),
(996, 'MXS50', 'MXS50', 'MEGAXUS', 'Megaxus 50.000 MI-Cash', 'null', 0, 0, 56500, 52500, 51250, 200000, 0, 'Normal', 'DF', 'VGAME', '-'),
(997, 'MXS100', 'MXS100', 'MEGAXUS', 'Megaxus 100.000 MI-Cash', 'null', 0, 0, 116418.25, 108176.25, 105601, 412100, 0, 'Normal', 'DF', 'VGAME', '-'),
(998, 'PUBGMV8100', 'PUBGMV8100', 'PUBG MOBILE', 'Voucher PUBG Mobile 8100 UC', 'null', 0, 0, 1562253.25, 1451651.25, 1417088, 5530100, 0, 'Normal', 'DF', 'VGAME', 'PUBG Mobile 8100 UC Voucher'),
(999, 'PUBGMV63850', 'PUBGMV63850', 'PUBG MOBILE', 'Voucher PUBG Mobile 3850 UC', 'null', 0, 0, 778570, 723450, 706225, 2756000, 0, 'Normal', 'DF', 'VGAME', 'PUBG Mobile 3850 UC Voucher'),
(1000, 'PUBGMV6', 'PUBGMV6', 'PUBG MOBILE', 'Voucher PUBG Mobile 660 UC', 'null', 0, 0, 143171, 133035, 129868, 506800, 0, 'Normal', 'DF', 'VGAME', 'PUBG Mobile 660 UC Voucher'),
(1001, 'WI1', 'WI1', 'WIFI ID', 'Akses wifi.id 1 hari', 'null', 0, 0, 4045.4, 3759, 3670, 14320, 0, 'Normal', 'DF', 'VGAME', '6 Jam untuk Sumatera, Jawa, Balinusa. 4 jam untuk Kalimantan dan Sulawesi. 2 Jam untuk Maluku dan Papua. NB : Pelanggan akan terima notif sms berupa USER dan PASS dari Telkom'),
(1002, 'WI30', 'WI30', 'WIFI ID', 'Akses wifi.id 30 hari', 'null', 0, 0, 39663, 36855, 35978, 140400, 0, 'Normal', 'DF', 'VGAME', 'NB : Pelanggan akan terima notif sms berupa USER dan PASS dari Telkom'),
(1003, 'WI7', 'WI7', 'WIFI ID', 'Akses wifi.id 7 hari', 'null', 0, 0, 15916.05, 14789.25, 14437, 56340, 0, 'Normal', 'DF', 'VGAME', 'NB : Pelanggan akan terima notif sms berupa USER dan PASS dari Telkom'),
(1004, 'WG210', 'WG210', 'WAVE GAME', 'Wave Game 210 Coin', 'null', 0, 0, 50850, 47250, 46125, 180000, 0, 'Normal', 'DF', 'VGAME', '-'),
(1005, 'WG1088', 'WG1088', 'WAVE GAME', 'Wave Game 1088 Coin', 'null', 0, 0, 254250, 236250, 230625, 900000, 0, 'Normal', 'DF', 'VGAME', '-'),
(1006, 'WG435', 'WG435', 'WAVE GAME', 'Wave Game 435 Coin', 'null', 0, 0, 101700, 94500, 92250, 360000, 0, 'Normal', 'DF', 'VGAME', '-'),
(1007, 'IUR10', 'IUR10', 'ITUNES US REGION', 'Voucher iTunes 10$', 'null', 0, 0, 164883.95, 153210.75, 149563, 583660, 0, 'Normal', 'DF', 'VGAME', '-'),
(1008, 'IUR15', 'IUR15', 'ITUNES US REGION', 'Voucher iTunes $15', 'null', 0, 0, 237328.25, 220526.25, 215276, 840100, 0, 'Normal', 'DF', 'VGAME', '-'),
(1009, 'IUR25', 'IUR25', 'ITUNES US REGION', 'Voucher iTunes $25', 'null', 0, 0, 433129, 402465, 392883, 1533200, 0, 'Normal', 'DF', 'VGAME', '-'),
(1010, 'IUR50', 'IUR50', 'ITUNES US REGION', 'Voucher iTunes $50', 'null', 0, 0, 870128.25, 808526.25, 789276, 3080100, 0, 'Normal', 'DF', 'VGAME', '-'),
(1011, 'DACG200', 'DACG200', 'Dota Auto Chess Candy (Global)', 'Voucher Dota Auto Chess 200 Candy', 'null', 0, 0, 248939, 231315, 225808, 881200, 0, 'Normal', 'DF', 'VGAME', 'Voucher Dota Auto Chess 200 Candy'),
(1012, 'DACG40', 'DACG40', 'Dota Auto Chess Candy (Global)', 'Voucher Dota Auto Chess 40 Candy', 'null', 0, 0, 62489, 58065, 56683, 221200, 0, 'Normal', 'DF', 'VGAME', 'Voucher Dota Auto Chess 40 Candy'),
(1013, 'GPUS10', 'GPUS10', 'GOOGLE PLAY US REGION', 'Google Play 10$ USA REGION', 'null', 0, 0, 193258.25, 179576.25, 175301, 684100, 0, 'Normal', 'DF', 'VGAME', '-'),
(1014, 'GPUS25', 'GPUS25', 'GOOGLE PLAY US REGION', 'Google Play 25$ USA REGION', 'null', 0, 0, 467848.25, 434726.25, 424376, 1656100, 0, 'Normal', 'DF', 'VGAME', '-'),
(1015, 'GPUS15', 'GPUS15', 'GOOGLE PLAY US REGION', 'Google Play 15$ USA REGION', 'null', 0, 0, 270098.25, 250976.25, 245001, 956100, 0, 'Normal', 'DF', 'VGAME', '-'),
(1016, 'GPUS100', 'GPUS100', 'GOOGLE PLAY US REGION', 'Google Play 100$ USA REGION', 'null', 0, 0, 1525500, 1417500, 1383750, 5400000, 0, 'Normal', 'DF', 'VGAME', '-'),
(1019, 'PS100', 'PS100', 'PLAYSTATION', 'Voucher Playstation Rp 100.000', 'null', 0, 0, 118650, 110250, 107625, 420000, 0, 'Normal', 'DF', 'VGAME', '-'),
(1020, 'PS200', 'PS200', 'PLAYSTATION', 'Voucher Playstation Rp 200.000', 'null', 0, 0, 235040, 218400, 213200, 832000, 0, 'Normal', 'DF', 'VGAME', 'Voucher Playstation Rp 200.000');
INSERT INTO `layanan_pulsa` (`id`, `service_id`, `provider_id`, `operator`, `layanan`, `img`, `min`, `max`, `harga`, `harga_reseller`, `harga_premium`, `harga_h2h`, `profit`, `status`, `provider`, `tipe`, `note`) VALUES
(1021, 'DRSAIF', 'DRSAIF', 'DRAGON RAJA - SEA', 'Dragon Raja Investment Fund', 'null', 0, 0, 222067.6, 206346, 201433, 786080, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1022, 'DRSA76', 'DRSA76', 'DRAGON RAJA - SEA', 'Dragon Raja 76 Coupons', 'null', 0, 0, 16948.87, 15748.95, 15374, 59996, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1023, 'DRSAIFII', 'DRSAIFII', 'DRAGON RAJA - SEA', 'Dragon Raja Investment Fund II', 'null', 0, 0, 293257.6, 272496, 266008, 1038080, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1024, 'DRSA337', 'DRSA337', 'DRAGON RAJA - SEA', 'Dragon Raja 337 Coupons', 'null', 0, 0, 80682, 74970, 73185, 285600, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1025, 'DRSA90', 'DRSA90', 'DRAGON RAJA - SEA', 'Dragon Raja 90 Coupons', 'null', 0, 0, 21566.05, 20039.25, 19562, 76340, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1026, 'DRSA820', 'DRSA820', 'DRAGON RAJA - SEA', 'Dragon Raja 820 Coupons', 'null', 0, 0, 171076.35, 158964.75, 155180, 605580, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1027, 'DRSA2553', 'DRSA2553', 'DRAGON RAJA - SEA', 'Dragon Raja 2553 Coupons', 'null', 0, 0, 537021.2, 499002, 487121, 1900960, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1028, 'DRSA3589', 'DRSA3589', 'DRAGON RAJA - SEA', 'Dragon Raja 3589 Coupons', 'null', 0, 0, 751721.2, 698502, 681871, 2660960, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1029, 'DRSA5161', 'DRSA5161', 'DRAGON RAJA - SEA', 'Dragon Raja 5161 Coupons', 'null', 0, 0, 1039594.35, 965994.75, 942995, 3679980, 0, 'Normal', 'DF', 'VGAME', 'Masukkan ID Player di dalam game.'),
(1030, 'GPI5', 'GPI5', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 5.000 INDONESIA REGION', 'null', 0, 0, 5627.4, 5229, 5105, 19920, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 5.000'),
(1031, 'GPI20', 'GPI20', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 20.000 INDONESIA REGION', 'null', 0, 0, 22600, 21000, 20500, 80000, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 20.000'),
(1032, 'GPI10', 'GPI10', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 10.000 INDONESIA REGION', 'null', 0, 0, 11610.75, 10788.75, 10532, 41100, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 10.000'),
(1033, 'GPI50', 'GPI50', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 50.000 INDONESIA REGION', 'null', 0, 0, 53703.25, 49901.25, 48713, 190100, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 50.000'),
(1034, 'GPI150', 'GPI150', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 150.000 INDONESIA REGION', 'null', 0, 0, 166110, 154350, 150675, 588000, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 150.000'),
(1035, 'GPI100', 'GPI100', 'GOOGLE PLAY INDONESIA', 'Google Play Rp. 100.000 INDONESIA REGION', 'null', 0, 0, 110203.25, 102401.25, 99963, 390100, 0, 'Normal', 'DF', 'VGAME', 'Google Play Gift Card Indonesia Rp. 100.000'),
(1036, 'GPC250', 'GPC250', 'GO PAY', 'Go Pay 250.000', 'null', 0, 0, 282833.35, 262809.75, 256552, 1001180, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(1037, 'GPC200', 'GPC200', 'GO PAY', 'Go Pay 200.000', 'null', 0, 0, 226333.35, 210309.75, 205302, 801180, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(1038, 'GPC150', 'GPC150', 'GO PAY', 'Go Pay 150.000', 'null', 0, 0, 169833.35, 157809.75, 154052, 601180, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(1039, 'GPC90', 'GPC90', 'GO PAY', 'Go Pay 90.000', 'null', 0, 0, 102033.35, 94809.75, 92552, 361180, 0, 'Normal', 'DF', 'EMONEY', 'Masukkan no HP'),
(1040, 'GPC80', 'GPC80', 'GO PAY', 'Go Pay 80.000', 'null', 0, 0, 90733.35, 84309.75, 82302, 321180, 0, 'Normal', 'DF', 'EMONEY', 'Masukkan no HP'),
(1041, 'GPC70', 'GPC70', 'GO PAY', 'Go Pay 70.000', 'null', 0, 0, 79433.35, 73809.75, 72052, 281180, 0, 'Normal', 'DF', 'EMONEY', 'Masukan no HP'),
(1042, 'TSEL6', 'TSEL6', 'TELKOMSEL', 'Telkomsel 6.000', 'null', 0, 0, 7373.25, 6851.25, 6688, 26100, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 6.000'),
(1043, 'TSEL7', 'TSEL7', 'TELKOMSEL', 'Telkomsel 7.000', 'null', 0, 0, 8480.65, 7880.25, 7693, 30020, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 7.000'),
(1044, 'TSEL8', 'TSEL8', 'TELKOMSEL', 'Telkomsel 8.000', 'null', 0, 0, 9610.65, 8930.25, 8718, 34020, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 8.000'),
(1045, 'TSEL9', 'TSEL9', 'TELKOMSEL', 'Telkomsel 9.000', 'null', 0, 0, 10768.9, 10006.5, 9768, 38120, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 9.000'),
(1046, 'TSEL12', 'TSEL12', 'TELKOMSEL', 'Telkomsel 12.000', 'null', 0, 0, 14548.75, 13518.75, 13197, 51500, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Telkomsel Rp 12.000'),
(1047, 'ISAT200', 'ISAT200', 'INDOSAT', 'Indosat 200.000', 'null', 0, 0, 209174.3, 194365.5, 189738, 740440, 0, 'Normal', 'DF', 'PULSA', 'Pulsa Indosat Rp 200.000'),
(1049, 'ISATGD4', 'ISATGD4', 'INDOSAT', 'Indosat GIFT DATA 5 GB 30 Hari', 'null', 0, 0, 40680, 37800, 36900, 144000, 0, 'Normal', 'DF', 'DATA', 'Kuota 24 jam, masa aktif 30 hari, bisa digabung dengan paket data yang sudah ada'),
(1051, 'AWARNET3', 'AWARNET3', 'AXIS', 'Axis Data Paket Warnet 3 GB / 6 Jam', 'null', 0, 0, 5876, 5460, 5330, 20800, 0, 'Normal', 'DF', 'DATA', 'Axis Data Paket Warnet 3 GB / 6 Jam'),
(1052, 'AWARNET800', 'AWARNET800', 'AXIS', 'Axis Data Paket Warnet 800 MB / 1 Jam', 'null', 0, 0, 1243, 1155, 1128, 4400, 0, 'Normal', 'DF', 'DATA', 'Axis Data Paket Warnet 800 MB / 1 Jam'),
(1053, 'AWARNET33', 'AWARNET33', 'AXIS', 'Axis Data Paket Warnet 3 GB / 3 Jam', 'null', 0, 0, 4068, 3780, 3690, 14400, 0, 'Normal', 'DF', 'DATA', 'Axis Data Paket Warnet 3 GB / 3 Jam'),
(1054, 'AWARNET15', 'AWARNET15', 'AXIS', 'Axis Data Paket Warnet 1,5 GB / 2 Jam', 'null', 0, 0, 2825, 2625, 2563, 10000, 0, 'Normal', 'DF', 'DATA', 'Axis Data Paket Warnet 1,5 GB / 2 Jam'),
(1055, 'VTU6', 'VTU6', 'TRI', 'Voucher Tri 6 GB + Unlimited / 30 Hari', 'null', 0, 0, 67093.75, 62343.75, 60859, 237500, 0, 'Normal', 'DF', 'VGAME', 'Unlimited pada jam 01.00 - 17.00, Claim Voucher dengan cara *111*SN#'),
(1056, 'VTU10', 'VTU10', 'TRI', 'Voucher Tri 10 GB + 20 GB All Net + Unlimited Youtube / 15 Hari', 'null', 0, 0, 91275.75, 84813.75, 82794, 323100, 0, 'Normal', 'DF', 'VGAME', 'Claim Voucher dengan cara *111*SN#'),
(1057, 'VTU8', 'VTU8', 'TRI', 'Voucher Tri 8 GB + 14 GB All Net + Unlimited Youtube / 15 Hari', 'null', 0, 0, 112011.25, 104081.25, 101603, 396500, 0, 'Normal', 'DF', 'VGAME', 'Claim Voucher dengan cara *111*SN#'),
(1059, 'FF5', 'FF5', 'FREE FIRE', 'Free Fire 5 Diamond', 'null', 0, 0, 909.65, 845.25, 825, 3220, 0, 'Normal', 'DF', 'VGAME', 'Free Fire 5 Diamond'),
(1060, 'MLBB3', 'MLBB3', 'MOBILE LEGEND', 'MOBILELEGEND - 3 Diamond', '632b304460d78.png', 0, 0, 1341.31, 1246.35, 1217, 4748, 0, 'Normal', 'DF', 'VGAME', 'no pelanggan = gabungan antara user_id dan zone_id'),
(1061, 'SG250', 'SG250', 'Stumble Guys', 'Stumble Guys 250 Gems Powered by Google Play', 'null', 0, 0, 15029, 13965, 13633, 53200, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1062, 'SG120', 'SG120', 'Stumble Guys', 'Stumble Guys 120 Stumble Token Powered by Google Play', 'null', 0, 0, 47234, 43890, 42845, 167200, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1063, 'SG800', 'SG800', 'Stumble Guys', 'Stumble Guys 800 Gems Powered by Google Play', 'null', 0, 0, 39550, 36750, 35875, 140000, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1064, 'SG1600', 'SG1600', 'Stumble Guys', 'Stumble Guys 1600 Gems + 75 Stumble Token Powered by Google Play', 'null', 0, 0, 69156, 64260, 62730, 244800, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1065, 'SG1300', 'SG1300', 'Stumble Guys', 'Stumble Guys 1300 Stumble Token Powered by Google Play', 'null', 0, 0, 395500, 367500, 358750, 1400000, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1066, 'SG5000', 'SG5000', 'Stumble Guys', 'Stumble Guys 5000 Gems + 275 Stumble Token Powered by Google Play', 'null', 0, 0, 156505, 145425, 141963, 554000, 0, 'Normal', 'DF', 'VGAME', 'Dalam bentuk Voucher yang diredeem pada Google Play, setelah itu buka game Stumble Guys, pilih item lalu pilih pembayaran via Google Play.'),
(1067, 'OL34G', 'OL34G', 'Omega Legends', 'Omega Legends 34 Gold', 'null', 0, 0, 5424, 5040, 4920, 19200, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1068, 'OL69G', 'OL69G', 'Omega Legends', 'Omega Legends 69 Gold', 'null', 0, 0, 10848, 10080, 9840, 38400, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1069, 'OL129G', 'OL129G', 'Omega Legends', 'Omega Legends 129 Gold', 'null', 0, 0, 16961.3, 15760.5, 15385, 60040, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1070, 'OL146G', 'OL146G', 'Omega Legends', 'Omega Legends 146 Gold', 'null', 0, 0, 21696, 20160, 19680, 76800, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1071, 'OL258G', 'OL258G', 'Omega Legends', 'Omega Legends 258 Gold', 'null', 0, 0, 33928.25, 31526.25, 30776, 120100, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1072, 'OL374G', 'OL374G', 'Omega Legends', 'Omega Legends 374 Gold', 'null', 0, 0, 54240, 50400, 49200, 192000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan IGG ID.'),
(1073, 'MO70', 'MO70', 'MU ORIGIN 3', 'MU ORIGIN 3 - 70 Divine Diamonds', 'null', 0, 0, 13221, 12285, 11993, 46800, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Role ID. Untuk menemukan ID Peran Anda, masuk ke dalam akun Anda di aplikasi. Ketuk ikon menu, lalu ketuk ikon pengaturan, Anda akan menemukan tombol Salin ID Peran.'),
(1074, 'MO350', 'MO350', 'MU ORIGIN 3', 'MU ORIGIN 3 - 350 Divine Diamonds', 'null', 0, 0, 66670, 61950, 60475, 236000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Role ID. Untuk menemukan ID Peran Anda, masuk ke dalam akun Anda di aplikasi. Ketuk ikon menu, lalu ketuk ikon pengaturan, Anda akan menemukan tombol Salin ID Peran.'),
(1075, 'LP8C', 'LP8C', 'Lokapala', 'Lokapala 8 Citrine', 'null', 0, 0, 2260, 2100, 2050, 8000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID. Untuk mengetahui Player ID kamu, silahkan klik menu profile dibagian pojok kiri atas pada menu utama di dalam game. Didalam profile klik icon ID di bagian kanan atas, silahkan copy player ID yang muncul.'),
(1076, 'LP11C', 'LP11C', 'Lokapala', 'Lokapala 11 Citrine', 'null', 0, 0, 3390, 3150, 3075, 12000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID. Untuk mengetahui Player ID kamu, silahkan klik menu profile dibagian pojok kiri atas pada menu utama di dalam game. Didalam profile klik icon ID di bagian kanan atas, silahkan copy player ID yang muncul.'),
(1077, 'LP380C', 'LP380C', 'Lokapala', 'Lokapala 380 Citrine', 'null', 0, 0, 113000, 105000, 102500, 400000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID. Untuk mengetahui Player ID kamu, silahkan klik menu profile dibagian pojok kiri atas pada menu utama di dalam game. Didalam profile klik icon ID di bagian kanan atas, silahkan copy player ID yang muncul.'),
(1078, 'LP187C', 'LP187C', 'Lokapala', 'Lokapala 187 Citrine', 'null', 0, 0, 55935, 51975, 50738, 198000, 0, 'Normal', 'DF', 'VGAME', 'Masukkan Player ID. Untuk mengetahui Player ID kamu, silahkan klik menu profile dibagian pojok kiri atas pada menu utama di dalam game. Didalam profile klik icon ID di bagian kanan atas, silahkan copy player ID yang muncul.'),
(1079, 'SS100', 'SS100', 'Super Sus', 'Super Sus 100 Golder Star', 'null', 0, 0, 10735, 9975, 9738, 38000, 0, 'Normal', 'DF', 'VGAME', 'Input user id game Super Sus.'),
(1080, 'SS310', 'SS310', 'Super Sus', 'Super Sus 310 Golder Star', 'null', 0, 0, 30397, 28245, 27573, 107600, 0, 'Normal', 'DF', 'VGAME', 'Input user id game Super Sus.'),
(1081, 'SS520', 'SS520', 'Super Sus', 'Super Sus 520 Golder Star', 'null', 0, 0, 53110, 49350, 48175, 188000, 0, 'Normal', 'DF', 'VGAME', 'Input user id game Super Sus.'),
(1082, 'SS1060', 'SS1060', 'Super Sus', 'Super Sus 1.060 Golder Star', 'null', 0, 0, 106785, 99225, 96863, 378000, 0, 'Normal', 'DF', 'VGAME', 'Input user id game Super Sus.'),
(1083, 'YS60', 'YS60', 'YS 6 Mobile VNG', 'YS 6 Mobile 60 Emelas', 'null', 0, 0, 12921.55, 12006.75, 11721, 45740, 0, 'Normal', 'DF', 'VGAME', 'Masukkan User Id di dalam game.'),
(1084, 'YS300', 'YS300', 'YS 6 Mobile VNG', 'YS 6 Mobile 300 Emelas', 'null', 0, 0, 63393, 58905, 57503, 224400, 0, 'Normal', 'DF', 'VGAME', 'Masukkan User Id di dalam game.'),
(1085, 'YS680', 'YS680', 'YS 6 Mobile VNG', 'YS 6 Mobile 680 Emelas', 'null', 0, 0, 141758.5, 131722.5, 128586, 501800, 0, 'Normal', 'DF', 'VGAME', 'Masukkan User Id di dalam game.'),
(1086, 'YS1280', 'YS1280', 'YS 6 Mobile VNG', 'YS 6 Mobile 1.280 Emelas', 'null', 0, 0, 265211, 246435, 240568, 938800, 0, 'Normal', 'DF', 'VGAME', 'Masukkan User Id di dalam game.');

-- --------------------------------------------------------

--
-- Table structure for table `metode_guest`
--

CREATE TABLE `metode_guest` (
  `id` int NOT NULL,
  `tipe` enum('Saldo Akun','Transfer Bank','Virtual Account','Convenience Store','E-Wallet') NOT NULL,
  `metode` varchar(150) NOT NULL,
  `sistem` enum('Manual','Tripay','Xendit','Mutasi') NOT NULL,
  `kode` varchar(150) NOT NULL,
  `img` varchar(200) NOT NULL,
  `account_id` varchar(50) NOT NULL,
  `rek` varchar(100) NOT NULL,
  `ket` varchar(250) NOT NULL,
  `sub_ket` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `metode_guest`
--

INSERT INTO `metode_guest` (`id`, `tipe`, `metode`, `sistem`, `kode`, `img`, `account_id`, `rek`, `ket`, `sub_ket`) VALUES
(1, 'Virtual Account', 'BRIVA', 'Tripay', 'BRIVA', '6229a4152b520.png', '0', '', 'BRI Virtual Account', 'Dicek Otomatis'),
(2, 'Virtual Account', 'Mandiri', 'Tripay', 'MANDIRIVA', '6229a9659878f.png', '0', '', 'Mandiri Virtual Account', 'Dicek Otomatis'),
(3, 'Virtual Account', 'BNI', 'Tripay', 'BNIVA', '6229a9922785d.png', '0', '', 'BNI Virtual Account', 'Dicek Otomatis'),
(4, 'Virtual Account', 'Bank Syariah Indonesia', 'Tripay', 'BSIVA', '6229a9c7c336e.png', '0', '', 'BSI Virtual Account', 'Dicek Otomatis'),
(5, 'Virtual Account', 'Maybank', 'Tripay', 'MYBVA', '6229a9e25c032.png', '0', '', 'Maybank Virtual Account', 'Dicek Otomatis'),
(7, 'E-Wallet', 'QRIS', 'Tripay', 'QRISC', '62f2c71051e59.png', '', '', 'QRIS (Dana, OVO, Gopay, LinkAja, BCA Mobile, Maybank, CIMB, UOB, dan lainnya)', 'Dicek Otomatis'),
(8, 'Convenience Store', 'Alfamart', 'Tripay', 'ALFAMART', '6229aa3dd44d7.png', '0', '', 'Alfamart', 'Dicek Otomatis'),
(9, 'Convenience Store', 'Alfamidi', 'Tripay', 'ALFAMIDI', '6229aa51d173d.png', '0', '', 'Alfamidi', 'Dicek Otomatis'),
(10, 'Convenience Store', 'Indomaret', 'Tripay', 'INDOMARET', '6229b12165a95.png', '0', '', 'Indomaret', 'Dicek Otomatis'),
(24, 'Transfer Bank', 'BCA', 'Mutasi', '', '6376ce95e6bf8.png', '8960502711', '8960502711 & Ahmad Junaidi', 'BANK BCA', 'Konfirmasi Manual '),
(15, 'Saldo Akun', 'Saldo Akun', 'Mutasi', '', '6331efccad660.png', '0', 'Saldo Akun', 'Saldo Akun', 'Di Proses Otomatis'),
(23, 'E-Wallet', 'DANA', 'Manual', '', '6376cc62734a5.png', '', '085225208583 A/N Tawen', 'Dana', 'Dicek Otomatis');

-- --------------------------------------------------------

--
-- Table structure for table `mutasi`
--

CREATE TABLE `mutasi` (
  `id` int NOT NULL,
  `username` varchar(55) NOT NULL,
  `amount` varchar(250) NOT NULL,
  `description` varchar(250) NOT NULL,
  `date` varchar(80) NOT NULL,
  `status` enum('Unread','Read') NOT NULL,
  `code` varchar(250) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` int NOT NULL,
  `opt_name` varchar(100) NOT NULL,
  `opt_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `opt_name`, `opt_value`) VALUES
(3, 'icon-web', '/assets/images/646e58b59d3df.png'),
(4, 'title', 'Code iDN'),
(5, 'title_web', 'Code iDN'),
(6, 'author', 'Code iDN'),
(7, 'keywords', 'Topup game,topup,game,diamond murah,codashop,unipin,mypulsa,topup murah,topup game murah,diamond,diamond game,diamond murah,topup diamond,ff,ml,pubg,cod,aov,freefire,free fire.pubg mobile,mobile legend,mobilelegend,callofduty,call of duty'),
(8, 'description', 'Code iDN adalah Webiste Topup Game dan Entertaiment #1 Di Indonesia yang Tercepat,dan Terpercaya'),
(11, 'harga_reseller', '35000'),
(12, 'harga_premium', '85000'),
(21, 'df_harga_member', '13'),
(22, 'df_harga_reseller', '5'),
(23, 'df_harga_premium', '2.5'),
(24, 'df_harga_h2hspecial', '300'),
(39, 'games_style', '2'),
(47, 'smtp_host', ''),
(48, 'smtp_port', '465'),
(49, 'smtp_name', ''),
(50, 'smtp_username', ''),
(51, 'smtp_password', ''),
(55, 'popup_guest_status', 'On'),
(56, 'popup_guest_link', '/assets/images/646e58b59d188.png'),
(57, 'logo_guest', '/assets/images/636b983085608.png'),
(61, 'tp-phone', ''),
(62, 'tp-key', ''),
(67, 'cekid-key', '');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `id` int NOT NULL,
  `code` varchar(250) NOT NULL,
  `merchant_id` varchar(250) NOT NULL,
  `api_key` varchar(250) NOT NULL,
  `api_id` varchar(250) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`id`, `code`, `merchant_id`, `api_key`, `api_id`) VALUES
(2, 'Mutasi', '', '-', ''),
(3, 'Tripay', 'T16642', 'ziGm31FkjREpelb5EEO6Ol1UfckNdbsyCQcaG0dQ', 'nhiXq-viZ9N-WgOon-OHnpM-PhQ5x'),
(4, 'Xendit\r\n', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian_guest`
--

CREATE TABLE `pembelian_guest` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `order_id` varchar(100) NOT NULL,
  `metode_id` varchar(100) NOT NULL,
  `metode` varchar(200) NOT NULL,
  `rek` varchar(150) NOT NULL,
  `games` varchar(100) NOT NULL,
  `layanan_id` varchar(100) NOT NULL,
  `layanan` varchar(150) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `target` varchar(200) NOT NULL,
  `additional_target` varchar(255) DEFAULT NULL,
  `harga` bigint NOT NULL,
  `status` enum('Pending','Success','Canceled','Processing') NOT NULL,
  `provider` varchar(250) NOT NULL,
  `sn` varchar(250) NOT NULL,
  `error_msg` varchar(200) NOT NULL,
  `date_create` datetime NOT NULL,
  `date_process` datetime NOT NULL,
  `date_update` datetime NOT NULL,
  `provider_order_id` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pembelian_guest`
--

INSERT INTO `pembelian_guest` (`id`, `username`, `phone`, `order_id`, `metode_id`, `metode`, `rek`, `games`, `layanan_id`, `layanan`, `sku`, `target`, `additional_target`, `harga`, `status`, `provider`, `sn`, `error_msg`, `date_create`, `date_process`, `date_update`, `provider_order_id`) VALUES
(1, 'demouser', '6283809200616', 'LS9317368', '15', 'Saldo Akun', 'Saldo Akun', 'FREE FIRE', '1', 'Free Fire 50 Diamond', 'ff50', '7171781', '', 7203, 'Processing', 'DF', 'DigiFlazz : Saldo tidak cukup', 'none', '2022-12-03 08:01:47', '2022-12-03 08:01:47', '2022-12-03 08:01:47', NULL),
(2, 'demouser', '6283809200616', 'LS7692188', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'FREE FIRE', '622', 'Free Fire 350 Diamond', 'FF350', '48599195', '', 49226, 'Pending', 'DF', '-', 'none', '2022-12-03 08:02:59', '2022-12-03 08:02:59', '2022-12-03 08:02:59', NULL),
(3, 'demouser', '6283809200616', 'LS3156947', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'FREE FIRE', '14', 'Free Fire Membership Mingguan', 'mm', '48599195', '', 30421, 'Pending', 'DF', '-', 'none', '2022-12-03 08:05:15', '2022-12-03 08:05:15', '2022-12-03 08:05:15', NULL),
(4, 'demouser', '6283809200616', 'LS4097382', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'FREE FIRE', '46', 'Free Fire 20 Diamond', 'ff20', '48599195', '', 3047, 'Pending', 'DF', '-', 'none', '2022-12-03 08:15:54', '2022-12-03 08:15:54', '2022-12-03 08:15:54', NULL),
(5, 'none', '6283809200616', 'LS3584319', '7', 'QRIS', '7f5c1c10e782718e05d070896b483113.png', 'FREE FIRE', '46', 'Free Fire 20 Diamond', 'ff20', '766666', '', 3017, 'Pending', 'DF', '-', 'none', '2022-12-03 13:25:16', '2022-12-03 13:25:16', '2022-12-03 13:25:16', NULL),
(6, 'none', '6283809200616', 'LS7044831', '3', 'BNI', '9883033305221514', 'MOBILE LEGEND', '199', 'MOBILELEGEND - 84 Diamond', 'MLBB84', '48599195', '13434', 22430, 'Pending', 'DF', '-', 'none', '2022-12-03 13:27:52', '2022-12-03 13:27:52', '2022-12-03 13:27:52', NULL),
(7, 'none', '6283809200616', 'INV9883258', '7', 'QRIS', '983359f83fd619527e6e4eb4988cc98a.png', 'FREE FIRE', '619', 'Free Fire 160 Diamond', 'FF160', '48599195', '', 22738, 'Pending', 'DF', '-', 'none', '2022-12-03 13:30:28', '2022-12-03 13:30:28', '2022-12-03 13:30:28', NULL),
(8, 'none', '6283809200616', 'INV3828577', '7', 'QRIS', 'e70e3cc1efccc90d4b9baba61f7ecb46.png', 'FREE FIRE', '4', 'Free Fire 140 Diamond', 'ff140', '48599195', '', 19503, 'Pending', 'DF', '-', 'none', '2022-12-03 13:46:30', '2022-12-03 13:46:30', '2022-12-03 13:46:30', NULL),
(9, 'skaytezid', '628466667764', 'INV1132568', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'MOBILE LEGEND', '190', 'MOBILELEGEND - 5 Diamond', 'MLBB5', '622772', '7282', 2067, 'Pending', 'DF', '-', 'none', '2023-04-02 15:55:02', '2023-04-02 15:55:02', '2023-04-02 15:55:02', NULL),
(10, 'none', '6281328368025', 'INV9147190', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'MOBILE LEGEND', '199', 'MOBILELEGEND - 84 Diamond', 'MLBB84', '1182310863', '13800', 22596, 'Pending', 'DF', '-', 'none', '2023-04-16 13:50:56', '2023-04-16 13:50:56', '2023-04-16 13:50:56', NULL),
(11, 'none', '81260254913', 'INV1612797', '24', 'BCA', '8960502711 & Ahmad Junaidi', 'Stumble Guys', '1063', 'Stumble Guys 800 Gems Powered by Google Play', 'SG800', '38384773', '', 39550, 'Pending', 'DF', '-', 'none', '2023-04-20 03:53:55', '2023-04-20 03:53:55', '2023-04-20 03:53:55', NULL),
(12, 'none', '6281260254913', 'INV6177638', '24', 'BCA', '8960502711 & Ahmad Junaidi', 'MOBILE LEGEND', '191', 'MOBILELEGEND - 12 Diamond', 'MLBB12', '29823576', '2040', 3734, 'Pending', 'DF', '-', 'none', '2023-04-20 03:56:22', '2023-04-20 03:56:22', '2023-04-20 03:56:22', NULL),
(13, '', '62816257143', 'INV507545', '24', 'BCA', '8960502711 & Ahmad Junaidi', 'INDOSAT', '293', 'Indosat Pulsa Transfer 100.000', 'ISATTF100', '0816257143', '', 107180, 'Pending', 'DF', '-', 'none', '2023-04-26 05:48:15', '2023-04-26 05:48:15', '2023-04-26 05:48:15', NULL),
(14, 'none', '628981205080', 'INV8784938', '23', 'DANA', '081359418880 & Ahmad Junaidi', 'MOBILE LEGEND', '1060', 'MOBILELEGEND - 3 Diamond', 'MLBB3', '193354061', '2993', 1762, 'Pending', 'DF', '-', 'none', '2023-04-27 09:16:18', '2023-04-27 09:16:18', '2023-04-27 09:16:18', NULL),
(15, 'skaytezid', '628466667764', 'INV747772', '23', 'DANA', '085225208583 A/N Tawen', 'MOBILE LEGEND', '194', 'MOBILELEGEND - 28 Diamond', 'MLBB28', '828282', '72727', 7811, 'Pending', 'DF', '-', 'none', '2023-05-02 18:42:42', '2023-05-02 18:42:42', '2023-05-02 18:42:42', NULL),
(16, 'skaytezid', '628466667764', 'INV5372304', '23', 'DANA', '085225208583 A/N Tawen', 'MOBILE LEGEND', '194', 'MOBILELEGEND - 28 Diamond', 'MLBB28', '348920630', '3695', 7986, 'Pending', 'DF', '-', 'none', '2023-05-19 18:28:00', '2023-05-19 18:28:00', '2023-05-19 18:28:00', NULL),
(17, 'none', '62895372330356', 'INV8354917', '24', 'BCA', '8960502711 & Ahmad Junaidi', 'MOBILE LEGEND', '1060', 'MOBILELEGEND - 3 Diamond', 'MLBB3', '199962133', '6046', 1341, 'Pending', 'DF', '-', 'none', '2023-05-21 09:05:18', '2023-05-21 09:05:18', '2023-05-21 09:05:18', NULL),
(18, '', '62895372330356', 'INV6860790', '24', 'BCA', '8960502711 & Ahmad Junaidi', 'MOBILE LEGEND', '1060', 'MOBILELEGEND - 3 Diamond', 'MLBB3', '199962133', '9046', 1341, 'Pending', 'DF', '-', 'none', '2023-05-21 09:30:15', '2023-05-21 09:30:15', '2023-05-21 09:30:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `provider`
--

CREATE TABLE `provider` (
  `id` int NOT NULL,
  `code` varchar(50) COLLATE utf8mb3_swedish_ci NOT NULL,
  `link` varchar(100) COLLATE utf8mb3_swedish_ci NOT NULL,
  `merchant_id` varchar(250) COLLATE utf8mb3_swedish_ci NOT NULL,
  `api_key` varchar(100) COLLATE utf8mb3_swedish_ci NOT NULL,
  `api_id` varchar(50) COLLATE utf8mb3_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_swedish_ci;

--
-- Dumping data for table `provider`
--

INSERT INTO `provider` (`id`, `code`, `link`, `merchant_id`, `api_key`, `api_id`) VALUES
(10, 'DF', 'https://api.digiflazz.com/v1/', '', '44389fe9-ca1a-50b2-a532-c6f5d1a73893', 'wavehuorAp0g'),
(11, 'AG', 'https://v1.apigames.id/', '-', '-', '-'),
(16, 'VR', 'https://vip-reseller.co.id/api/game-feature', '', '-', '-');

-- --------------------------------------------------------

--
-- Table structure for table `reCapcha`
--

CREATE TABLE `reCapcha` (
  `id` int NOT NULL,
  `secret` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `site` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `keyworld` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `grup_wa` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `maintenance` enum('false','true') COLLATE utf8mb3_unicode_ci NOT NULL,
  `reason_mt` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `droot` longtext COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `reCapcha`
--

INSERT INTO `reCapcha` (`id`, `secret`, `site`, `keyworld`, `grup_wa`, `maintenance`, `reason_mt`, `droot`) VALUES
(1, '', '', 'Bisnis Pulsa', '-', 'true', 'Mohon maaf server maintenance.', '');

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

CREATE TABLE `slider` (
  `id` int NOT NULL,
  `img` varchar(200) NOT NULL,
  `posisi` enum('Login','Guest') NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`id`, `img`, `posisi`) VALUES
(22, '62aaae77b07e9.jpg', 'Login'),
(45, '641a007c62d8d.png', 'Guest');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo` bigint NOT NULL,
  `ip_static` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` enum('Member','Reseller','Vip','Admin','Lock') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','not active') COLLATE utf8mb4_unicode_ci NOT NULL,
  `verif` enum('NO','YES') COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_id` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cookie_token` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `register_at` datetime NOT NULL,
  `expired` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `username`, `password`, `saldo`, `ip_static`, `level`, `status`, `verif`, `api_key`, `api_id`, `cookie_token`, `token`, `register_at`, `expired`) VALUES
(319, 'Code iDN', 'codeidn@gmail.com', '081234567890', 'admin', '$1$NyxAPKYO$F7Ny4W9q4JwWPArgAK0Qf1', 0, '0', 'Admin', 'active', 'YES', '3e61fbbbd045114b8d1401d67029f105', '25216bbba9', 'f350d439941207c12e7280372c471cbb', 'f350d439941207c12e7280372c471cbb', '2023-03-22 01:38:41', '2023-03-22 01:38:41');

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `id` int NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `chookie` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `longitude` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`id`, `username`, `title`, `message`, `chookie`, `city`, `latitude`, `longitude`, `created_at`) VALUES
(1, 'skaytezid', 'Melakukan Login', '114.10.114.235', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/111.0.0.0 Mobile Safari/537.36', ' ID', '', '', '2023-03-22 01:38:58'),
(2, 'skaytezid', 'Melakukan Login', '114.10.114.235', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:109.0) Gecko/20100101 Firefox/111.0', ' ID', '', '', '2023-03-22 02:07:01'),
(3, 'skaytezid', 'Melakukan Login', '114.10.114.235', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/111.0.0.0 Mobile Safari/537.36', ' ID', '', '', '2023-03-22 03:19:32'),
(4, 'skaytezid', 'Melakukan Login', '120.188.94.130', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/111.0.0.0 Mobile Safari/537.36', ' ', '', '', '2023-04-02 22:51:40'),
(5, 'skaytezid', 'Melakukan Login', '114.10.29.111', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/111.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-04-05 00:07:01'),
(6, 'skaytezid', 'Melakukan Login', '114.10.28.108', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-04-12 19:17:09'),
(7, 'Sayaji', 'Melakukan Login', '114.125.214.50', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_1_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.1 Mobile/15E148 Safari/604.1', 'Makassar ID', '', '', '2023-04-15 00:33:37'),
(8, 'skaytezid', 'Melakukan Login', '114.4.82.196', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-04-16 20:25:41'),
(9, 'skaytezid', 'Melakukan Login', '114.4.78.255', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-04-18 12:01:42'),
(10, 'skaytezid', 'Melakukan Login', '114.4.214.114', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-04-20 22:28:50'),
(11, 'server1jkt', 'Melakukan Login', '180.252.89.243', 'Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Depok ID', '', '', '2023-04-25 23:22:46'),
(12, 'CodeStuck', 'Melakukan Login', '182.1.115.19', 'Mozilla/5.0 (Linux; Android 11; Infinix X6810) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Surabaya ID', '', '', '2023-04-26 12:46:07'),
(13, 'Werasnami2', 'Melakukan Login', '103.136.58.135', 'Mozilla/5.0 (Linux; Android 12; Redmi Note 9 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Bekasi ID', '', '', '2023-04-28 17:46:21'),
(14, 'skaytezid', 'Melakukan Login', '120.188.32.140', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-05-03 01:40:37'),
(15, 'Juragan', 'Melakukan Login', '114.79.37.91', 'Mozilla/5.0 (Linux; U; Android 11; zh-CN; Infinix X688B Build/MRA58K) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/92.0.4515.131 HiBrowser/v2.6.3.1 UWS/ Mobile Safari/537.36', 'Makassar ID', '', '', '2023-05-03 06:55:34'),
(16, 'amin', 'Melakukan Login', '103.180.119.57', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Safari/537.36', 'Lamongan ID', '', '', '2023-05-03 21:07:54'),
(17, 'skaytezid', 'Melakukan Login', '114.10.119.37', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', ' ID', '', '', '2023-05-03 23:45:57'),
(18, 'skaytezid', 'Melakukan Login', '114.10.28.156', 'Mozilla/5.0 (Linux; Android 13; M2102J20SG) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-05-05 10:33:36'),
(19, 'oraaa', 'Melakukan Login', '36.90.49.49', 'Mozilla/5.0 (Linux; Android 7.1.1; CPH1723) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.166 Mobile Safari/537.36', 'Surabaya ID', '', '', '2023-05-09 21:45:29'),
(20, 'skaytezid', 'Melakukan Login', '114.4.83.23', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-05-17 16:24:07'),
(21, 'skaytezid', 'Melakukan Login', '114.4.212.57', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-05-19 19:53:30'),
(22, 'skaytezid', 'Melakukan Login', '120.188.92.47', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Mobile Safari/537.36', 'Jakarta ID', '', '', '2023-05-20 01:25:57'),
(23, 'ilham123', 'Melakukan Login', '103.105.33.79', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Safari/537.36', 'Jakarta ID', '', '', '2023-05-21 16:14:20'),
(24, 'skaytezid', 'Melakukan Login', '114.10.26.176', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Safari/537.36', 'Jakarta ID', '', '', '2023-05-25 01:33:18'),
(25, 'admin', 'Melakukan Login', '182.1.237.65', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Mobile Safari/537.36', ' ', '', '', '2025-10-10 07:19:38'),
(26, 'admin', 'Melakukan Login', '182.1.237.65', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', ' ', '', '', '2025-10-10 18:50:10'),
(27, 'admin', 'Melakukan Login', '182.3.102.174', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', ' ', '', '', '2025-10-16 23:43:14'),
(28, 'admin', 'Melakukan Login', '182.3.100.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', ' ', '', '', '2025-10-22 18:57:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agent`
--
ALTER TABLE `agent`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `akun_mutasi`
--
ALTER TABLE `akun_mutasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposit`
--
ALTER TABLE `deposit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `form_input`
--
ALTER TABLE `form_input`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gambar_produk`
--
ALTER TABLE `gambar_produk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `games_guest`
--
ALTER TABLE `games_guest`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `games_kategori`
--
ALTER TABLE `games_kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `harga_guest`
--
ALTER TABLE `harga_guest`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `history_balance`
--
ALTER TABLE `history_balance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kontak_kami`
--
ALTER TABLE `kontak_kami`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `layanan_pulsa`
--
ALTER TABLE `layanan_pulsa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metode_guest`
--
ALTER TABLE `metode_guest`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mutasi`
--
ALTER TABLE `mutasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pembelian_guest`
--
ALTER TABLE `pembelian_guest`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `provider`
--
ALTER TABLE `provider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reCapcha`
--
ALTER TABLE `reCapcha`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agent`
--
ALTER TABLE `agent`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=279;

--
-- AUTO_INCREMENT for table `akun_mutasi`
--
ALTER TABLE `akun_mutasi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `deposit`
--
ALTER TABLE `deposit`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT for table `form_input`
--
ALTER TABLE `form_input`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `gambar_produk`
--
ALTER TABLE `gambar_produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `games_guest`
--
ALTER TABLE `games_guest`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `games_kategori`
--
ALTER TABLE `games_kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `harga_guest`
--
ALTER TABLE `harga_guest`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `history_balance`
--
ALTER TABLE `history_balance`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kontak_kami`
--
ALTER TABLE `kontak_kami`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `layanan_pulsa`
--
ALTER TABLE `layanan_pulsa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1087;

--
-- AUTO_INCREMENT for table `metode_guest`
--
ALTER TABLE `metode_guest`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `mutasi`
--
ALTER TABLE `mutasi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pembelian_guest`
--
ALTER TABLE `pembelian_guest`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `provider`
--
ALTER TABLE `provider`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `reCapcha`
--
ALTER TABLE `reCapcha`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=328;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
