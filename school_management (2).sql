-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 16, 2026 at 08:16 AM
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
-- Database: `school_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `target_audience` enum('all','students','teachers','registrar','admin') DEFAULT 'all',
  `priority` enum('low','medium','high') DEFAULT 'medium',
  `posted_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `target_audience`, `priority`, `posted_by`, `created_at`) VALUES
(1, 'Trial Testing', 'hello everyone?', 'all', 'medium', 1, '2026-02-13 03:14:27');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` varchar(255) NOT NULL,
  `table_name` varchar(100) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `table_name`, `record_id`, `old_value`, `new_value`, `created_at`) VALUES
(1, 30, 'User logged in', NULL, NULL, NULL, NULL, '2026-02-16 06:55:39'),
(2, 30, 'User logged out', NULL, NULL, NULL, NULL, '2026-02-16 07:03:00'),
(3, 30, 'User logged in', NULL, NULL, NULL, NULL, '2026-02-16 07:03:13'),
(4, 30, 'User logged out', NULL, NULL, NULL, NULL, '2026-02-16 07:03:33'),
(5, 30, 'User logged in', NULL, NULL, NULL, NULL, '2026-02-16 07:12:54');

-- --------------------------------------------------------

--
-- Table structure for table `buildings`
--

CREATE TABLE `buildings` (
  `id` int(11) NOT NULL,
  `building_name` varchar(255) NOT NULL,
  `building_code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `buildings`
--

INSERT INTO `buildings` (`id`, `building_name`, `building_code`, `description`, `location`, `created_at`) VALUES
(1, 'Main Building', 'MB', 'Primary academic building', 'Campus Center', '2026-02-13 01:56:18'),
(2, 'Science Building', 'SB', 'Laboratories and science classrooms', 'East Wing', '2026-02-13 01:56:18'),
(3, 'Administration Building', 'AB', 'Administrative offices', 'West Wing', '2026-02-13 01:56:18');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `department_name` varchar(255) NOT NULL,
  `department_code` varchar(50) NOT NULL,
  `head_of_department` varchar(255) DEFAULT NULL,
  `office_location` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `department_name`, `department_code`, `head_of_department`, `office_location`, `contact_email`, `contact_phone`, `created_at`) VALUES
(1, 'Computer Science', 'CS', 'Dr. John Smith', 'Main Building, Room 205', 'cs@school.edu', NULL, '2026-02-13 01:56:18'),
(2, 'Mathematics', 'MATH', 'Dr. Jane Doe', 'Main Building, Room 210', 'math@school.edu', NULL, '2026-02-13 01:56:18'),
(3, 'English', 'ENG', 'Prof. Robert Johnson', 'Main Building, Room 215', 'english@school.edu', NULL, '2026-02-13 01:56:18'),
(4, 'Registrar', 'RD', 'registrar', 'main building', 'registrar@gmail.com', '0909091234', '2026-02-13 03:13:23');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('pending','in_progress','resolved') DEFAULT 'pending',
  `response` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `floor_plan_routes`
--

CREATE TABLE `floor_plan_routes` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `start_room` varchar(255) NOT NULL,
  `end_room` varchar(255) NOT NULL,
  `waypoints` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`waypoints`)),
  `visible_to_students` tinyint(1) DEFAULT 1,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `floor_plan_routes`
--

