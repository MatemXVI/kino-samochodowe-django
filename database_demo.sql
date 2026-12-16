-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Wrz 03, 2025 at 03:43 PM
-- Wersja serwera: 10.4.28-MariaDB
-- Wersja PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kino_samochodowe`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `films`
--

CREATE TABLE `films` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `director` varchar(255) DEFAULT NULL,
  `cast` varchar(255) DEFAULT NULL,
  `screenplay` varchar(255) DEFAULT NULL,
  `genre` varchar(255) DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `production_year` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `poster_filename` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `editor_id` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `films`
--

INSERT INTO `films` (`id`, `title`, `director`, `cast`, `screenplay`, `genre`, `duration`, `country`, `production_year`, `description`, `poster_filename`, `user_id`, `created_at`, `editor_id`, `updated_at`) VALUES
(1, 'John Wick 4 / napisy', 'Chad Stahelski', 'Keanu Reeves, Donnie Yen, Bill Skarsgård, SkarsIan McShane', 'Shay Hatten, Michael Finch', 'Thriller, Akcja', 169, 'USA', 2022, 'John Wick odkrywa sposób na pokonanie Gildii Zabójców. Zanim jednak odzyska wolność, będzie musiał stawić czoła nowemu wrogowi i jego sojusznikom, z którymi stoczy walki na kilku kontynentach.', '8061066.3.jpg', 1, '2025-09-03 08:02:37', 1, '2025-09-03 08:05:13'),
(2, 'DUNGEONS & DRAGONS. Złodziejski honor / dubbing', 'John Francis Daley, Jonathan Goldstein', 'Rege-Jean Page, Michelle Rodriguez, Chris Pine', 'John Francis Daley, Jonathan Goldstein, Michael Gilio', 'Akcja, Fantasy, Przygodowy', 134, 'USA/Kanada', 2023, '„Dungeons & Dragons: Złodziejski Honor” przenosi bogaty świat i zabawnego ducha legendarnej gry na duży ekran w pełnej akcji przygodzie.', '8056026.3.jpg', 1, '2025-09-03 11:02:40', 1, '2025-09-03 12:23:31'),
(3, 'AVATAR: Istota wody', 'James Cameron', 'Zoe Saldana, Sam Worthington, Vin Diesel, Kate Winslet', 'James Cameron, Rick Jaffa', 'Sci-fi', 192, 'USA', 2022, 'Pandorę znów napada wroga korporacja w poszukiwaniu cennych minerałów. Jack i Neytiri wraz z rodziną zmuszeni są opuścić wioskę i szukać pomocy u innych plemion zamieszkujących planetę.', '8047434.3.jpg', 1, '2025-09-03 11:03:57', 1, '2025-09-03 12:23:58'),
(4, 'NIEBEZPIECZNI DŻENTELMENI', 'Maciej Kawalski', 'Tomasz Kot, Marcin Dorociński, Andrzej Seweryn, Wojciech Mecwaldowski', 'Maciej Kawalski', 'Komedia kryminalna', 107, 'Polska', 2022, 'Zakopane, 1914. Czterech artystów budzi się po szalonej, narkotycznej imprezie nie dość, że zamieszani w rewolucyjną intrygę, to jeszcze z trupem na kanapie.', '8045254.3.jpg', 1, '2025-09-03 11:05:11', 1, '2025-09-03 11:55:54'),
(5, 'MASZ CI LOS!', 'Mateusz Głowacki', 'Izabela Kuna, Piotr Głowacki, Sonia Bohosiewicz', 'Mateusz Głowacki', 'Komedia', 86, 'Polska', 2022, 'Rodzina przyjeżdża na pogrzeb ukochanego dziadka. Podczas stypy okazuje się, że w loterii padły właśnie numery, którymi grał przez całe życie, a zwycięski kupon… został pochowany wraz z nim.', '8049306.3.jpg', 1, '2025-09-03 11:06:13', 1, '2025-09-03 12:01:05'),
(6, 'Biuro Detektywistyczne LASSEGO i MAI. Tajemnica Skorpiona', 'Tina Mackic', 'Christoffer Alehed, Hannah Alem-Davidson, Elliot Bosvik', 'Henrik Engstrom, Mattias Grosin', 'Przygodowy/Familijny/Kryminał', 88, 'Szwecja', 2022, 'Miasteczko Valleby za kilka dni obchodzi 500. urodziny! Świętowanie może jednak przerwać złodziej, którego znakiem rozpoznawczym jest... skorpion. Czy młodzi detektywi, Lasse i Maja, wpadną na jego trop i uratują imprezę?', 'biuro-detektywistyczne-tajemnica-skorpiona-plakat-online-cut_0b4a92788d.jpg', 1, '2025-09-03 11:07:35', 1, '2025-09-03 12:03:55'),
(7, 'PUKAJĄC DO DRZWI', 'M. Night Shyamalan', 'Jonathan Groff, Dave Bautista, Rupert Grint', 'M. Night Shyamalan', 'Horror', 100, 'USA', 2022, 'Siedmioletnia Wen spędza wakacje z dwoma ojcami w domku na odludziu. Podczas łapania koników podchodzi do niej nieznajomy, wyjaśniajac, że potrzebuje ich pomocy, by ocalić świat.', '8050969.3.jpg', 1, '2025-09-03 11:08:40', 1, '2025-09-03 12:04:23'),
(8, 'Green Book', 'Peter Farrelli', 'Viggo Mortensen, Mahershala Ali', 'Brian Hayes Currie, Peter Farrelly', 'Dramat, Komedia', 130, 'USA', 2018, 'OBSYPANA NAGRODAMI PRAWDZIWA HISTORIA NIEPRAWDOPODOBNEJ PRZYJAŹNI!', NULL, 1, '2025-09-03 11:09:50', NULL, '2025-09-03 11:09:50');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `film_images`
--

CREATE TABLE `film_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_filename` varchar(255) NOT NULL,
  `film_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `film_images`
