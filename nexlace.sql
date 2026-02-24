-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 21, 2026 at 05:42 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nexlace`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `full_name`, `email`, `created_at`, `last_login`) VALUES
(1, 'shashank', 'shashank@123', 'Shashank Shankar Madiwal', 'shashank@nexlace.com', '2026-01-21 15:57:26', '2026-02-10 05:10:54');

-- --------------------------------------------------------

--
-- Table structure for table `contracts`
--

CREATE TABLE `contracts` (
  `id` int NOT NULL,
  `job_id` int NOT NULL,
  `client_id` int NOT NULL,
  `freelancer_id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_type` enum('fixed','hourly') DEFAULT 'fixed',
  `status` enum('active','paused','completed','cancelled','disputed') DEFAULT 'active',
  `start_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `end_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `developers`
--

CREATE TABLE `developers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `rate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `availability` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'more_than_30',
  `location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `languages` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `work_history` text COLLATE utf8mb4_general_ci,
  `education` text COLLATE utf8mb4_general_ci,
  `project_link` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_general_ci,
  `skills` text COLLATE utf8mb4_general_ci,
  `portfolio_images` text COLLATE utf8mb4_general_ci,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `developers`
--

INSERT INTO `developers` (`id`, `user_id`, `title`, `rate`, `availability`, `location`, `phone`, `languages`, `work_history`, `education`, `project_link`, `bio`, `skills`, `portfolio_images`, `image_path`, `created_at`, `updated_at`) VALUES
(9, 3, 'Frontend Developer', 15000.00, 'more_than_30', 'Avaraguppa ,Siddapura', '1234567878', 'English,kannada', 'Freelance Content Writer | Remote | 2022 – Present\r\nProduce SEO-optimized articles for tech clients, averaging 4 projects monthly.\r\nRetail Team Lead | Fashion Hub, Denver, CO | 2019 – 2022\r\nTrained 5 new hires and managed cash drawer reconciliations.', 'BS Computer Science degree from a fictional \"University of Tech\" completed between 2018 and 2022', 'https://github.com/itsshashank09/NeXLace/security', 'Licensed Psychologist with 7+ years of clinical experience specializing in family and trauma therapy. Managed a caseload of 30-40 clients per month and improved treatment adherence by 20% through structured, evidence-based interventions. Experienced in helping patients reduce stress symptoms and strengthen family communication', 'php , Python , java', NULL, NULL, '2026-02-08 12:11:52', '2026-02-08 12:11:52'),
(10, 2, 'full stack developer', 50000.00, 'more_than_30', 'Jayanagar, Koramangala, Basavanagudi, BTM Layout, Banashankari.', '78945612321', 'English,kannada', 'Freelance Content Writer | Remote | 2022 – Present Produce SEO-optimized articles for tech clients, averaging 4 projects monthly. Retail Team Lead | Fashion Hub, Denver, CO | 2019 – 2022 Trained 5 new hires and managed cash drawer reconciliations.', 'BS Computer Science degree from a fictional \"University of Tech\" completed between 2018 and 2022 M.Tech Computer Science and Engineering  2023 - 2025', 'https://itsshashank09.github.io/NeXLace/', 'Freelance Content Writer | Remote | 2022 – Present Produce SEO-optimized articles for tech clients, averaging 4 projects monthly.Retail Team Lead | Fashion Hub, Denver, CO | 2019 – 2022 Trained 5 new hires and managed cash drawer reconciliations. wfyegwleiyugfiyWVEFYUIAWEGFVCJHWaelvfluyjblsvcsvedlciyvWESLICVLiweyvcjwEVUTWFDVWELUCVL  E EWYFW YUOFGYWVFY GWUYE GY T I FOERGRFLE4GF7Y IT QER EGF YITRFWE GFTFGWEUITFIUGWE', 'Python, Java, JavaScript ,C/C++ ,C# ,PHP ,SQL  ,Ruby', NULL, NULL, '2026-02-09 10:51:31', '2026-02-09 10:51:31');