INSERT INTO `floor_plan_routes` (`id`, `name`, `description`, `start_room`, `end_room`, `waypoints`, `visible_to_students`, `created_by`, `created_at`, `updated_at`) VALUES
(2, 'Chapel to AVP office', 'chapel to avp', 'Chapel', 'AVP Office', '[{\"x\":562.2550685572911,\"y\":558.7019128789684},{\"x\":262.3960697598811,\"y\":433.4671148269287},{\"x\":254.89959478994584,\"y\":134.39894037429644},{\"x\":116.21480784614373,\"y\":128.7914121033096}]', 1, 1, '2026-02-16 04:34:28', '2026-02-16 05:38:47'),
(3, 'HR to Clinic', 'clinic', 'HR', 'Clinic', '[{\"x\":181.80896383307714,\"y\":465.2431083625209},{\"x\":264.2701885023649,\"y\":455.89722791087615},{\"x\":256.77371353242967,\"y\":134.39894037429644},{\"x\":655.9610056814817,\"y\":136.2681164646254}]', 1, 1, '2026-02-16 05:05:11', '2026-02-16 05:38:45'),
(4, 'chapel to louging room', '', 'Chapel', 'Lounging Room', '[{\"x\":558.5068310723234,\"y\":561.4018307292921},{\"x\":571.6256622697101,\"y\":438.0362087675813},{\"x\":571.6256622697101,\"y\":318.40893898652837},{\"x\":734.6739928658018,\"y\":314.67058680587047},{\"x\":738.4222303507694,\"y\":400.65268696100225}]', 1, 1, '2026-02-16 06:20:36', '2026-02-16 06:20:36');

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `midterm_grade` decimal(5,2) DEFAULT NULL,
  `final_grade` decimal(5,2) DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `room_number` varchar(50) NOT NULL,
  `building_id` int(11) NOT NULL,
  `floor` varchar(50) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `room_type` varchar(100) DEFAULT NULL,
  `accessibility_features` text DEFAULT NULL,
  `coordinates_x` decimal(10,6) DEFAULT NULL,
  `coordinates_y` decimal(10,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `room_number`, `building_id`, `floor`, `capacity`, `room_type`, `accessibility_features`, `coordinates_x`, `coordinates_y`) VALUES
(1, '101', 1, 'Ground Floor', 40, 'Lecture Room', 'Wheelchair accessible', NULL, NULL),
(2, '201', 1, '2nd Floor', 35, 'Computer Lab', 'Elevator access', NULL, NULL),
(3, '301', 2, '3rd Floor', 30, 'Science Lab', 'Wheelchair accessible, Elevator access', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `study_load_id` int(11) NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room` varchar(100) DEFAULT NULL,
  `building` varchar(100) DEFAULT NULL,
  `floor` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `study_loads`
--

CREATE TABLE `study_loads` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `status` enum('draft','finalized') DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `study_loads`
--

INSERT INTO `study_loads` (`id`, `student_id`, `subject_id`, `teacher_id`, `section`, `semester`, `school_year`, `status`, `created_at`) VALUES
(1, 30, 1, NULL, NULL, NULL, NULL, 'finalized', '2026-02-13 03:17:43');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `subject_code` varchar(50) NOT NULL,
  `subject_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `units` int(11) NOT NULL,
  `course` varchar(100) DEFAULT NULL,
  `year_level` varchar(20) DEFAULT NULL,
  `prerequisites` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `subject_code`, `subject_name`, `description`, `units`, `course`, `year_level`, `prerequisites`, `status`, `created_at`) VALUES
(1, 'CS101', 'Introduction to Computer Science', NULL, 3, 'Computer Science', '1st Year', NULL, 'active', '2026-02-13 01:56:18'),
(2, 'MATH101', 'College Algebra', NULL, 3, 'Computer Science', '1st Year', NULL, 'active', '2026-02-13 01:56:18'),
(3, 'ENG101', 'English Communication', NULL, 3, 'Computer Science', '1st Year', NULL, 'active', '2026-02-13 01:56:18'),
(4, 'CS201', 'Data Structures and Algorithms', NULL, 3, 'Computer Science', '2nd Year', NULL, 'active', '2026-02-13 01:56:18'),
(5, 'CS202', 'Object-Oriented Programming', NULL, 3, 'Computer Science', '2nd Year', NULL, 'active', '2026-02-13 01:56:18');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `description`, `updated_at`) VALUES
(1, 'registration_open', '0', 'Whether student registration is currently open', '2026-02-16 06:39:35'),
(2, 'current_semester', 'First Semester', 'Current active semester', '2026-02-13 01:56:18'),
(3, 'current_school_year', '2024-2025', 'Current school year', '2026-02-13 01:56:18'),
(4, 'school_name', 'Saint Cecilia College Cebu Inc.', 'Official school name', '2026-02-16 06:39:35');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_specialties`
--

CREATE TABLE `teacher_specialties` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `proficiency_level` enum('beginner','intermediate','advanced','expert') DEFAULT 'intermediate',
  `is_primary` tinyint(1) DEFAULT 0,
  `assigned_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `teacher_specialties`