--

INSERT INTO `film_images` (`id`, `image_filename`, `film_id`, `created_at`, `updated_at`) VALUES
(1, '000GXJQ2B3G1U6B1-C122.jpg', 1, '2025-09-03 08:05:27', '2025-09-03 08:05:27'),
(2, 'John-wick-4.jpg', 1, '2025-09-03 08:05:34', '2025-09-03 08:05:34'),
(3, 'pap_20230320_22H.jpg', 1, '2025-09-03 08:05:40', '2025-09-03 08:05:40'),
(7, '63396.4.jpg', 3, '2025-09-03 11:41:57', '2025-09-03 11:41:57'),
(8, 'a4c70f4b867c55e7.jpg', 3, '2025-09-03 11:41:57', '2025-09-03 11:41:57'),
(15, 'avatar-istota-wody_2.jpg', 3, '2025-09-03 11:55:25', '2025-09-03 11:55:25');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2025_09_02_202206_create_cache_locks_table', 1),
(2, '2025_09_02_202206_create_cache_table', 1),
(3, '2025_09_02_202206_create_failed_jobs_table', 1),
(4, '2025_09_02_202206_create_film_images_table', 1),
(5, '2025_09_02_202206_create_films_table', 1),
(6, '2025_09_02_202206_create_job_batches_table', 1),
(7, '2025_09_02_202206_create_jobs_table', 1),
(8, '2025_09_02_202206_create_password_reset_tokens_table', 1),
(9, '2025_09_02_202206_create_screening_images_table', 1),
(10, '2025_09_02_202206_create_screenings_table', 1),
(11, '2025_09_02_202206_create_sessions_table', 1),
(12, '2025_09_02_202206_create_tickets_table', 1),
(13, '2025_09_02_202206_create_users_table', 1),
(14, '2025_09_02_202206_create_venue_images_table', 1),
(15, '2025_09_02_202206_create_venues_table', 1),
(16, '2025_09_02_202209_add_foreign_keys_to_film_images_table', 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `screenings`
--

CREATE TABLE `screenings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `hour` time NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `film_id` bigint(20) UNSIGNED DEFAULT NULL,
  `venue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `poster_filename` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `editor_id` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenings`
--

INSERT INTO `screenings` (`id`, `name`, `date`, `hour`, `price`, `film_id`, `venue_id`, `poster_filename`, `user_id`, `created_at`, `editor_id`, `updated_at`) VALUES
(1, 'Wakacje z kinem', '2025-09-06', '16:00:00', 7.00, 1, 1, 'kino-samochodowe-1.jpg', 1, '2025-09-03 08:03:50', NULL, '2025-09-03 08:37:18'),
(2, 'Kino wakacyjne', '2025-09-05', '18:00:00', 6.00, 2, 2, 'kino_samochodowe_654e7224f91d84e3ed58c8f77077619c31f810bd.png', 1, '2025-09-03 12:20:37', NULL, '2025-09-03 12:27:30'),
(3, 'Lato z kinem', '2025-09-05', '17:20:00', 8.00, 3, 3, 'kino_samochodowe_654e7224f91d84e3ed58c8f77077619c31f810bd.png', 1, '2025-09-03 12:21:17', NULL, '2025-09-03 12:29:20'),
(4, 'Lato z kinem', '2025-09-06', '18:00:00', 10.00, 3, 5, 'kino-samochodowe-1.jpg', 1, '2025-09-03 12:21:40', NULL, '2025-09-03 12:28:50'),
(5, 'Seans z samochodami', '2025-09-07', '14:20:00', 8.00, 4, 1, 'kino-samochodowe-krynice-2021-plakat-jpg-1627904594.jpg', 1, '2025-09-03 12:22:08', NULL, '2025-09-03 12:27:55');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `screening_images`
--

CREATE TABLE `screening_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_filename` varchar(255) NOT NULL,
  `screening_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('DKKCIn8TkjVTsiONtev5kAz76of7n8JF4nHEK4jt', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM3VpckhLTDB0TkNhaTc2TXpOMDdVNjl2MnIzelNlYnRrZUEzemhlOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zY3JlZW5pbmdzLzUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1756904614),
('zjjUKFXqqWIbeO1uuF9w7VR0jj6klUjEwppWgMrB', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiU0ZzS2FWNUFEMUxnU2FqTGtxZjNKWHU2NTB4SUVIM05sa1BXWW51biI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hZG1pbi9hZG1pbmlzdHJhdG9ycy9jcmVhdGUiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1756897827);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `parking_spot_number` int(11) DEFAULT NULL,
  `screening_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `created_at`, `parking_spot_number`, `screening_id`, `user_id`) VALUES
(1, '2025-09-03 12:53:21', 1, 1, 4),
(2, NULL, 2, 1, NULL),
(3, NULL, 3, 1, NULL),
(4, NULL, 4, 1, NULL),
(5, NULL, 5, 1, NULL),
(6, NULL, 6, 1, NULL),
(7, NULL, 7, 1, NULL),
(8, '2025-09-03 12:53:42', 8, 1, 4),
(9, NULL, 9, 1, NULL),
(10, NULL, 10, 1, NULL),
(11, NULL, 11, 1, NULL),
(12, NULL, 12, 1, NULL),
(13, NULL, 13, 1, NULL),
(14, NULL, 14, 1, NULL),
(15, NULL, 15, 1, NULL),
(16, NULL, 16, 1, NULL),
(17, NULL, 17, 1, NULL),
(18, NULL, 18, 1, NULL),
(19, NULL, 19, 1, NULL),
(20, NULL, 20, 1, NULL),
(21, NULL, 21, 1, NULL),
(22, NULL, 22, 1, NULL),
(23, NULL, 23, 1, NULL),
(24, NULL, 24, 1, NULL),
(25, NULL, 25, 1, NULL),
(26, NULL, 26, 1, NULL),
(27, NULL, 27, 1, NULL),
(28, NULL, 28, 1, NULL),
(29, NULL, 29, 1, NULL),
(30, NULL, 30, 1, NULL),
(31, NULL, 31, 1, NULL),
(32, NULL, 32, 1, NULL),
(33, NULL, 33, 1, NULL),
(34, NULL, 34, 1, NULL),
(35, '2025-09-03 12:55:52', 35, 1, 2),
(36, NULL, 36, 1, NULL),
(37, NULL, 37, 1, NULL),
(38, NULL, 38, 1, NULL),
(39, NULL, 39, 1, NULL),
(40, NULL, 40, 1, NULL),
(41, NULL, 41, 1, NULL),
(42, NULL, 42, 1, NULL),
(43, NULL, 43, 1, NULL),
(44, NULL, 44, 1, NULL),
(45, NULL, 45, 1, NULL),
(46, NULL, 46, 1, NULL),
(47, NULL, 47, 1, NULL),
(48, NULL, 48, 1, NULL),
(49, NULL, 49, 1, NULL),
(50, NULL, 50, 1, NULL),
(51, NULL, 51, 1, NULL),
(52, NULL, 52, 1, NULL),
(53, NULL, 53, 1, NULL),
(54, NULL, 54, 1, NULL),
(55, NULL, 55, 1, NULL),
(56, NULL, 56, 1, NULL),
(57, NULL, 57, 1, NULL),
(58, NULL, 58, 1, NULL),
(59, NULL, 59, 1, NULL),
(60, NULL, 60, 1, NULL),
(61, NULL, 61, 1, NULL),
(62, NULL, 62, 1, NULL),
(63, NULL, 63, 1, NULL),
(64, NULL, 64, 1, NULL),
(65, NULL, 65, 1, NULL),
(66, NULL, 66, 1, NULL),
(67, NULL, 67, 1, NULL),
(68, NULL, 68, 1, NULL),
(69, NULL, 69, 1, NULL),
(70, NULL, 70, 1, NULL),
(71, NULL, 71, 1, NULL),
(72, NULL, 72, 1, NULL),
(73, NULL, 73, 1, NULL),
(74, NULL, 74, 1, NULL),
(75, NULL, 75, 1, NULL),
(76, NULL, 76, 1, NULL),
(77, NULL, 77, 1, NULL),
(78, NULL, 78, 1, NULL),
(79, NULL, 79, 1, NULL),
(80, NULL, 80, 1, NULL),
(81, NULL, 1, 2, NULL),
(82, NULL, 2, 2, NULL),
(83, NULL, 3, 2, NULL),
(84, NULL, 4, 2, NULL),
(85, NULL, 5, 2, NULL),
(86, NULL, 6, 2, NULL),
(87, NULL, 7, 2, NULL),
(88, NULL, 8, 2, NULL),
(89, NULL, 9, 2, NULL),
(90, NULL, 10, 2, NULL),
(91, NULL, 11, 2, NULL),
(92, NULL, 12, 2, NULL),
(93, NULL, 13, 2, NULL),
(94, '2025-09-03 12:57:53', 14, 2, 2),
(95, NULL, 15, 2, NULL),
(96, NULL, 16, 2, NULL),
(97, NULL, 17, 2, NULL),
(98, NULL, 18, 2, NULL),
(99, NULL, 19, 2, NULL),
(100, NULL, 20, 2, NULL),
(101, NULL, 21, 2, NULL),
(102, NULL, 22, 2, NULL),
(103, NULL, 23, 2, NULL),
(104, NULL, 24, 2, NULL),
(105, NULL, 25, 2, NULL),
(106, NULL, 26, 2, NULL),
(107, NULL, 27, 2, NULL),
(108, NULL, 28, 2, NULL),
(109, NULL, 29, 2, NULL),
(110, NULL, 30, 2, NULL),
(111, NULL, 31, 2, NULL),
(112, NULL, 32, 2, NULL),
(113, NULL, 33, 2, NULL),
(114, NULL, 34, 2, NULL),
(115, NULL, 35, 2, NULL),
(116, NULL, 1, 3, NULL),
(117, NULL, 2, 3, NULL),
(118, NULL, 3, 3, NULL),
(119, NULL, 4, 3, NULL),
(120, NULL, 5, 3, NULL),
(121, NULL, 6, 3, NULL),
(122, NULL, 7, 3, NULL),
(123, NULL, 8, 3, NULL),
(124, NULL, 9, 3, NULL),
(125, NULL, 10, 3, NULL),
(126, NULL, 11, 3, NULL),
(127, NULL, 12, 3, NULL),
(128, NULL, 13, 3, NULL),
(129, NULL, 14, 3, NULL),
(130, NULL, 15, 3, NULL),
(131, NULL, 16, 3, NULL),
(132, NULL, 17, 3, NULL),
(133, NULL, 18, 3, NULL),
(134, NULL, 19, 3, NULL),
(135, NULL, 20, 3, NULL),
(136, NULL, 21, 3, NULL),
(137, NULL, 22, 3, NULL),
(138, NULL, 23, 3, NULL),
(139, NULL, 24, 3, NULL),
(140, NULL, 25, 3, NULL),
(141, NULL, 26, 3, NULL),
(142, NULL, 27, 3, NULL),
(143, NULL, 28, 3, NULL),
(144, NULL, 29, 3, NULL),
(145, NULL, 30, 3, NULL),
(146, NULL, 31, 3, NULL),
(147, NULL, 32, 3, NULL),
(148, NULL, 33, 3, NULL),
(149, NULL, 34, 3, NULL),
(150, NULL, 35, 3, NULL),
(151, NULL, 1, 4, NULL),
(152, NULL, 2, 4, NULL),
(153, NULL, 3, 4, NULL),
(154, NULL, 4, 4, NULL),
(155, NULL, 5, 4, NULL),
(156, NULL, 6, 4, NULL),
(157, NULL, 7, 4, NULL),
(158, NULL, 8, 4, NULL),
(159, NULL, 9, 4, NULL),
(160, NULL, 10, 4, NULL),
(161, NULL, 11, 4, NULL),
(162, NULL, 12, 4, NULL),
(163, NULL, 13, 4, NULL),
(164, NULL, 14, 4, NULL),
(165, NULL, 15, 4, NULL),
(166, NULL, 1, 5, NULL),
(167, NULL, 2, 5, NULL),
(168, NULL, 3, 5, NULL),
(169, NULL, 4, 5, NULL),
(170, NULL, 5, 5, NULL),
(171, NULL, 6, 5, NULL),
(172, NULL, 7, 5, NULL),
(173, NULL, 8, 5, NULL),
(174, NULL, 9, 5, NULL),
(175, NULL, 10, 5, NULL),
(176, NULL, 11, 5, NULL),
(177, NULL, 12, 5, NULL),
(178, NULL, 13, 5, NULL),
(179, NULL, 14, 5, NULL),
(180, NULL, 15, 5, NULL),
(181, NULL, 16, 5, NULL),
(182, NULL, 17, 5, NULL),
(183, NULL, 18, 5, NULL),
(184, NULL, 19, 5, NULL),
(185, NULL, 20, 5, NULL),
(186, NULL, 21, 5, NULL),
(187, NULL, 22, 5, NULL),
(188, NULL, 23, 5, NULL),
(189, NULL, 24, 5, NULL),
(190, NULL, 25, 5, NULL),
(191, NULL, 26, 5, NULL),
(192, NULL, 27, 5, NULL),
(193, NULL, 28, 5, NULL),
(194, NULL, 29, 5, NULL),
(195, NULL, 30, 5, NULL),
(196, NULL, 31, 5, NULL),
(197, NULL, 32, 5, NULL),
(198, NULL, 33, 5, NULL),
(199, NULL, 34, 5, NULL),
(200, NULL, 35, 5, NULL),
(201, NULL, 36, 5, NULL),
(202, NULL, 37, 5, NULL),
(203, NULL, 38, 5, NULL),
(204, NULL, 39, 5, NULL),
(205, NULL, 40, 5, NULL),
(206, NULL, 41, 5, NULL),
(207, NULL, 42, 5, NULL),
(208, NULL, 43, 5, NULL),
(209, NULL, 44, 5, NULL),
(210, NULL, 45, 5, NULL),
(211, NULL, 46, 5, NULL),
(212, NULL, 47, 5, NULL),
(213, NULL, 48, 5, NULL),
(214, NULL, 49, 5, NULL),
(215, NULL, 50, 5, NULL),
(216, NULL, 51, 5, NULL),
(217, NULL, 52, 5, NULL),
(218, NULL, 53, 5, NULL),
(219, NULL, 54, 5, NULL),
(220, NULL, 55, 5, NULL),
(221, NULL, 56, 5, NULL),
(222, NULL, 57, 5, NULL),
(223, NULL, 58, 5, NULL),
(224, NULL, 59, 5, NULL),
(225, NULL, 60, 5, NULL),
(226, NULL, 61, 5, NULL),
(227, NULL, 62, 5, NULL),
(228, NULL, 63, 5, NULL),
(229, NULL, 64, 5, NULL),
(230, NULL, 65, 5, NULL),
(231, NULL, 66, 5, NULL),
(232, NULL, 67, 5, NULL),
(233, NULL, 68, 5, NULL),
(234, NULL, 69, 5, NULL),
(235, NULL, 70, 5, NULL),
(236, NULL, 71, 5, NULL),
(237, NULL, 72, 5, NULL),
(238, NULL, 73, 5, NULL),
(239, NULL, 74, 5, NULL),
(240, NULL, 75, 5, NULL),
(241, NULL, 76, 5, NULL),
(242, NULL, 77, 5, NULL),
(243, NULL, 78, 5, NULL),
(244, NULL, 79, 5, NULL),
(245, NULL, 80, 5, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `login` varchar(25) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `role` enum('superadmin','admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `age`, `email`, `email_verified_at`, `login`, `password`, `remember_token`, `phone_number`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Root Root', 26, 'root@root.com', NULL, 'root', '$2y$12$S9QXtMaUPv8mTeUt35g7.eSisIMUuS89Xnf5.PVML/JJNeykaKBaq', NULL, NULL, 'superadmin', '2025-09-02 20:19:26', '2025-09-03 13:42:09'),
(2, 'Test User', NULL, 'test@example.com', '2025-09-02 20:19:26', 'testUser', '$2y$12$q9.6Yjmol0Db21pKh5r9geW7Rs0ITc/tqFvubD8.ymnF.oIKXvKFu', 'OHkTprQ0Te7rNj6eUG2dueXmZH8oWNyyB1Q209XQyShEu4XTFxEvUE0I6YpX', NULL, 'user', '2025-09-02 20:19:27', '2025-09-02 20:19:27'),
(3, NULL, NULL, 'admin@admin.com', NULL, 'admin', '$2y$12$rGGsefJkM4ZozNSENjfXOOylKaG6MLALECtfSZzI1gJ5BSe0iMUWq', NULL, NULL, 'admin', '2025-09-03 11:11:40', '2025-09-03 11:11:40'),
(4, 'User User', 77, 'user@user.com', NULL, 'User123', '$2y$12$oaa3Fbz5AkO3fyVttaEeXOZ/jigTC887vvupcndVK4RC67l4KtvDu', NULL, '111222333', 'user', '2025-09-03 12:51:21', '2025-09-03 12:53:30');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `venues`
--

CREATE TABLE `venues` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city` varchar(255) NOT NULL,
  `street` varchar(255) NOT NULL,
  `place_type` varchar(255) NOT NULL,
  `parking_spot_count` int(11) NOT NULL,
  `additional_info` text DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `editor_id` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`id`, `city`, `street`, `place_type`, `parking_spot_count`, `additional_info`, `user_id`, `created_at`, `editor_id`, `updated_at`) VALUES