-- --------------------------------------------------------

--
-- Table structure for table `invitations`
--

CREATE TABLE `invitations` (
  `id` int NOT NULL,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `work_type` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `work_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `work_details` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('pending','accepted','rejected') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `responded_at` timestamp NULL DEFAULT NULL,
  `job_id` int DEFAULT NULL,
  `application_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invitations`
--

INSERT INTO `invitations` (`id`, `sender_id`, `receiver_id`, `work_type`, `work_email`, `work_details`, `status`, `created_at`, `responded_at`, `job_id`, `application_id`) VALUES
(37, 3, 2, 'Job Application', 'maheshy@gmail.com', 'Hi! I\'m interested in your job posting: \"ytr\"\n\nProposed Rate: ₹14,995\n\nCover Letter:\nn', 'accepted', '2026-02-09 06:14:20', '2026-02-09 06:14:36', 10, 14);

-- --------------------------------------------------------

--
-- Table structure for table `job_applications`
--

CREATE TABLE `job_applications` (
  `id` int NOT NULL,
  `job_id` int NOT NULL,
  `cover_letter` text COLLATE utf8mb4_general_ci,
  `proposed_budget` decimal(10,2) DEFAULT NULL,
  `proposed_timeline` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `developer_id` int NOT NULL,
  `client_id` int NOT NULL DEFAULT '0',
  `proposed_rate` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_applications`
--

INSERT INTO `job_applications` (`id`, `job_id`, `cover_letter`, `proposed_budget`, `proposed_timeline`, `status`, `created_at`, `updated_at`, `developer_id`, `client_id`, `proposed_rate`) VALUES
(14, 10, 'n', NULL, NULL, 'accepted', '2026-02-09 06:14:20', '2026-02-09 06:14:36', 3, 2, 14995.00);

-- --------------------------------------------------------

--
-- Table structure for table `job_invitations`
--

CREATE TABLE `job_invitations` (
  `id` int NOT NULL,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `work_type` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `work_details` text COLLATE utf8mb4_general_ci NOT NULL,
  `work_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('pending','accepted','rejected') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `responded_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `liked_jobs`
--

CREATE TABLE `liked_jobs` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `job_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `attempts` int DEFAULT '1',
  `last_attempt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int NOT NULL,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `attachment_path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  `message_type` enum('text','invitation') COLLATE utf8mb4_general_ci DEFAULT 'text',
  `invitation_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `message`, `attachment_path`, `attachment_name`, `created_at`, `is_read`, `message_type`, `invitation_id`) VALUES
(92, 2, 3, 'Hi! I\'ve reviewed your job application and I\'d like to move forward. Let\'s discuss the project details and next steps!', NULL, NULL, '2026-02-09 06:14:36', 1, 'text', NULL),
(93, 3, 2, 'vvv', NULL, NULL, '2026-02-09 06:25:41', 1, 'text', NULL),
(94, 3, 2, 'bg', NULL, NULL, '2026-02-09 06:25:59', 1, 'text', NULL),
(95, 2, 3, 'kjkkk', NULL, NULL, '2026-02-10 06:30:31', 1, 'text', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'info',
  `is_read` tinyint(1) DEFAULT '0',
  `link` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `is_read`, `link`, `created_at`) VALUES
(33, 3, 'New Application Received', 'shashank has applied for your job: mobile app', 'application', 1, 'messege.php', '2026-02-08 08:17:22'),
(34, 2, 'New Application Received', 'maheshwarayya has applied for your job: ytr', 'application', 1, 'messege.php', '2026-02-09 05:24:58'),
(35, 2, 'New Application Received', 'maheshwarayya has applied for your job: ytr', 'application', 1, 'messege.php', '2026-02-09 05:26:54'),
(36, 2, 'New Application Received', 'maheshwarayya has applied for your job: ytr', 'application', 1, 'messege.php', '2026-02-09 05:36:20'),
(45, 3, 'New Message from shashank', 'kjkkk', 'message', 0, 'messege.php', '2026-02-10 06:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `post_jobs`
--

CREATE TABLE `post_jobs` (
  `id` int NOT NULL,
  `job_title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `job_details` varchar(1000) COLLATE utf8mb4_general_ci NOT NULL,
  `skills_required` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `estimated_budget` int NOT NULL,
  `project_timeline` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Web Development',
  `project_type` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Fixed Price',
  `experience_level` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Intermediate',
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Open',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_id` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_jobs`
--

INSERT INTO `post_jobs` (`id`, `job_title`, `job_details`, `skills_required`, `estimated_budget`, `project_timeline`, `category`, `project_type`, `experience_level`, `status`, `created_at`, `updated_at`, `user_id`) VALUES
(1, 'frontend', 'vhvhjgcjhg', 'java,python', 100, 'Less than 1 month', 'Web Development', 'Fixed Price', 'Entry Level', 'Open', '2026-01-21 15:57:26', '2026-01-21 15:57:26', 0),
(2, 'frontendvd d', 'kuyfifkyfktf', 'java', 1000, 'Less than 1 month', 'UI/UX Design', 'Hourly', 'Intermediate', 'Open', '2026-01-21 15:57:26', '2026-01-21 15:57:26', 0),
(4, 'Web Development', 'rgt', 'HTML,CSS,JS', 10000, 'Less than 1 month', 'Mobile Apps', 'Hourly', 'Intermediate', 'Open', '2026-01-27 05:48:15', '2026-01-27 05:48:15', 10),
(8, 'Python dev', 'rewtyuii', 'HTML,CSS,JS', 111, '', 'Web Development', 'Fixed Price', 'Entry Level', 'Open', '2026-02-08 07:59:56', '2026-02-08 07:59:56', 2),
(10, 'ytr', 'rth', 'HTML,CSS,JS,php', 222, '', 'Web Development', 'Fixed Price', 'Entry Level', 'Open', '2026-02-09 05:16:46', '2026-02-09 05:16:46', 2),
(11, 'E', 'ER', 'DF', 455, '', 'Web Development', 'Fixed Price', 'Entry Level', 'Open', '2026-02-09 05:23:48', '2026-02-09 05:23:48', 3);

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `Id` int NOT NULL,
  `Name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Professional Headline` varchar(500) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `Bio` varchar(500) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `image` varchar(500) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`Id`, `Name`, `Email`, `Password`, `Professional Headline`, `Bio`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Pavan', 'pavansh748325@gmail.com', '$2y$10$VRCJBTHETa41zVOR47ya.OED/V51HYvHXJD2Okq460iMbXl7GbYq.', 'The Entrepreneur', 'hii', 'uploads/profile_images/profile_pavansh748325_gmail_com_1768541919.jpeg', '2026-01-21 15:57:26', '2026-01-21 15:57:26'),
(2, 'shashank', 'shashank@gmail.com', '$2y$10$1AEv/6EZ.4UyGSfpe4kWteTYkxtCceCp8TqGZx1SQ9ae0.1e6Mrt.', 'hiii', 'hello', '', '2026-01-21 15:57:26', '2026-01-23 05:33:01'),
(3, 'maheshwarayya', 'maheshy@gmail.com', '$2y$10$thrpC/oYjCEajBh9TcSbA.X29hOQWo5.0k8/X.MvUhaxm99Xpffxy', '', '', 'uploads/profile_images/profile_maheshy_gmail_com_1769149203.jpeg', '2026-01-21 15:57:26', '2026-01-23 06:20:03'),
(5, 'sharad', 'sharadnaik777@gmail.com', '$2y$10$ui66ACwBmwkJeaY37l9nke/qe.CthNidJfFGYHlHPQihy19qOM.RO', '', '', '', '2026-01-21 15:57:26', '2026-01-21 15:57:26'),
(7, 'Sarah J.', 'sarah@example.com', '$2y$10$pIxmUQwS08pBj32vPxDnHOftvSIVKUyWUHmRPFlQazgovlOT/uqje', 'Senior Frontend Developer', 'Expert in React and Node.js', 'https://lh3.googleusercontent.com/aida-public/AB6AXuClboGwbK4px3C5fwaYmYHOG7Lt_jnhSNbyEKG55gmoQ7BEvJAiwwLlpglaGY2VMdmqy_v1gGSwwJMeaXB9JIGPmwnzAAvzgd6R3U7QHS9sd0aKVqGLGXOm-dplNy6UIXTmZabfdJmdaJhIdHMGlJW4yKRkEjXZK9h7HbUyMA0m5c-x1hOKZLRAUibpwth_MnWnNJQiJkybg71UzwPyRzonSGBFVbY1OdefYb8dplCoHx_M1v74GHswArgS7vwshRJUzlIhLZl_n_I', '2026-01-21 15:57:26', '2026-01-21 15:57:26'),
(9, 'clint', 'sharadnaik7773@gmail.com', '$2y$10$5oOhz/cdKlm7tbQHqnh86.2tNnoOwddGspEjjOXAa3Si0jH/oZVsi', '', '', '', '2026-01-21 15:57:26', '2026-01-21 15:57:26'),
(10, 'shashank', 'shashankshankarmadiwal@gmail.com', '$2y$10$.8Lm7w.g/ICwJHv7qEfpXOJm.Qe1PoJbCIWdV0k9HM5bLWdrcOWWO', '', '', '', '2026-01-27 05:21:36', '2026-01-27 05:21:36');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int NOT NULL,
  `reviewer_id` int NOT NULL,
  `reviewee_id` int NOT NULL,
  `job_id` int DEFAULT NULL,
  `rating` int NOT NULL,
  `review_text` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `session_token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `ip_address` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `device_type` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Unknown',
  `last_activity` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `session_token`, `ip_address`, `user_agent`, `device_type`, `last_activity`, `created_at`) VALUES
(74, 3, '5b5454ce4b272bc16b9c1a0f1adfaba27610789c653cff6e3d1fbb7674c51022', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 11:56:17', '2026-02-08 06:26:17'),
(75, 2, 'db0a05b7e0b32b8e1c217ad008dc9986e72c2c28dea3d6fac4cfc8cb3065103b', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 12:12:31', '2026-02-08 06:42:31'),
(76, 1, '31d19fa9acfd0d5523be694279b2687857d86d949c1e81afb9969b1202186184', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 12:31:05', '2026-02-08 07:01:05'),
(77, 2, '2641de453d2d04c5c8f45659543e8cc04c8540906aa1a88a85ebe7baae65b293', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 12:51:06', '2026-02-08 07:21:06'),
(78, 1, '74c623803df9e457b6a218c65d4df2675d4cb409721f4c01edef47022cef65af', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 12:57:32', '2026-02-08 07:27:32'),
(79, 3, 'd3435b6fb18f6c9ba666b540bd5bf89638790e892864dfbc025f09b180c3e3c9', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 13:02:01', '2026-02-08 07:32:01'),
(80, 1, '7fb30aae00874e12479eb4aedd17e6b0161826213674e3c0e3c61d6aa7ead1d0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 13:21:21', '2026-02-08 07:51:21'),
(81, 3, '6a357c4a7a7f884a1ce2079da45f1b7fe002034c45ea2c859c5a39179b3a2237', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 13:22:25', '2026-02-08 07:52:25'),
(82, 3, '85c9e8158926c1a30c7868604168cf89e165dbcdabc5625a819e41e9a7a2e107', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-08 13:59:51', '2026-02-08 08:29:51'),
(83, 3, 'e06b0b5860a1cb9d1d3241a5669201173d658df5a716941ebb23fdcd578df80e', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-09 10:19:06', '2026-02-09 04:49:06'),
(84, 2, '9b9548bafe85dfbc055e014b57064b8f0b8b2b5140c42e996a304a87ca7e2b95', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-09 10:46:06', '2026-02-09 05:16:06'),
(85, 2, '9ab4082dd6ce5b01166575c3630ff98f5708b2ff16fe7c69e41d99a04cfae8c6', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-09 11:37:33', '2026-02-09 06:07:33'),
(86, 3, '38ee9131d69f496cb47c1ab6f564e991e2e985db9e5059ac4b9112d67ce415c0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-10 10:14:32', '2026-02-10 04:44:32'),
(87, 1, '2ef301ffeebd838bf0b4be412082dabef26b0eed4acdd4a643f79b9d345096e6', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-10 10:17:39', '2026-02-10 04:47:39'),
(88, 2, '73a73e7618d823666c5797c0924202703fb9577f7e27b52a1cd7c04ce6d11919', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-10 11:04:52', '2026-02-10 05:34:52'),
(89, 3, '3cbcd52e17309cbd327fef5d20a8c24a0004aae0e178da4ec0abf6ed2c127376', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-13 10:15:28', '2026-02-13 04:45:28'),
(90, 3, 'fe3a3c2934651203c4173cad41778d52d88d3873f8eec1538f7bd91a2438fd94', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-13 12:20:09', '2026-02-13 06:50:09'),
(91, 2, '0089ab0330f52d339fb8f958225f0170dcb4ab6e5410e71b19a547e3589d27cd', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-15 13:28:53', '2026-02-15 07:58:53'),
(92, 3, 'd96eded68e81ef8d8453fcaa3d114bd6a979a38278454f38bb55cb645727207a', '::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-15 13:37:24', '2026-02-15 08:07:24'),
(93, 3, 'b3628ce7f83079673b13b0f513b6af9fa54a9c3455a1b5a94b138b881baf0482', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-16 11:10:44', '2026-02-16 05:40:44'),
(94, 3, 'e410d74317c31adfb0eda030efc09e1ba376a818137592ea6cb304e9fe0fabb1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'Desktop', '2026-02-18 10:30:23', '2026-02-18 05:00:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_username` (`username`);

--
-- Indexes for table `contracts`
--
ALTER TABLE `contracts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `developers`
--
ALTER TABLE `developers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `invitations`
--
ALTER TABLE `invitations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_invitations_receiver` (`receiver_id`,`status`),
  ADD KEY `idx_invitations_sender` (`sender_id`);

--
-- Indexes for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_job_id` (`job_id`);

--
-- Indexes for table `job_invitations`
--
ALTER TABLE `job_invitations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_receiver_status` (`receiver_id`,`status`),
  ADD KEY `idx_sender_receiver` (`sender_id`,`receiver_id`);

--
-- Indexes for table `liked_jobs`
--
ALTER TABLE `liked_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_like` (`user_id`,`job_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_job` (`job_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_email` (`ip_address`,`email`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_is_read` (`is_read`);

--
-- Indexes for table `post_jobs`
--
ALTER TABLE `post_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Email_unique` (`Email`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reviewer_id` (`reviewer_id`),
  ADD KEY `idx_reviewee_id` (`reviewee_id`),
  ADD KEY `idx_job_id` (`job_id`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_session_token` (`session_token`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contracts`
--
ALTER TABLE `contracts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `developers`
--
ALTER TABLE `developers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `invitations`
--
ALTER TABLE `invitations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `job_applications`
--
ALTER TABLE `job_applications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `job_invitations`
--
ALTER TABLE `job_invitations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `liked_jobs`
--
ALTER TABLE `liked_jobs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `post_jobs`
--
ALTER TABLE `post_jobs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `developers`
--
ALTER TABLE `developers`
  ADD CONSTRAINT `developers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `invitations`
--
ALTER TABLE `invitations`
  ADD CONSTRAINT `invitations_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invitations_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `job_invitations`
--
ALTER TABLE `job_invitations`
  ADD CONSTRAINT `job_invitations_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_invitations_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `register` (`Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