--

INSERT INTO `teacher_specialties` (`id`, `teacher_id`, `subject_id`, `proficiency_level`, `is_primary`, `assigned_date`) VALUES
(1, 2, 5, 'expert', 0, '2026-02-13 03:54:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','teacher','registrar','admin') NOT NULL,
  `status` enum('pending','approved','rejected','active','inactive') DEFAULT 'pending',
  `deactivated_until` datetime DEFAULT NULL,
  `deactivation_reason` text DEFAULT NULL,
  `student_id` varchar(50) DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `year_level` varchar(20) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `office_location` varchar(255) DEFAULT NULL,
  `office_hours` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `status`, `deactivated_until`, `deactivation_reason`, `student_id`, `course`, `year_level`, `department`, `office_location`, `office_hours`, `profile_image`, `created_at`, `updated_at`) VALUES
(1, 'System Administrator', 'admin@school.edu', '$2y$10$7V2VovTslTG268Sl7HjFeOojYPfVJPCnkAovRJgUYGhdV0LN2OTJu', 'admin', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-13 01:56:18', '2026-02-13 02:48:52'),
(2, 'Teacher', 'teacher@gmail.com', '$2y$10$cMyN6NTMrDdApGmXwlRb2ecPtn8rxcsQ0KaoZnLuEmlkBF9L7LmcS', 'teacher', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-13 01:58:24', '2026-02-13 03:11:17'),
(30, 'student', 'Student@gmail.com', '$2y$10$UmzP9JilkDHvnp5DgNQ5x.BfS658pvNzF4f9IvvB5h/t2FxEarrzS', 'student', 'approved', NULL, NULL, '2024-00001', 'Computer Science', '1st Year', '', '', '', NULL, '2026-02-13 02:22:52', '2026-02-13 03:11:20'),
(56, 'Registrar', 'registrar@gmail.com', '$2y$10$cx9Pw8qkS2sD8/qq0WL7tOkQo0M.KP5Cb9Rztczfgvd/EBozDPNUm', 'registrar', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-13 03:11:59', '2026-02-13 03:11:59'),
(57, 'Student1', 'student1@gmail.com', '$2y$10$eBb.ACPUCggqBHWFE/U5n.RzIYZ/XEZ5u/0CPsJYBHfzNte3qOYsq', 'student', 'pending', NULL, NULL, '2024-0002', 'Information Technology', '2nd Year', NULL, NULL, NULL, NULL, '2026-02-16 06:40:11', '2026-02-16 06:41:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posted_by` (`posted_by`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `buildings`
--
ALTER TABLE `buildings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `building_code` (`building_code`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `department_code` (`department_code`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `floor_plan_routes`
--
ALTER TABLE `floor_plan_routes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_visible_routes` (`visible_to_students`),
  ADD KEY `idx_created_by` (`created_by`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `building_id` (`building_id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `study_load_id` (`study_load_id`);

--
-- Indexes for table `study_loads`
--
ALTER TABLE `study_loads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `teacher_specialties`
--
ALTER TABLE `teacher_specialties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_teacher_subject` (`teacher_id`,`subject_id`),
  ADD KEY `idx_teacher_id` (`teacher_id`),
  ADD KEY `idx_subject_id` (`subject_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `student_id` (`student_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `buildings`
--
ALTER TABLE `buildings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `floor_plan_routes`
--
ALTER TABLE `floor_plan_routes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `study_loads`
--
ALTER TABLE `study_loads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `teacher_specialties`
--
ALTER TABLE `teacher_specialties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`posted_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `floor_plan_routes`
--
ALTER TABLE `floor_plan_routes`
  ADD CONSTRAINT `floor_plan_routes_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`study_load_id`) REFERENCES `study_loads` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `study_loads`
--
ALTER TABLE `study_loads`
  ADD CONSTRAINT `study_loads_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `study_loads_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `study_loads_ibfk_3` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `teacher_specialties`
--
ALTER TABLE `teacher_specialties`
  ADD CONSTRAINT `teacher_specialties_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `teacher_specialties_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
