-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 19, 2025 at 01:33 PM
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
-- Database: `charitystore`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`user_id`) VALUES
(1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add category', 6, 'add_category'),
(22, 'Can change category', 6, 'change_category'),
(23, 'Can delete category', 6, 'delete_category'),
(24, 'Can view category', 6, 'view_category'),
(25, 'Can add order', 7, 'add_order'),
(26, 'Can change order', 7, 'change_order'),
(27, 'Can delete order', 7, 'delete_order'),
(28, 'Can view order', 7, 'view_order'),
(29, 'Can add user', 8, 'add_user'),
(30, 'Can change user', 8, 'change_user'),
(31, 'Can delete user', 8, 'delete_user'),
(32, 'Can view user', 8, 'view_user'),
(33, 'Can add charity institute', 9, 'add_charityinstitute'),
(34, 'Can change charity institute', 9, 'change_charityinstitute'),
(35, 'Can delete charity institute', 9, 'delete_charityinstitute'),
(36, 'Can view charity institute', 9, 'view_charityinstitute'),
(37, 'Can add customer', 10, 'add_customer'),
(38, 'Can change customer', 10, 'change_customer'),
(39, 'Can delete customer', 10, 'delete_customer'),
(40, 'Can view customer', 10, 'view_customer'),
(41, 'Can add donor', 11, 'add_donor'),
(42, 'Can change donor', 11, 'change_donor'),
(43, 'Can delete donor', 11, 'delete_donor'),
(44, 'Can view donor', 11, 'view_donor'),
(45, 'Can add tbl admin', 12, 'add_tbladmin'),
(46, 'Can change tbl admin', 12, 'change_tbladmin'),
(47, 'Can delete tbl admin', 12, 'delete_tbladmin'),
(48, 'Can view tbl admin', 12, 'view_tbladmin'),
(49, 'Can add product', 13, 'add_product'),
(50, 'Can change product', 13, 'change_product'),
(51, 'Can delete product', 13, 'delete_product'),
(52, 'Can view product', 13, 'view_product'),
(53, 'Can add order details', 14, 'add_orderdetails'),
(54, 'Can change order details', 14, 'change_orderdetails'),
(55, 'Can delete order details', 14, 'delete_orderdetails'),
(56, 'Can view order details', 14, 'view_orderdetails'),
(57, 'Can add fund transfer', 15, 'add_fundtransfer'),
(58, 'Can change fund transfer', 15, 'change_fundtransfer'),
(59, 'Can delete fund transfer', 15, 'delete_fundtransfer'),
(60, 'Can view fund transfer', 15, 'view_fundtransfer'),
(61, 'Can add feedback', 16, 'add_feedback'),
(62, 'Can change feedback', 16, 'change_feedback'),
(63, 'Can delete feedback', 16, 'delete_feedback'),
(64, 'Can view feedback', 16, 'view_feedback'),
(65, 'Can add donation request', 17, 'add_donationrequest'),
(66, 'Can change donation request', 17, 'change_donationrequest'),
(67, 'Can delete donation request', 17, 'delete_donationrequest'),
(68, 'Can view donation request', 17, 'view_donationrequest'),
(69, 'Can add cart table', 18, 'add_carttable'),
(70, 'Can change cart table', 18, 'change_carttable'),
(71, 'Can delete cart table', 18, 'delete_carttable'),
(72, 'Can view cart table', 18, 'view_carttable'),
(73, 'Can add drivers', 19, 'add_drivers'),
(74, 'Can change drivers', 19, 'change_drivers'),
(75, 'Can delete drivers', 19, 'delete_drivers'),
(76, 'Can view drivers', 19, 'view_drivers');

-- --------------------------------------------------------

--
-- Table structure for table `cart_tables`
--

CREATE TABLE `cart_tables` (
  `cart_id` int(11) NOT NULL,
  `cart_quantity` int(11) NOT NULL,
  `cart_date` datetime(6) NOT NULL,
  `cart_total` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `customer_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`) VALUES
(4, 'Children\'s Wear'),
(1, 'Men\'s Wear'),
(3, 'Other Products'),
(2, 'Women\'s Wear');

-- --------------------------------------------------------

--
-- Table structure for table `charity_institutes`
--

CREATE TABLE `charity_institutes` (
  `user_id` bigint(20) NOT NULL,
  `bank_account_number` varchar(20) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `ifsc_code` varchar(15) NOT NULL,
  `account_holder_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `charity_institutes`
--

INSERT INTO `charity_institutes` (`user_id`, `bank_account_number`, `bank_name`, `ifsc_code`, `account_holder_name`) VALUES
(3, 'Manisha M Doshi', 'State Bank Of India', 'SBIN0302', 'Give Away Charitable Trust'),
(5, 'DonateComunityTrust', 'Union Bank Of India', 'UIN1234', 'DonateComunityTrust');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `user_id` bigint(20) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`user_id`, `updated_at`) VALUES
(6, '0000-00-00 00:00:00.000000');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(18, 'AdminApp', 'carttable'),
(6, 'AdminApp', 'category'),
(9, 'AdminApp', 'charityinstitute'),
(10, 'AdminApp', 'customer'),
(17, 'AdminApp', 'donationrequest'),
(11, 'AdminApp', 'donor'),
(19, 'AdminApp', 'drivers'),
(16, 'AdminApp', 'feedback'),
(15, 'AdminApp', 'fundtransfer'),
(7, 'AdminApp', 'order'),
(14, 'AdminApp', 'orderdetails'),
(13, 'AdminApp', 'product'),
(12, 'AdminApp', 'tbladmin'),
(8, 'AdminApp', 'user'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-03-17 11:29:46.523775'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-03-17 11:29:46.595004'),
(3, 'auth', '0001_initial', '2025-03-17 11:29:46.898668'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-03-17 11:29:46.971296'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-03-17 11:29:46.988261'),
(6, 'auth', '0004_alter_user_username_opts', '2025-03-17 11:29:47.001949'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-03-17 11:29:47.020871'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-03-17 11:29:47.031085'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-03-17 11:29:47.048851'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-03-17 11:29:47.070949'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-03-17 11:29:47.091359'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-03-17 11:29:47.124616'),
(13, 'auth', '0011_update_proxy_permissions', '2025-03-17 11:29:47.148455'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-03-17 11:29:47.163644'),
(15, 'AdminApp', '0001_initial', '2025-03-17 11:29:49.468330'),
(16, 'AdminApp', '0002_alter_product_prod_quen', '2025-03-17 11:29:49.522183'),
(17, 'AdminApp', '0003_drivers_remove_order_status_order_o_status_and_more', '2025-03-17 11:29:49.863524'),
(18, 'admin', '0001_initial', '2025-03-17 11:29:50.062804'),
(19, 'admin', '0002_logentry_remove_auto_add', '2025-03-17 11:29:50.098031'),
(20, 'admin', '0003_logentry_add_action_flag_choices', '2025-03-17 11:29:50.137660'),
(21, 'sessions', '0001_initial', '2025-03-17 11:29:50.186564'),
(22, 'AdminApp', '0004_remove_order_product_alter_order_payment_status', '2025-03-18 15:08:15.979498'),
(23, 'AdminApp', '0002_order_driver', '2025-03-18 21:12:32.362644'),
(24, 'AdminApp', '0003_drivers_available', '2025-03-19 05:07:17.693570'),
(25, 'AdminApp', '0004_alter_order_o_status', '2025-03-19 09:13:54.502554'),
(26, 'AdminApp', '0005_remove_drivers_available_alter_order_o_status', '2025-03-19 11:10:35.554935');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('8s40fhiz3ick80rnzetrm4wfnu4huv8y', '.eJyrVkopyixLLYrPTFGyMjTWUSotTi3KS8xNVbJScgHLGCnpKKVlFhWXxEOF_TKLM0qBgjmJCLHgjMQMoFBqbmJmDpCbV2xoaWFiZGBoZGhpaemQDhLWS87PVaoFACEfI8c:1turFU:VyxwkmRMdb1jG6CcmXcY4qy8bUDi3DIL11-zg3HrDLk', '2025-04-02 11:06:12.335544'),
('9l9j16wu4onrtc0tcoirigidy8jnnbdb', '.eJyrViotTi2Kz0xRsjLUAbPzEnNTlayUHFNyM_OUdJTSMouKS-Khgt5FmcUZiUDRnESEoEt-cUYmUCw1NzEzB8hPAfGzwSrNLQwd0kHCesn5uQoxIPMSQeZC7KsFAExzKbs:1tuDNF:AMDWAdJr1_sJt0kdfcH_JyQ1LBTSHOH5obn42cVoMUg', '2025-03-31 16:31:33.876255'),
('cagaa6h82n4nbyrs5lv5hgmn582aiq6e', '.eJyrViotTi2Kz0xRsjLUAbPzEnNTlayUHFNyM_OUdJTSMouKS-Khgt5FmcUZiUDRnESEoEt-cUYmUCw1NzEzB8hPAfGzwSrNLQwd0kHCesn5uQoxIPMSQeZC7KsFAExzKbs:1tuBfD:u7fP8pk_6absoW8uL5vrFZfwn-NEAcrXu4E69-pVwTI', '2025-03-31 14:41:59.255802'),
('dn9nif6e1jlttmxff7p6anu5p0o3max1', '.eJyrViotTi2Kz0xRsjLUAbPzEnNTlayUHFNyM_OUdJTSMouKS-Khgt5FmcUZiUDRnESEoEt-cUYmUCw1NzEzB8hPAfGzwSrNLQwd0kHCesn5uQoxIPMSQeZC7KsFAExzKbs:1tuD5Y:eAYgVw1wLc6q1evlHOlm40jfwLwb3ljYSO_9vn0YYVA', '2025-03-31 16:13:16.571244'),
('ezr588aw6xounstu10893sns9hqhqyd7', '.eJyrVkpOzU3MzFGyUsorNrS0MDEyMDQytLS0dEgHCesl5-cq6SilFGWWpRbFZ6YoWRka6yiVFqcW5SXmpgI1uYBljIBq0jKLikviocJ-mcUZpUDBnESEWHBGYgZQiKB1tQB2oy4v:1tuqug:kghei-BgOiYaczLHDJgoTJ7RbQIRKL5daH6OVowfC1A', '2025-04-02 10:44:42.273391'),
('rel8ks0tis8lkws4ivhx2iot8ktzzs1k', 'eyJ1c2VyX2lkIjoxLCJhZG1pbl9pZCI6MSwidGVtYWlsIjoibnMxOTg0MjAxMjE5OTlAZ21haWwuY29tIn0:1tusTK:yqxCYh0lhcgU8TQ4sWSKEMeRWNFIQkFbJi8s8r6AhS8', '2025-04-02 12:24:34.158862'),
('rf9ocrkgjjvextb6xblnhial007sirya', '.eJyrViotTi2Kz0xRsjLUAbPzEnNTlayUHFNyM_OUdJTSMouKS-Khgt5FmcUZiUDRnESEoEt-cUYmUCw1NzEzB8hPAfGzwSrNLQwd0kHCesn5uQoxIPMSQeZC7KsFAExzKbs:1tullz:dS09cYfPx8yiHgtjeoVCYFWf6r8gijnlGuaozFtWIaQ', '2025-04-02 05:15:23.376543'),
('v7fpldone1uf3agmazhkcluegye3igm2', '.eJyrVkpOzU3MzFGyUsooSEksyso0MnRIB4noJefnKukoJedkpuaVxGemKFmZ6SiVFqcW5SXmpgKVewQAZdMyi4pL4mEiqal5iUDBnESEWFBiJlCsFgD7bCIX:1tuZO4:eLG9X_b3RdbYiGHM0SE2zsopgaOgWdWezNXul5Mlz38', '2025-04-01 16:01:52.233325'),
('zioduu1lqwre6hozgv68y2wys3ieg1d7', '.eJyrVkrOyUzNK4nPTFGyMtNRKi1OLcpLzE1VslLyCFDSUUrLLCouiYeJpKbmJQIFcxIRYkGJmWCx5NTcxMwcoEBGQUpiUVamkaFDOkhELzk_V6kWAOWEIhc:1tuZPa:T9b4yCT0haDZmYAOgIowXoJq0LbcFrmgpYCmVi9Th84', '2025-04-01 16:03:26.544646');

-- --------------------------------------------------------

--
-- Table structure for table `donation_requests`
--

CREATE TABLE `donation_requests` (
  `request_id` int(11) NOT NULL,
  `quantity_requested` int(10) UNSIGNED NOT NULL CHECK (`quantity_requested` >= 0),
  `status` varchar(20) NOT NULL,
  `requested_at` datetime(6) NOT NULL,
  `product_id` int(11) NOT NULL,
  `charity_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donation_requests`
--

INSERT INTO `donation_requests` (`request_id`, `quantity_requested`, `status`, `requested_at`, `product_id`, `charity_id`) VALUES
(1, 1, 'Approved', '2025-03-11 12:31:07.908322', 4, 3),
(2, 5, 'Approved', '2025-03-11 09:09:24.588321', 6, 3),
(3, 15, 'Approved', '2025-03-11 14:44:10.286954', 3, 5),
(4, 1, 'Approved', '2025-03-11 14:44:38.028879', 5, 5),
(5, 5, 'Approved', '2025-03-11 14:52:03.365521', 1, 5),
(6, 5, 'Approved', '2025-03-11 15:37:16.781086', 7, 5),
(7, 20, 'Approved', '2025-03-11 15:37:34.802899', 8, 5),
(8, 1, 'Approved', '2025-03-11 15:37:53.017796', 9, 3),
(9, 1, 'Approved', '2025-03-11 15:44:26.786546', 10, 5),
(10, 1, 'Approved', '2025-03-11 15:49:28.254547', 11, 5),
(11, 2, 'Pending', '2025-03-16 15:54:53.336305', 6, 5);

-- --------------------------------------------------------

--
-- Table structure for table `donors`
--

CREATE TABLE `donors` (
  `user_id` bigint(20) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donors`
--

INSERT INTO `donors` (`user_id`, `updated_at`) VALUES
(2, '2025-03-10 17:03:36.139097'),
(4, '2025-03-11 09:14:39.259784');

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `user_id` bigint(20) NOT NULL,
  `license_number` varchar(10) NOT NULL,
  `vehicle_details` varchar(50) NOT NULL,
  `update_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`user_id`, `license_number`, `vehicle_details`, `update_at`) VALUES
(7, 'ABC23E', 'Two Wheeler', '2025-03-19'),
(13, 'QWES23', 'Two Wheeler', '2025-03-19');

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `feedback_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comments` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `product_id` int(11) NOT NULL,
  `customer_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedbacks`
--

INSERT INTO `feedbacks` (`feedback_id`, `rating`, `comments`, `created_at`, `product_id`, `customer_id`) VALUES
(1, 5, 'Loved it', '2025-03-12 10:08:34.275283', 10, 6),
(2, 4, 'Good', '2025-03-12 10:09:00.683063', 8, 6),
(3, 5, 'Same as image', '2025-03-12 10:09:30.107035', 5, 6),
(4, 5, 'Good', '2025-03-16 16:00:01.231281', 7, 6),
(5, 5, 'Same as image, quality also good', '2025-03-18 14:48:17.159333', 9, 6);

-- --------------------------------------------------------

--
-- Table structure for table `fund_transfers`
--

CREATE TABLE `fund_transfers` (
  `transaction_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `transferred_at` datetime(6) NOT NULL,
  `admin_id` bigint(20) NOT NULL,
  `charity_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fund_transfers`
--

INSERT INTO `fund_transfers` (`transaction_id`, `amount`, `status`, `transferred_at`, `admin_id`, `charity_id`) VALUES
(1, 5000.00, 'Pending', '2025-03-17 14:39:27.238469', 1, 3),
(2, 150000.00, 'Completed', '2025-03-11 14:42:32.424991', 1, 5),
(3, 15000.00, 'Completed', '2025-03-12 13:09:58.104193', 1, 5),
(4, 3000.00, 'Pending', '2025-03-16 15:57:02.232887', 1, 3),
(5, 3000.00, 'Pending', '2025-03-19 12:23:20.884374', 1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `ordered_at` datetime(6) NOT NULL,
  `customer_id` bigint(20) NOT NULL,
  `o_status` varchar(20) NOT NULL,
  `payment_status` varchar(20) NOT NULL,
  `driver_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `total_price`, `ordered_at`, `customer_id`, `o_status`, `payment_status`, `driver_id`) VALUES
(3, 525.00, '2025-03-18 15:57:49.889340', 6, '1', '0', NULL),
(4, 525.00, '2025-03-18 15:59:21.259049', 6, '3', '1', 13),
(5, 1350.00, '2025-03-19 07:15:15.525454', 6, '3', '1', 13),
(6, 1350.00, '2025-03-19 07:16:34.520913', 6, '3', '1', 13),
(7, 1350.00, '2025-03-19 07:17:20.120807', 6, '4', '3', NULL),
(8, 1350.00, '2025-03-19 07:18:16.209159', 6, '4', '3', NULL),
(9, 1350.00, '2025-03-19 07:19:23.841739', 6, '4', '3', NULL),
(10, 1350.00, '2025-03-19 07:19:39.226654', 6, '0', '0', NULL),
(11, 1350.00, '2025-03-19 07:21:11.971629', 6, '0', '0', NULL),
(12, 1350.00, '2025-03-19 07:21:52.566054', 6, '0', '0', NULL),
(13, 1350.00, '2025-03-19 07:22:22.405738', 6, '0', '0', NULL),
(14, 949.00, '2025-03-19 07:24:16.009703', 6, '0', '0', NULL),
(15, 830.00, '2025-03-19 07:32:19.201809', 6, '0', '0', NULL),
(16, 1650.00, '2025-03-19 08:37:49.861990', 6, '0', '0', NULL),
(17, 1650.00, '2025-03-19 08:39:25.324407', 6, '0', '0', NULL),
(18, 1650.00, '2025-03-19 08:40:40.304966', 6, '2', '0', 13),
(19, 1650.00, '2025-03-19 08:45:38.837028', 6, '0', '0', NULL),
(20, 1650.00, '2025-03-19 08:46:54.433348', 6, '0', '0', NULL),
(21, 1650.00, '2025-03-19 08:47:21.697467', 6, '0', '0', NULL),
(22, 1650.00, '2025-03-19 08:47:42.609663', 6, '0', '0', NULL),
(23, 1650.00, '2025-03-19 08:48:35.104268', 6, '0', '0', NULL),
(24, 1650.00, '2025-03-19 08:51:15.109803', 6, '0', '0', NULL),
(25, 1650.00, '2025-03-19 08:51:31.955426', 6, '0', '0', NULL),
(26, 1650.00, '2025-03-19 08:51:52.499852', 6, '0', '0', NULL),
(27, 1650.00, '2025-03-19 08:54:00.440852', 6, '0', '0', NULL),
(28, 1650.00, '2025-03-19 08:54:20.971471', 6, '0', '0', NULL),
(29, 949.00, '2025-03-19 08:57:50.940513', 6, '1', '0', NULL),
(30, 949.00, '2025-03-19 08:59:30.815033', 6, '0', '0', NULL),
(31, 949.00, '2025-03-19 09:00:47.874482', 6, '0', '0', NULL),
(32, 1499.00, '2025-03-19 09:04:34.396092', 6, '0', '0', NULL),
(33, 285.00, '2025-03-19 09:05:59.403819', 6, '0', '0', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `order_detail_id` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`order_detail_id`, `subtotal`, `order_id`, `product_id`, `quantity`) VALUES
(1, 475, 4, 9, 1),
(2, 1300, 5, 5, 2),
(3, 1300, 6, 5, 2),
(4, 1300, 7, 5, 2),
(5, 1300, 8, 5, 2),
(6, 1300, 9, 5, 2),
(7, 1300, 10, 5, 2),
(8, 1300, 11, 5, 2),
(9, 1300, 12, 5, 2),
(10, 1300, 13, 5, 2),
(11, 899, 14, 7, 1),
(12, 780, 15, 6, 1),
(13, 1600, 16, 11, 1),
(14, 1600, 17, 11, 1),
(15, 1600, 18, 11, 1),
(16, 1600, 19, 11, 1),
(17, 1600, 20, 11, 1),
(18, 1600, 21, 11, 1),
(19, 1600, 22, 11, 1),
(20, 1600, 23, 11, 1),
(21, 1600, 24, 11, 1),
(22, 1600, 25, 11, 1),
(23, 1600, 26, 11, 1),
(24, 1600, 27, 11, 1),
(25, 1600, 28, 11, 1),
(26, 899, 29, 7, 1),
(27, 899, 30, 7, 1),
(28, 899, 31, 7, 1),
(29, 899, 32, 7, 1),
(30, 550, 32, 1, 1),
(31, 235, 33, 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `prod_quen` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `available` tinyint(1) NOT NULL,
  `image` varchar(2000) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `donor_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `description`, `prod_quen`, `price`, `available`, `image`, `created_at`, `category_id`, `donor_id`) VALUES
(1, 'Blue Denim', 'Men\\\'s Jeans Daily Wear\', \'Check out these stylish blue jeans that are perfect for any casual outing!', 6, 550.00, 1, 'mens1.jpg', '2025-03-11 05:25:47.765692', 1, 2),
(2, 'Women Kurti', 'Step into elegance with this stunning dress! Featuring a beautifully patterned fabric, the dress showcases a harmonious blend of rich colors, including deep reds and soft blues, adorned with intricate floral designs. The long sleeves and flattering waistline create a timeless silhouette, while the full skirt adds a playful touch. Perfect for special occasions, this dress is sure to make you feel fabulous and confident!', 1, 350.00, 0, 'women5.jpg', '2025-03-11 05:27:23.288396', 2, 2),
(3, 'School Red Bagpack', 'This vibrant red backpack features striking green and red lettering, making it a stylish and eye-catching accessory for any occasion. Designed for both functionality and aesthetics, it offers ample storage space and comfortable straps, perfect for school, travel, or daily use. The bold color combination ensures that this backpack stands out while providing durability and practicality for everyday adventures.', 16, 999.00, 1, 'other6.jpg', '2025-03-11 05:31:27.643835', 3, 2),
(4, 'The Great Gatsby by F. scott fitzgerald', '\"The Great Gatsby\" captures the essence of F. Scott Fitzgerald\'s classic novel, showcasing the opulence and intrigue of the Roaring Twenties. The vibrant colors and striking imagery evoke the glamour and complexity of the characters, making it a perfect addition to any literary collection or home decor. Ideal for fans of the book and film alike, this print serves as a timeless tribute to a story of ambition, love, and the pursuit of the American Dream.', 0, 235.00, 1, 'Book1.jpeg', '2025-03-11 05:38:53.268284', 3, 2),
(5, 'Denim Shirt', 'This stylish denim shirt is designed for versatility and comfort, featuring a classic cut that pairs effortlessly with jeans for a timeless look. Crafted from high-quality denim, it offers durability while maintaining a soft feel against the skin. The shirt includes functional pockets and a button-down front, making it a practical choice for both casual outings and relaxed gatherings.', 0, 650.00, 1, 'user-7.png', '2025-03-11 05:56:47.926141', 2, 2),
(6, 'Customize Purse', 'This exquisite crocheted purse features a stylish tassel, adding a touch of elegance to its handcrafted design. Perfect for both casual outings and special occasions, it combines functionality with a unique aesthetic. The intricate crochet work showcases artisanal craftsmanship, making it a standout accessory for any wardrobe.', 6, 780.00, 1, 'women3.jpg', '2025-03-11 05:59:01.916980', 2, 2),
(7, 'Designer Kurta', 'Check out this stunning dress that’s perfect for any casual outing! It features a beautiful blend of pastel colors, creating a soft and inviting look. The intricate embroidery adds a touch of elegance, while the three-quarter sleeves provide comfort and style.', 4, 899.00, 1, 'women4.jpg', '2025-03-11 15:26:56.186162', 2, 4),
(8, 'Notbooks set of 5', 'Introducing a delightful set of notebooks, perfect for capturing your thoughts, dreams, and ideas! This charming stack features a variety of styles, including spiral-bound and classic hardcover designs, each with a unique texture and feel. Whether you\'re jotting down notes, sketching, or journaling, these notebooks are your ideal companions.', 20, 375.00, 1, 'other1.jpg', '2025-03-11 15:30:52.752900', 3, 4),
(9, 'Shirt', 'Introducing our stylish long-sleeve button-up shirt, perfect for any occasion! Crafted from a soft, breathable fabric, this shirt features a classic light gray color with a subtle checkered pattern, adding a touch of sophistication to your wardrobe. The tailored fit ensures a flattering silhouette, while the button-down collar and cuffed sleeves provide a polished look. Whether you\'re dressing up for work or enjoying a casual outing, this versatile shirt is a must-have! ????', 1, 475.00, 1, 'men2.jpg', '2025-03-11 15:36:15.380333', 1, 4),
(10, 'Long Skirt', 'Step into effortless elegance with this stunning long skirt! Crafted from a soft, flowy fabric, it features a chic navy background adorned with delicate white patterns, adding a touch of whimsy to your wardrobe. The elastic waistband ensures a comfortable fit, making it perfect for all-day wear.', 1, 350.00, 1, 'women1.jpg', '2025-03-11 15:44:17.019383', 2, 4),
(11, 'Snekers', 'Step into style and comfort with these fabulous Adidas sneakers! Featuring a sleek black suede upper, these kicks are adorned with the iconic three white stripes that scream classic cool. The vibrant red logo adds a pop of color, while the cushioned brown sole ensures all-day comfort. Perfect for casual outings or sporty adventures, these shoes blend functionality with flair.', 1, 1600.00, 1, 'men4.jpg', '2025-03-11 15:49:15.194678', 1, 4);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `user_type` varchar(10) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `otp` varchar(7) DEFAULT NULL,
  `otp_used` varchar(7) DEFAULT NULL,
  `last_login` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `password`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `user_type`, `phone_number`, `address`, `otp`, `otp_used`, `last_login`) VALUES
(1, 'Admin', 1, 'Admin', 'Krisha', 'Doshi', 'doshikrisha781@gmail.com \n', 1, 1, '0000-00-00 00:00:00.000000', 'admin', '9878675432', 'Ahemdabad', '0', '0', '0000-00-00 00:00:00.000000'),
(2, 'pbkdf2_sha256$720000$z6P4JScvrNyx6imTah5jEx$HBufbczRtUov9jPnGT5inGhoouVBdHHPgQl8upP6ZOU=', 0, 'Donor1', 'Rohan', 'Sharma', 'doshikrisha1604@gmail.com', 0, 1, '2025-03-10 17:03:35.373088', 'donor', '7898764523', '12,Ahemdabad', '0', '0', '2025-03-17 16:10:58.285248'),
(3, 'pbkdf2_sha256$720000$QfYCFYA8hjgNVBp7XuS74F$l6DUQWjWaoZ2h3Do+oalM4fdIaImqKuSUjyvR24TnO0=', 0, 'GiveAway', 'Manisha', 'Doshi', 'doshimanisha14783@gmail.com', 0, 1, '2025-03-11 06:07:46.933379', 'charity', '7823451234', '123,Anand', '0', '0', '2025-03-17 16:12:52.797387'),
(4, 'pbkdf2_sha256$720000$NYgKD58UBdbOjCtku2mH9k$HUbeEe8S7eIlYQ0fPBs17LMfc8p9s/wNhiDbMuQnKog=', 0, 'Donor2', 'Manisha', 'Sharma', 'doshimanisha14882@gmail.com', 0, 1, '2025-03-11 09:14:37.784073', 'donor', '7867098235', 'Vadodara', '0', '0', '2025-03-11 09:14:39.250808'),
(5, 'pbkdf2_sha256$720000$suCZjRSq6aBR9tvAKfSUyY$KHP7L/q/jpd3buaTudk/u52pYBRoAURLtWus+Eoxvhs=', 0, 'DonateComunity', 'Dhurva', 'Darji', 'darjidhruva8@gmail.com', 0, 1, '2025-03-11 14:40:59.646873', 'charity', '8978654908', 'Sola road, Naranpura, Ahemdabad', '0', '0', '2025-03-11 14:41:00.292145'),
(6, 'pbkdf2_sha256$720000$ySFXaCYBympfBbA0PrVhwr$qYHWnyxe+LgjUJLKSo8UiVq4STHyIXaQonCghhr/idc=', 0, 'HP', 'Heena', 'Raina', 'demo@gmail.com', 0, 1, '2025-03-11 17:03:40.790617', 'customer', '9852738229', '12, Maa society, new Dairy, Ahemdabad', '96820', '1', '2025-03-19 12:16:29.370162'),
(7, 'Driver1', 0, 'Driver', 'Utpal', 'Doshi', 'doshiutpal@gmail.com', 0, 1, '0000-00-00 00:00:00.000000', 'driver', '9856742398', 'Ahemdabad', NULL, NULL, '0000-00-00 00:00:00.000000'),
(13, 'pbkdf2_sha256$720000$LfeqqNRx3DFK5TvGOfmkpf$Tm+4RCnjJZ+y78eebUqZF439YzVtWCaYPuFai64FFPA=', 0, 'Driver1', 'Nishu', 'Shah', 'demo1@gmail.com', 0, 1, '2025-03-19 06:35:17.948035', 'driver', '98723834678', 'Ahemdabad', '87216', '1', '2025-03-19 12:19:58.078901');

-- --------------------------------------------------------

--
-- Table structure for table `users_groups`
--

CREATE TABLE `users_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_user_permissions`
--

CREATE TABLE `users_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `cart_tables`
--
ALTER TABLE `cart_tables`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `cart_tables_product_id_9068e5c7_fk_products_product_id` (`product_id`),
  ADD KEY `cart_tables_customer_id_a5c2fcfd_fk_customers_user_id` (`customer_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `charity_institutes`
--
ALTER TABLE `charity_institutes`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `bank_account_number` (`bank_account_number`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `customers_user_id_updated_at_bf97bc1c_uniq` (`user_id`,`updated_at`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_Users_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `donation_requests`
--
ALTER TABLE `donation_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `donation_requests_product_id_1f717937_fk_products_product_id` (`product_id`),
  ADD KEY `donation_requests_charity_id_01c61969_fk_charity_i` (`charity_id`);

--
-- Indexes for table `donors`
--
ALTER TABLE `donors`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `donors_user_id_updated_at_f0c02ec6_uniq` (`user_id`,`updated_at`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `license_number` (`license_number`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `feedbacks_product_id_0f657eb1_fk_products_product_id` (`product_id`),
  ADD KEY `feedbacks_customer_id_a064ac85_fk_customers_user_id` (`customer_id`);

--
-- Indexes for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `fund_transfers_admin_id_dacb3666_fk_admins_user_id` (`admin_id`),
  ADD KEY `fund_transfers_charity_id_05c6bcaf_fk_charity_institutes_user_id` (`charity_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `orders_customer_id_b7016332_fk_customers_user_id` (`customer_id`),
  ADD KEY `orders_driver_id_6c546ab5_fk_drivers_user_id` (`driver_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `order_details_order_id_9401d97b_fk_orders_order_id` (`order_id`),
  ADD KEY `order_details_product_id_a3b1bac1_fk_products_product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `products_category_id_a7a3a156_fk_categories_category_id` (`category_id`),
  ADD KEY `products_donor_id_d58b7fba_fk_donors_user_id` (`donor_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `users_groups`
--
ALTER TABLE `users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Users_groups_user_id_group_id_590dc796_uniq` (`user_id`,`group_id`),
  ADD KEY `Users_groups_group_id_2ddde7ed_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `users_user_permissions`
--
ALTER TABLE `users_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Users_user_permissions_user_id_permission_id_f5781f04_uniq` (`user_id`,`permission_id`),
  ADD KEY `Users_user_permissio_permission_id_7995fa19_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `cart_tables`
--
ALTER TABLE `cart_tables`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `donation_requests`
--
ALTER TABLE `donation_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users_user_permissions`
--
ALTER TABLE `users_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_user_id_b3ea64ed_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `cart_tables`
--
ALTER TABLE `cart_tables`
  ADD CONSTRAINT `cart_tables_customer_id_a5c2fcfd_fk_customers_user_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`user_id`),
  ADD CONSTRAINT `cart_tables_product_id_9068e5c7_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `charity_institutes`
--
ALTER TABLE `charity_institutes`
  ADD CONSTRAINT `charity_institutes_user_id_68f00542_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_user_id_28f6c6eb_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `donation_requests`
--
ALTER TABLE `donation_requests`
  ADD CONSTRAINT `donation_requests_charity_id_01c61969_fk_charity_i` FOREIGN KEY (`charity_id`) REFERENCES `charity_institutes` (`user_id`),
  ADD CONSTRAINT `donation_requests_product_id_1f717937_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `donors`
--
ALTER TABLE `donors`
  ADD CONSTRAINT `donors_user_id_7eb5bfa3_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `drivers`
--
ALTER TABLE `drivers`
  ADD CONSTRAINT `drivers_user_id_b7673606_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD CONSTRAINT `feedbacks_customer_id_a064ac85_fk_customers_user_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`user_id`),
  ADD CONSTRAINT `feedbacks_product_id_0f657eb1_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  ADD CONSTRAINT `fund_transfers_admin_id_dacb3666_fk_admins_user_id` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`user_id`),
  ADD CONSTRAINT `fund_transfers_charity_id_05c6bcaf_fk_charity_institutes_user_id` FOREIGN KEY (`charity_id`) REFERENCES `charity_institutes` (`user_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_b7016332_fk_customers_user_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`user_id`),
  ADD CONSTRAINT `orders_driver_id_6c546ab5_fk_drivers_user_id` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_order_id_9401d97b_fk_orders_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_details_product_id_a3b1bac1_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_a7a3a156_fk_categories_category_id` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  ADD CONSTRAINT `products_donor_id_d58b7fba_fk_donors_user_id` FOREIGN KEY (`donor_id`) REFERENCES `donors` (`user_id`);

--
-- Constraints for table `users_groups`
--
ALTER TABLE `users_groups`
  ADD CONSTRAINT `Users_groups_group_id_2ddde7ed_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `Users_groups_user_id_d0013979_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `users_user_permissions`
--
ALTER TABLE `users_user_permissions`
  ADD CONSTRAINT `Users_user_permissio_permission_id_7995fa19_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `Users_user_permissions_user_id_c976b39e_fk_Users_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
