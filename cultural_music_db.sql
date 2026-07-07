-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql111.infinityfree.com
-- Generation Time: Jul 06, 2026 at 10:30 AM
-- Server version: 11.4.12-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_42117329_cultural_music_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `archive_tracks`
--

CREATE TABLE `archive_tracks` (
  `id` int(11) NOT NULL,
  `track_title` varchar(255) NOT NULL,
  `artist_name` varchar(255) NOT NULL,
  `region_category` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `audio_file` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `archive_tracks`
--

INSERT INTO `archive_tracks` (`id`, `track_title`, `artist_name`, `region_category`, `description`, `audio_file`) VALUES
(1, 'Kadongo Kamu Heritage Track', 'Vincent Muwonge', 'Central', 'Classic historical narrative storytelling song featuring local acoustic guitar backing.', 'kadongo_kamu.mp3'),
(2, 'Bakisimba Traditional Royal Dance', 'Buganda Cultural Troupe', 'Central', 'Traditional instrumental performance featuring local drum sets recorded live.', 'bakisimba_drums.mp3'),
(3, 'Embaire Big Log Xylophone', 'Busoga Heritage Ensemble', 'Eastern', 'Complex local polyrhythms played on a traditional 21-log instrument.', 'embaire_log.mp3'),
(4, 'Adungu Harp Solo String Recording', 'Okello Julius', 'Northern', 'Traditional arched harp composition showcasing deep northern dynamic tuning.', 'adungu_solo.mp3'),
(5, 'Enyana Pastoral Flute Performance', 'Kanyamunyu Joshua', 'Western', 'Historical oral poetry tracking pastoral movements across western hills.', 'endere_flute.mp3');

-- --------------------------------------------------------

--
-- Table structure for table `artists`
--

CREATE TABLE `artists` (
  `id` int(11) NOT NULL,
  `artist_name` varchar(255) NOT NULL,
  `phone_contact` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `contact_phone` varchar(20) NOT NULL,
  `region` varchar(50) NOT NULL,
  `traditional_style` varchar(100) DEFAULT NULL,
  `genre_style` varchar(100) NOT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artists`
--

INSERT INTO `artists` (`id`, `artist_name`, `phone_contact`, `password`, `contact_phone`, `region`, `traditional_style`, `genre_style`, `registration_date`) VALUES
(1, 'KISJ TROUPE', '', 'password123', '0756612323', 'Central', NULL, 'Bakasimbi', '2026-05-29 04:55:21'),
(2, 'kizito', '0759912348', 'password123', '', 'Central', 'Baakasimbi', '', '2026-05-29 05:09:45'),
(3, 'semuju', '0759912122', 'password123', '', 'Central', 'Baakasimbi', '', '2026-05-29 09:16:17'),
(4, 'maro', '0777910395', 'password123', '', 'Central', '0759912122', '', '2026-05-29 18:17:33'),
(5, 'fifi', '0750506929', 'password123', '', 'Eastern', 'Kadodi', '', '2026-05-29 18:23:34'),
(6, 'ARSENAL', 'O759912125', 'password123', '', 'Central', 'rUNYENGE', '', '2026-05-31 05:39:03'),
(7, 'brian', '0759912125', 'password123', '', 'Eastern', 'Kadoodi', '', '2026-06-01 14:19:26'),
(8, 'brian', '0759912122', 'password123', '', '', NULL, '', '2026-06-01 14:36:05'),
(9, 'kimberly', '0777910395', 'password123', '', '', NULL, '', '2026-06-01 14:36:50'),
(10, 'fifi', '0777910395', 'password123', '', '', NULL, '', '2026-06-01 14:37:36'),
(11, 'mika godwin', '0777910399', 'password123', '', '', NULL, '', '2026-06-01 14:43:58'),
(12, 'chad', '0759912121', 'password123', '', '', NULL, '', '2026-06-01 17:14:10'),
(13, 'chad', '0759912121', 'password123', '', '', NULL, '', '2026-06-01 17:19:06'),
(14, 'brian', ' 0701111111', 'password123', '', '', NULL, '', '2026-06-01 17:23:01'),
(15, 'Jonah Mutebi', '0777910398', 'password123', '', '', NULL, '', '2026-06-01 17:32:09');
-- --------------------------------------------------------

--
-- Table structure for table `artists_profile`
--

CREATE TABLE `artists_profile` (
  `artist_id` int(11) NOT NULL,
  `stage_name` varchar(100) DEFAULT NULL,
  `legal_name` varchar(100) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `banner_image` varchar(255) DEFAULT NULL,
  `social_links` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `artist_tracks`
--

CREATE TABLE `artist_tracks` (
  `id` int(11) NOT NULL,
  `artist_phone` varchar(50) NOT NULL,
  `song_title` varchar(100) NOT NULL,
  `status` enum('Pending','Active','Disapproved') DEFAULT 'Pending',
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist_tracks`
--

INSERT INTO `artist_tracks` (`id`, `artist_phone`, `song_title`, `status`, `uploaded_at`) VALUES
(4, '0777910398', 'kadod clssic', 'Active', '2026-06-06 06:00:11'),
(7, '0777910395', 'EMBAIRE', 'Active', '2026-06-07 15:35:26'),
(8, '0759912234', 'bakasimbi', 'Active', '2026-06-13 11:44:20');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `action_performed` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `song_id` int(11) NOT NULL,
  `listener_id` int(11) NOT NULL,
  `comment_text` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `artist_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contributors`
--

CREATE TABLE `contributors` (
  `user_id` varchar(20) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `account_type` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `folk_melodies`
--

CREATE TABLE `folk_melodies` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `tribe_culture` varchar(50) NOT NULL,
  `ritual_context` varchar(100) NOT NULL,
  `physical_location` varchar(100) DEFAULT 'Uganda Museum',
  `copyright_status` enum('Public Domain','Community Owned','Restricted Clan Ownership') DEFAULT 'Public Domain',
  `managed_by` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `folk_melodies`
--

INSERT INTO `folk_melodies` (`id`, `title`, `tribe_culture`, `ritual_context`, `physical_location`, `copyright_status`, `managed_by`) VALUES
(1, 'Bakisimba Royal Folk Beat', 'Baganda', 'Royal Court Celebration', 'Uganda Museum Vault', 'Community Owned', 'custodian_ug'),
(2, 'Embaire Xylophone Suite', 'Basoga', 'Harvest Ritual Execution', 'Busoga Cultural Site', 'Public Domain', 'admin_east'),
(3, 'Runyege Courtship Rhythm', 'Banyoro', 'Wedding Matchmaking', 'Hoima Palace', 'Restricted Clan Ownership', 'custodian_ug');

-- --------------------------------------------------------

--
-- Table structure for table `instruments`
--

CREATE TABLE `instruments` (
  `id` int(11) NOT NULL,
  `instrument_name` varchar(255) NOT NULL,
  `local_name` varchar(255) NOT NULL,
  `region` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `classification` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instruments`
--

INSERT INTO `instruments` (`id`, `instrument_name`, `local_name`, `region`, `description`, `classification`) VALUES
(1, 'Arched Harp', 'Adungu', 'Northern', '', 'Chordophone (Stringed Instrument)'),
(2, 'Log Xylophone', 'Embaire', 'Eastern', '', 'Idiophone (Percussion Instrument)'),
(3, 'Royal Drum Set', 'Entenga', 'Central', '', 'Membranophone (Skin Drum Instrument)'),
(4, 'Traditional Flute', 'Endere', 'Western', '', 'Aerophone (Wind Instrument)');

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `id` int(11) NOT NULL,
  `song_id` int(11) NOT NULL,
  `listener_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listeners`
--

CREATE TABLE `listeners` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `passkey` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `listeners`
--

INSERT INTO `listeners` (`id`, `full_name`, `phone`, `passkey`, `created_at`) VALUES
(1, 'Kizito Jackson', '0759912122', '$2y$10$mwRWfr.BSdws/l9sYZoW9.hIzqN07fGmjS3ycvvqo25GwnxJnNeBW', '2026-06-04 01:50:09'),
(3, 'maro samye', '0777910395', '$2y$10$tbT8fW/ey4mPnuzv06AAJO/Z7LOZZfyeByWOkcl.vot9YoCvoMe06', '2026-06-04 02:02:21'),
(4, 'bab fifi', '0777910397', '$2y$10$T/u68o1jSuwtk.bXf4fK4eDCgsKDS0aZ/0U02k8ohRTzXgt10Vj46', '2026-06-05 15:06:11'),
(5, 'Babu fifi', '0777910399', '$2y$10$/yB3NEzbYxBqqIFkLkGnaOrTM6lDWiHEU.1cm.4oVqgUMFcnD7vDa', '2026-06-07 14:56:25'),
(6, 'Baburwanirwa Phionah', '0777910394', '$2y$10$5wde5fzGY.92Th0y24k0xe1tHojJtQAKy5cYkrl/3AfzGefHc2EF.', '2026-06-07 19:34:30'),
(8, 'Kizito Jackson', '0777910393', '$2y$10$PzcxJunl1ew0IjiOJmyFleACDWn86HbF0T.KpYbxgyvdABvLDxZcu', '2026-06-07 20:15:30'),
(9, 'mutebi jonah', '0777910344', '$2y$10$3koeODDmIRkqr5ebUC2EaebDeeiMDxOZGxlAA2Ja7txfNhhWavyYy', '2026-06-11 09:36:35'),
(10, 'Kenneth Kabuye', '0708227958', '$2y$10$BVWN9Mgrm5Xg4o7.N/odn.S9XB7EhGFiKMHAPEhA6RovZi0L2kXG.', '2026-06-11 13:45:31'),
(11, 'Muwanguzi ', '+256758806979', '$2y$10$EH4G3r.AMXHdQ7zKQaoyku.dur2DSev3we/Agq1HK6LzhMbhGHKqi', '2026-06-11 14:17:26'),
(12, 'mutebi jack', '0759912228', '$2y$10$mMPqNdaYW5fTJi44UUzIS.tKGM9iSmGH5zyaTUNzJ407LoQGy3WzW', '2026-06-12 07:02:00'),
(13, 'mutebi jack', '0759912278', '$2y$10$djKJo4QlN4w3yRTni7RMTe1MNf8btG2klfjpAqgI0ET7Y5DzNQLo2', '2026-06-12 07:09:32'),
(14, 'mutebi jackson', '0777910363', '$2y$10$Gd7CZv3wkOSqKDdh4LoI1.dklcb3ww2Qcfx3I1/23TgZ4gQLZnYUC', '2026-06-12 07:32:47'),
(15, 'jona kawesi', '0777910698', '$2y$10$Hh2TwX5XWFBo5XRIbdWe/Ol9o/Al2.KkqTm9gbKGIj9tVoFmnOOyi', '2026-06-12 11:23:43'),
(16, 'mutebi jack', '0759912287', '$2y$10$pqmqXwz.cwGgZklS7gYEj.ufKfUDp8Ipo.TE9FVv53gMSUcUVH88S', '2026-06-13 11:48:40');

-- --------------------------------------------------------

--
-- Table structure for table `monetization_ledger`
--

CREATE TABLE `monetization_ledger` (
  `ledger_id` int(11) NOT NULL,
  `track_id` int(11) NOT NULL,
  `payout_rate_stream` decimal(10,2) DEFAULT 10.00,
  `payout_rate_download` decimal(10,2) DEFAULT 50.00,
  `accumulated_stream_earnings` decimal(15,2) DEFAULT 0.00,
  `accumulated_download_earnings` decimal(15,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `music_catalog`
--

CREATE TABLE `music_catalog` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `isrc_code` varchar(50) DEFAULT NULL,
  `upload_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `artist_id` int(11) DEFAULT NULL,
  `songwriters` varchar(255) DEFAULT NULL,
  `lyrics` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `my_collection`
--

CREATE TABLE `my_collection` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `content_id` int(11) DEFAULT NULL,
  `content_type` enum('music','story') DEFAULT NULL,
  `saved_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `artist_username` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_read` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payouts`
--

CREATE TABLE `payouts` (
  `id` int(11) NOT NULL,
  `artist_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regional_domains`
--

CREATE TABLE `regional_domains` (
  `domain_id` int(11) NOT NULL,
  `domain_name` varchar(100) NOT NULL,
  `region_location` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(11) NOT NULL,
  `option_name` varchar(50) NOT NULL,
  `option_value` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `option_name`, `option_value`) VALUES
(1, 'site_name', 'UG-Cultural Archive'),
(2, 'maintenance_mode', '0'),
(3, 'min_withdrawal', '10000'),
(4, 'max_file_size_mb', '20'),
(5, 'allowed_file_types', '.mp3,.wav'),
(6, 'profanity_filter', 'on');

-- --------------------------------------------------------

--
-- Table structure for table `songs`
--

CREATE TABLE `songs` (
  `id` int(11) NOT NULL,
  `artist_name` varchar(100) NOT NULL,
  `track_title` varchar(100) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `views` int(11) DEFAULT 15,
  `earnings` int(11) DEFAULT 2000,
  `downloads` int(11) DEFAULT 10,
  `status` varchar(20) DEFAULT 'Pending',
  `artist_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `songs`
--

INSERT INTO `songs` (`id`, `artist_name`, `track_title`, `file_path`, `views`, `earnings`, `downloads`, `status`, `artist_id`) VALUES
(2, 'kis', 'royal horn', 'uploads/test_track.mp3', 15, 2000, 10, 'Disapproved', 0);

-- --------------------------------------------------------

--
-- Table structure for table `stories`
--

CREATE TABLE `stories` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `elder_name` varchar(255) DEFAULT NULL,
  `audio_path` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `submissions_queue`
--

CREATE TABLE `submissions_queue` (
  `tracking_id` varchar(20) NOT NULL,
  `song_title` varchar(255) NOT NULL,
  `contributor` varchar(100) NOT NULL,
  `region` varchar(100) NOT NULL,
  `added_date` varchar(50) NOT NULL,
  `audio_file` varchar(255) NOT NULL,
  `instruments` varchar(255) NOT NULL,
  `context` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `option_name` varchar(100) NOT NULL,
  `option_value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `option_name`, `option_value`) VALUES
(1, 'maintenance_mode', '0'),
(2, 'site_name', 'UG-Cultural Music Archive');

-- --------------------------------------------------------

--
-- Table structure for table `tracks`
--

CREATE TABLE `tracks` (
  `id` int(11) NOT NULL,
  `artist_id` int(11) NOT NULL,
  `track_title` varchar(150) NOT NULL,
  `region` varchar(50) NOT NULL,
  `instrument_category` varchar(50) NOT NULL,
  `audio_file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `track_metrics`
--

CREATE TABLE `track_metrics` (
  `metric_id` int(11) NOT NULL,
  `track_id` int(11) NOT NULL,
  `troupe_id` int(11) NOT NULL,
  `domain_id` int(11) NOT NULL,
  `unique_listeners` int(11) DEFAULT 0,
  `total_views` int(11) DEFAULT 0,
  `total_downloads` int(11) DEFAULT 0,
  `total_streams` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','artist','listener') DEFAULT 'listener',
  `mfa_status` enum('Enabled','Disabled') DEFAULT 'Enabled',
  `last_login` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `artist_name` varchar(100) DEFAULT 'Traditional Artist'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `mfa_status`, `last_login`, `artist_name`) VALUES
(1, 'super_admin', 'password123', '', 'Enabled', '2026-06-01 11:25:57', 'Traditional Artist'),
(9, '0777910397', 'password123', '', 'Enabled', '2026-06-04 13:29:41', 'kiewel Kazibwe'),
(11, '0777910395', 'password123', '', 'Enabled', '2026-06-05 09:57:46', 'MARO'),
(12, '0777910367', 'password123', '', 'Enabled', '2026-06-08 06:22:55', 'MARO jacks'),
(18, '0759912567', 'password123', '', 'Enabled', '2026-06-12 09:39:44', 'mutebi cyrus'),
(19, '0759912234', 'password123', '', 'Enabled', '2026-06-13 11:42:54', 'kizito maro');
--
-- Indexes for dumped tables
--

--
-- Indexes for table `archive_tracks`
--
ALTER TABLE `archive_tracks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `artists`
--
ALTER TABLE `artists`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `artist_tracks`
--
ALTER TABLE `artist_tracks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contributors`
--
ALTER TABLE `contributors`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `folk_melodies`
--
ALTER TABLE `folk_melodies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `instruments`
--
ALTER TABLE `instruments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listeners`
--
ALTER TABLE `listeners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `monetization_ledger`
--
ALTER TABLE `monetization_ledger`
  ADD PRIMARY KEY (`ledger_id`);

--
-- Indexes for table `music_catalog`
--
ALTER TABLE `music_catalog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `my_collection`
--
ALTER TABLE `my_collection`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_save` (`user_id`,`content_id`,`content_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payouts`
--
ALTER TABLE `payouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `artist_id` (`artist_id`);

--
-- Indexes for table `regional_domains`
--
ALTER TABLE `regional_domains`
  ADD PRIMARY KEY (`domain_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `songs`
--
ALTER TABLE `songs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `submissions_queue`
--
ALTER TABLE `submissions_queue`
  ADD PRIMARY KEY (`tracking_id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tracks`
--
ALTER TABLE `tracks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `artist_id` (`artist_id`);

--
-- Indexes for table `track_metrics`
--
ALTER TABLE `track_metrics`
  ADD PRIMARY KEY (`metric_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `archive_tracks`
--
ALTER TABLE `archive_tracks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `artists`
--
ALTER TABLE `artists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `artists_profile`
--
ALTER TABLE `artists_profile`
  MODIFY `artist_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `artist_tracks`
--
ALTER TABLE `artist_tracks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `folk_melodies`
--
ALTER TABLE `folk_melodies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `instruments`
--
ALTER TABLE `instruments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listeners`
--
ALTER TABLE `listeners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `monetization_ledger`
--
ALTER TABLE `monetization_ledger`
  MODIFY `ledger_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `music_catalog`
--
ALTER TABLE `music_catalog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `my_collection`
--
ALTER TABLE `my_collection`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payouts`
--
ALTER TABLE `payouts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `regional_domains`
--
ALTER TABLE `regional_domains`
  MODIFY `domain_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `songs`
--
ALTER TABLE `songs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stories`
--
ALTER TABLE `stories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tracks`
--
ALTER TABLE `tracks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `track_metrics`
--
ALTER TABLE `track_metrics`
  MODIFY `metric_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `my_collection`
--
ALTER TABLE `my_collection`
  ADD CONSTRAINT `my_collection_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `payouts`
--
ALTER TABLE `payouts`
  ADD CONSTRAINT `payouts_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artists_profile` (`artist_id`);

--
-- Constraints for table `tracks`
--
ALTER TABLE `tracks`
  ADD CONSTRAINT `tracks_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artists` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