(1, 'Poznań', 'Wiejska 5', 'Targowisko', 80, NULL, 1, '2025-09-03 08:03:20', NULL, '2025-09-03 08:03:20'),
(2, 'Warszawa', 'Marszałkowska 37', 'Plac', 35, NULL, 1, '2025-09-03 11:18:53', NULL, '2025-09-03 11:18:53'),
(3, 'Łódź', 'Piotrkowska 101', 'Ulica', 35, NULL, 1, '2025-09-03 11:19:49', NULL, '2025-09-03 11:19:49'),
(4, 'Kraków', 'Kościuszki 1', 'Plac', 60, NULL, 1, '2025-09-03 11:20:09', 3, '2025-09-03 11:21:10'),
(5, 'Gdańsk', 'Długa 1', 'Plac', 15, NULL, 3, '2025-09-03 11:20:55', NULL, '2025-09-03 11:20:55');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `venue_images`
--

CREATE TABLE `venue_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_filename` varchar(255) NOT NULL,
  `venue_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `venue_images`
--

INSERT INTO `venue_images` (`id`, `image_filename`, `venue_id`, `created_at`, `updated_at`) VALUES
(1, 'kinosamochodowe.jpg', 1, '2025-09-03 08:48:13', '2025-09-03 08:48:13'),
(2, 'kinasamochodowe.jpg', 2, '2025-09-03 12:15:11', '2025-09-03 12:15:11'),
(3, 'pjimage-2020-06-08T152707.560.jpg', 2, '2025-09-03 12:15:11', '2025-09-03 12:15:11'),
(5, 'kino-samochodowe-e1588262975645-1180x500-c-center.png', 3, '2025-09-03 12:17:01', '2025-09-03 12:17:01'),
(6, 'nb9rdmvje3z6spdjkh8yc86awcm14i38.jpg', 3, '2025-09-03 12:17:01', '2025-09-03 12:17:01'),
(7, 'nb9rdmvje3z6spdjkh8yc86awcm14i38.jpg', 4, '2025-09-03 12:17:31', '2025-09-03 12:17:31'),
(8, '5c8f881636595_o_large.jpg', 5, '2025-09-03 12:17:57', '2025-09-03 12:17:57');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeksy dla tabeli `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeksy dla tabeli `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeksy dla tabeli `films`
--
ALTER TABLE `films`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idsprzedawcy` (`user_id`);

