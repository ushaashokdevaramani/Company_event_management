-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2022 at 07:40 AM
-- Server version: 10.4.19-MariaDB
-- PHP Version: 8.0.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `odjms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking_list`
--

CREATE TABLE `booking_list` (
  `id` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `event_id` int(30) NOT NULL,
  `package_id` int(30) NOT NULL,
  `client_name` text NOT NULL,
  `client_contact` text NOT NULL,
  `client_address` text NOT NULL,
  `event_venue` text NOT NULL,
  `event_schedule` datetime NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `remarks` text NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `booking_list`
--

INSERT INTO `booking_list` (`id`, `code`, `event_id`, `package_id`, `client_name`, `client_contact`, `client_address`, `event_venue`, `event_schedule`, `status`, `remarks`, `date_created`, `date_updated`) VALUES
(1, '202201-00001', 1, 1, 'Mark Cooper', '09123456789', 'Sample Address', 'Over There', '2022-02-01 17:00:00', 0, 'Sample other information only.', '2022-01-29 12:05:27', '2022-01-29 13:41:51'),
(2, '202201-00002', 2, 2, 'John D Smitn', '09456789123', 'Sample address2', 'Here', '2022-06-23 10:00:00', 0, 'Sample only', '2022-01-29 13:14:02', '2022-01-29 13:41:51'),
(3, '202201-00003', 4, 1, 'Claire Blake', '09784561236', 'Here City', 'There', '2022-02-04 22:00:00', 1, 'Test only', '2022-01-29 13:16:05', '2022-01-29 14:22:56'),
(4, '202201-00004', 3, 2, 'Mike Williams', '09123654987', 'Sample Address', 'In Our Company Building', '2022-01-28 09:00:00', 2, 'Sample', '2022-01-29 13:19:13', '2022-01-29 14:34:21'),
(6, '202201-00005', 3, 2, 'Samantha Lou', '089654654', 'Test', 'There', '2022-01-13 16:34:00', 3, '54564', '2022-01-29 14:35:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `event_list`
--

CREATE TABLE `event_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `event_list`
--

INSERT INTO `event_list` (`id`, `name`, `description`, `status`, `delete_flag`, `date_created`, `date_updated`) VALUES
(1, 'Team Building Retreat', 'Foster team cohesion and productivity with our Team Building Retreats. Escape to inspiring locations where activities and workshops promote collaboration and leadership skills. Our customized programs cater to diverse team dynamics, enhancing morale and organizational synergy.', 1, 0, '2022-01-28 16:31:12', NULL),
(2, 'Product Launch Event', 'Launch new products with impact and precision through our Product Launch Events. From strategic planning to media coordination, we orchestrate successful launches that captivate your target audience. Let us elevate your brand with innovative event solutions and flawless execution.', 1, 0, '2022-01-28 16:31:33', NULL),
(3, 'Corporate Training Seminar', 'Empower your workforce with insightful Corporate Training Seminars. Our expert facilitators deliver engaging sessions on leadership, industry trends, and skill development. Enhance professional growth and organizational effectiveness with our tailored learning experiences.', 1, 0, '2022-01-28 16:31:45', NULL),
(4, 'Annual Corporate Gala', 'Celebrate corporate milestones with elegance and style at our Annual Corporate Gala. From sophisticated venue selections to gourmet dining and thematic decor, we ensure every detail reflects your companys success and vision. Our expert planners tailor each aspect to create an unforgettable evening of achievement and camaraderie.', 1, 0, '2022-01-28 16:31:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `message_list`
--

CREATE TABLE `message_list` (
  `id` int(30) NOT NULL,
  `fullname` text NOT NULL,
  `contact` text NOT NULL,
  `email` text NOT NULL,
  `message` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `message_list`
--

INSERT INTO `message_list` (`id`, `fullname`, `contact`, `email`, `message`, `status`, `date_created`) VALUES
(1, 'Mark Cooper', '09456123789', 'mcooper@sample.com', 'Sample Inquiry only', 1, '2022-01-06 09:13:14'),
(2, 'Mark Cooper', '09123456789', 'mcopper@sample.com', 'Sample Inquiry only.', 0, '2022-01-29 14:33:58');

-- --------------------------------------------------------

--
-- Table structure for table `package_list`
--

CREATE TABLE `package_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `price` float NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_flag` tinyint(1) NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `package_list`
--

INSERT INTO `package_list` (`id`, `name`, `description`, `price`, `status`, `delete_flag`, `date_created`, `date_updated`)
VALUES
(1, 'Premium Event Package', '<p>Elevate your corporate events with our Premium Event Package. Designed for large-scale gatherings and high-profile functions, this package offers comprehensive event planning and execution services. From luxurious venues to gourmet catering, we ensure every detail exceeds expectations.</p><p>Benefit from personalized event coordination, VIP services, and cutting-edge technology solutions. Our team of experts handles everything from concept development to post-event analysis, guaranteeing a memorable and impactful event for your company.</p>', 5000, 1, 0, '2024-07-13 09:05:00', NULL),
(2, 'Virtual Event Package', '<p>Adapt to the digital age with our Virtual Event Package tailored for remote and hybrid events. Perfect for global conferences, webinars, and online seminars, this package includes virtual platform setup, technical support, and interactive features.</p><p>Engage participants with multimedia presentations, live Q&A sessions, and networking opportunities. Our advanced virtual event solutions ensure seamless connectivity and professional delivery, making your virtual events as impactful as in-person gatherings.</p>', 3500, 1, 0, '2024-07-13 09:10:00', NULL),
(3, 'Team Building Package', '<p>Strengthen team dynamics with our Team Building Package. Designed for fostering collaboration and morale, this package includes engaging team activities, facilitation by experienced coaches, and customized workshops.</p><p>Choose from indoor and outdoor team building exercises, leadership development programs, and recreational outings. Our goal is to enhance teamwork and boost productivity in your organization.</p>', 3000, 1, 0, '2024-07-13 09:15:00', NULL),
(4, 'Annual Conference Package', '<p>Host successful annual conferences with our Annual Conference Package. Tailored for industry gatherings and professional summits, this package includes venue selection, event branding, keynote speaker arrangements, and logistical support.</p><p>Ensure seamless event execution with dedicated event managers overseeing every detail. From registration management to post-event follow-up, we provide comprehensive solutions for your conference needs.</p>', 4500, 1, 0, '2024-07-13 09:20:00', NULL),
(5, 'Holiday Party Package', '<p>Celebrate the festive season with our Holiday Party Package. Ideal for end-of-year celebrations and company milestones, this package includes themed decorations, entertainment options, gourmet catering, and festive ambiance.</p><p>Personalize your party with seasonal cocktails, live music performances, and interactive games. Our team ensures a joyful and memorable experience for all attendees, making your holiday party truly special.</p>', 2800, 1, 0, '2024-07-13 09:25:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `system_info`
--

CREATE TABLE `system_info` (
  `id` int(30) NOT NULL,
  `meta_field` text NOT NULL,
  `meta_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `system_info`
--

INSERT INTO `system_info` (`id`, `meta_field`, `meta_value`) VALUES
(1, 'name', 'Company Event Management System'),
(6, 'short_name', 'CEMS'),
(11, 'logo', 'uploads/emp-logo.jpg'),
(13, 'user_avatar', 'uploads/user_avatar.jpg'),
(14, 'cover', 'uploads/employee-engagement-software.jpg'),
(15, 'content', 'Array'),
(16, 'email', 'usha@test.com'),
(17, 'contact', '09854698789 / 78945632'),
(18, 'from_time', '11:00'),
(19, 'to_time', '21:30'),
(20, 'address', 'XYZ Street, There City, Here, 2306');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(50) NOT NULL,
  `firstname` varchar(250) NOT NULL,
  `middlename` text DEFAULT NULL,
  `lastname` varchar(250) NOT NULL,
  `username` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `status` int(1) NOT NULL DEFAULT 1 COMMENT '0=not verified, 1 = verified',
  `date_added` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `middlename`, `lastname`, `username`, `password`, `avatar`, `last_login`, `type`, `status`, `date_added`, `date_updated`) VALUES
(1, 'Adminstrator', NULL, 'Admin', 'admin', '0192023a7bbd73250516f069df18b500', 'uploads/avatar-1.png?v=1639468007', NULL, 1, 1, '2021-01-20 14:02:37', '2021-12-14 15:47:08'),
(4, 'Smantha', NULL, 'Lou', 'slou', '1ed1255790523a907da869eab7306f5a', 'uploads/avatar-4.png?v=1641346647', NULL, 2, 1, '2022-01-05 09:36:56', '2022-01-05 09:37:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `event_list`
--
ALTER TABLE `event_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message_list`
--
ALTER TABLE `message_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_list`
--
ALTER TABLE `package_list`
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
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking_list`
--
ALTER TABLE `booking_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `event_list`
--
ALTER TABLE `event_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `message_list`
--
ALTER TABLE `message_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `package_list`
--
ALTER TABLE `package_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `system_info`
--
ALTER TABLE `system_info`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD CONSTRAINT `booking_list_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `package_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_list_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `event_list` (`id`) ON DELETE CASCADE;
COMMIT;


CREATE TABLE `review_list` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `booking_id` int(11) NOT NULL,
  `client_name` text NOT NULL,
  `rating` int(1) NOT NULL,
  `comment` text NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  FOREIGN KEY (`booking_id`) REFERENCES `booking_list`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
