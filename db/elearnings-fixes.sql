-- Schema fixes for the bundled `db/elearnings.sql` dump.
--
-- The original dump was generated while several tables could not be read, so
-- this project is missing:
--   * company, feedbacks, logs and scores tables
--   * the courses.level and students.level columns used by the current code
--
-- Import this once, immediately after `db/elearnings.sql`:
--   mariadb -u elearnings -p elearnings < db/elearnings-fixes.sql

-- --------------------------------------------------------
-- Company (used by supervisors)
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `company` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO `company` (`id`, `name`) VALUES
(1, 'Harvoxx Tech Hub'),
(3, 'Agip'),
(4, 'Whyte Creative'),
(5, 'Code Flow');

-- --------------------------------------------------------
-- Feedback left by supervisors on student log entries
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `feedbacks` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `supervisor_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `log_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `feedback` text NOT NULL,
  `datetime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Student activity log entries
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `logs` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `activity` text NOT NULL,
  `attachment` text DEFAULT NULL,
  `datetime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Quiz scores
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `scores` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `lesson_id` int(11) NOT NULL,
  `score` int(11) NOT NULL,
  `total_question` int(11) NOT NULL,
  `datetime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `scores_student_id` (`student_id`),
  KEY `scores_lesson_id` (`lesson_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Level columns added to courses and students
-- --------------------------------------------------------

ALTER TABLE `courses`
  ADD COLUMN `level` varchar(10) NOT NULL DEFAULT '100' AFTER `unit`;

ALTER TABLE `students`
  ADD COLUMN `level` varchar(10) NOT NULL DEFAULT '100' AFTER `department_id`;

-- Keep the seeded demo data internally consistent (same level so the demo
-- student can see the seeded courses on the student courses page).
UPDATE `courses` SET `level` = '100' WHERE `level` = '';
UPDATE `students` SET `level` = '100' WHERE `level` = '';