--
-- Indeksy dla tabeli `film_images`
--
ALTER TABLE `film_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idfilmu` (`film_id`);

--
-- Indeksy dla tabeli `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeksy dla tabeli `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeksy dla tabeli `screenings`
--
ALTER TABLE `screenings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idfilmu` (`film_id`),
  ADD KEY `idmiejsca` (`venue_id`),
  ADD KEY `idsprzedawcy` (`user_id`);

--
-- Indeksy dla tabeli `screening_images`
--
ALTER TABLE `screening_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idseansu` (`screening_id`);

--
-- Indeksy dla tabeli `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeksy dla tabeli `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idseansu` (`screening_id`),
  ADD KEY `iduzytkownika` (`user_id`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indeksy dla tabeli `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idsprzedawcy` (`user_id`);

--
-- Indeksy dla tabeli `venue_images`
--
ALTER TABLE `venue_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idmiejsca` (`venue_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `films`
--
ALTER TABLE `films`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `film_images`
--
ALTER TABLE `film_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `screenings`
--
ALTER TABLE `screenings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=246;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `venues`
--
ALTER TABLE `venues`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `venue_images`
--
ALTER TABLE `venue_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `film_images`
--
ALTER TABLE `film_images`
  ADD CONSTRAINT `film_images_ibfk_1` FOREIGN KEY (`film_id`) REFERENCES `films` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
