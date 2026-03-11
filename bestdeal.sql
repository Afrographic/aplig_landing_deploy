-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 11, 2026 at 09:18 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bestdeal`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `user_id`) VALUES
(1, 4);

-- --------------------------------------------------------

--
-- Table structure for table `categorie`
--

CREATE TABLE `categorie` (
  `categorie_id` int(11) NOT NULL,
  `categorie_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categorie`
--

INSERT INTO `categorie` (`categorie_id`, `categorie_name`) VALUES
(1, 'Fournisseur'),
(2, 'Gestionnaire'),
(3, 'Particulier'),
(4, 'Detaillants');

-- --------------------------------------------------------

--
-- Table structure for table `categorie_sous`
--

CREATE TABLE `categorie_sous` (
  `categorie_sous_id` int(11) NOT NULL,
  `categorie_sous_name` varchar(255) NOT NULL,
  `categorie_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categorie_sous`
--

INSERT INTO `categorie_sous` (`categorie_sous_id`, `categorie_sous_name`, `categorie_id`) VALUES
(1, 'subcat1', 1),
(2, 'Love', 2),
(3, 'Ddd', 1),
(7, 'Cat1', 3),
(8, 'Cat2', 3),
(9, 'Cat1', 4),
(10, 'Cat2', 4),
(11, 'Vca2', 2);

-- --------------------------------------------------------

--
-- Table structure for table `chat`
--

CREATE TABLE `chat` (
  `chat_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `with_user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat`
--

INSERT INTO `chat` (`chat_id`, `user_id`, `with_user_id`) VALUES
(7, 12, 4),
(8, 13, 4),
(9, 14, 4),
(11, 15, 4),
(14, 15, 0),
(15, 15, 0),
(16, 12, 0),
(17, 12, 0),
(18, 15, 0),
(19, 4, 0),
(20, 16, 4),
(21, 16, 0),
(22, 16, 0),
(23, 16, 0),
(24, 16, 0),
(25, 16, 0),
(26, 16, 0),
(27, 16, 0),
(28, 16, 0),
(29, 16, 0),
(30, 16, 0),
(31, 16, 0),
(32, 16, 0),
(33, 16, 0),
(34, 12, 0),
(35, 12, 0),
(36, 16, 0),
(37, 12, 0),
(38, 12, 0),
(39, 16, 0),
(40, 12, 0),
(41, 12, 0),
(42, 16, 0),
(43, 16, 0),
(44, 16, 0),
(45, 16, 0),
(46, 16, 0),
(47, 17, 4);

-- --------------------------------------------------------

--
-- Table structure for table `chat_audio`
--

CREATE TABLE `chat_audio` (
  `id` int(11) NOT NULL,
  `chat_message_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_audio`
--

INSERT INTO `chat_audio` (`id`, `chat_message_id`, `url`) VALUES
(8, 88, 'http://localhost:3000/backend_files/chat_75267voice.m4a'),
(9, 89, 'http://localhost:3000/backend_files/chat_78464voice.m4a'),
(10, 92, 'http://localhost:3000/backend_files/chat_78521voice.m4a'),
(11, 93, 'http://localhost:3000/backend_files/chat_73847voice.m4a'),
(12, 94, 'http://localhost:3000/backend_files/chat_74156voice.m4a'),
(13, 95, 'http://localhost:3000/backend_files/chat_74034voice.m4a'),
(14, 96, 'http://localhost:3000/backend_files/chat_70620voice.m4a'),
(15, 97, 'http://localhost:3000/backend_files/chat_73656voice.m4a'),
(16, 98, 'http://localhost:3000/backend_files/chat_74827voice.m4a'),
(17, 99, 'http://localhost:3000/backend_files/chat_76741voice.m4a'),
(18, 100, 'http://localhost:3000/backend_files/chat_71411voice.m4a');

-- --------------------------------------------------------

--
-- Table structure for table `chat_file`
--

CREATE TABLE `chat_file` (
  `chat_file_id` int(11) NOT NULL,
  `size` varchar(255) NOT NULL,
  `name_file` varchar(255) NOT NULL,
  `extension` varchar(255) NOT NULL,
  `chat_message_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_file`
--

INSERT INTO `chat_file` (`chat_file_id`, `size`, `name_file`, `extension`, `chat_message_id`, `url`) VALUES
(7, '115287', 'thoth', 'sql', 86, 'http://localhost:3000/backend_files/chat_76442thoth.sql');

-- --------------------------------------------------------

--
-- Table structure for table `chat_image`
--

CREATE TABLE `chat_image` (
  `chat_image_id` int(11) NOT NULL,
  `chat_message_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_image`
--

INSERT INTO `chat_image` (`chat_image_id`, `chat_message_id`, `url`) VALUES
(1, 23, 'http://localhost:3000/backend_files/bd_1Happy_birthday@4x.png'),
(2, 23, 'http://localhost:3000/backend_files/bd_1pharaon.png'),
(3, 23, 'http://localhost:3000/backend_files/bd_1Render_4.png'),
(4, 23, 'http://localhost:3000/backend_files/bd_1Structure_en_alluminium.jpg'),
(5, 24, 'http://localhost:3000/backend_files/bd_1Happy_birthday@4x.png'),
(6, 24, 'http://localhost:3000/backend_files/bd_1pharaon.png'),
(7, 24, 'http://localhost:3000/backend_files/bd_1Render_4.png'),
(8, 24, 'http://localhost:3000/backend_files/bd_1Structure_en_alluminium.jpg'),
(9, 26, 'http://localhost:3000/backend_files/bd_1BG.png'),
(10, 26, 'http://localhost:3000/backend_files/bd_1Happy_birthday@4x.png'),
(11, 26, 'http://localhost:3000/backend_files/bd_1pharaon.png'),
(12, 26, 'http://localhost:3000/backend_files/bd_1Render_4.png'),
(13, 27, 'http://localhost:3000/backend_files/bd_1Render_4.png'),
(14, 27, 'http://localhost:3000/backend_files/bd_1Structure_en_alluminium.jpg'),
(15, 29, 'http://localhost:3000/backend_files/bd_1pharaon.png'),
(16, 48, 'http://localhost:3000/backend_files/chat_1BG.png'),
(17, 49, 'http://localhost:3000/backend_files/chat_1Structure_en_alluminium.jpg'),
(18, 52, 'http://localhost:3000/backend_files/chat_1Happy_birthday@4x.png'),
(19, 52, 'http://localhost:3000/backend_files/chat_1pharaon.png'),
(20, 52, 'http://localhost:3000/backend_files/chat_1Render_4.png'),
(21, 53, 'http://localhost:3000/backend_files/chat_1BG.png'),
(22, 54, 'http://localhost:3000/backend_files/chat_1pharaon.png'),
(23, 55, 'http://localhost:3000/backend_files/chat_1BG.png'),
(24, 56, 'http://localhost:3000/backend_files/chat_1Happy_birthday@4x.png'),
(25, 57, 'http://localhost:3000/backend_files/chat_1ag.png'),
(26, 58, 'http://localhost:3000/backend_files/chat_120257417434778Happy_birthday@4x.png'),
(27, 58, 'http://localhost:3000/backend_files/chat_120257417434778pharaon.png'),
(28, 58, 'http://localhost:3000/backend_files/chat_120257417434778Render_4.png'),
(29, 58, 'http://localhost:3000/backend_files/chat_120257417434778Structure_en_alluminium.jpg'),
(30, 59, 'http://localhost:3000/backend_files/chat_1202574174323970ag.png'),
(31, 59, 'http://localhost:3000/backend_files/chat_1202574174323970BG.png'),
(32, 71, 'http://localhost:3000/backend_files/chat_12025751134242thoth.sql'),
(33, 74, 'http://localhost:3000/backend_files/chat_12025751840882Happy_birthday@4x.png'),
(34, 87, 'http://localhost:3000/backend_files/chat_72280Happy_birthday@4x.png'),
(35, 87, 'http://localhost:3000/backend_files/chat_72280pharaon.png'),
(36, 87, 'http://localhost:3000/backend_files/chat_72280Render_4.png'),
(37, 87, 'http://localhost:3000/backend_files/chat_72280Structure_en_alluminium.jpg'),
(38, 126, 'http://localhost:3000/backend_files/chat_168425pharaon.png');

-- --------------------------------------------------------

--
-- Table structure for table `chat_message`
--

CREATE TABLE `chat_message` (
  `chat_message_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `chat_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `user_id` int(11) NOT NULL,
  `reply_id` int(11) NOT NULL DEFAULT 0,
  `comment_chat_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_message`
--

INSERT INTO `chat_message` (`chat_message_id`, `message`, `chat_id`, `created_at`, `user_id`, `reply_id`, `comment_chat_id`) VALUES
(1, 'Accessing the Error Console\r\nMost web browsers have a built-in error console or developer tools which may need to be activated before use. Below lists some of the more popular browsers and how to access the tools.', 2, '2025-07-10 07:39:18', 4, 0, 0),
(2, 'Accessing the Error Console\r\nMost web browsers have a built-in error console or developer tools which may need to be activated before use. Below lists some of the more popular browsers and how to access the tools.', 2, '2025-07-10 07:39:20', 4, 0, 0),
(3, 'To achieve a customizable prompt with a specific title, you must create a custom modal or dialog box using HTML, CSS, and JavaScript. This approach allows full control over the appearance, including the title, content, and buttons.', 2, '2025-07-10 07:39:56', 4, 0, 0),
(4, 'By using a custom modal, you can effectively present a prompt to the user with a title and appearance tailored to your application\'s needs, overcoming the limitations of the default prompt() function.', 2, '2025-07-10 07:40:26', 4, 0, 0),
(5, 'Build from scratch:\r\nImplement the modal structure, styling, and JavaScript logic for opening, closing, and handling user input.', 1, '2025-07-10 07:41:24', 5, 0, 0),
(6, 'Employ libraries like jQuery UI (e.g., $.dialog), Bootstrap modals, or other dedicated modal libraries (e.g., SweetAlert) that provide pre-built components and functionalities for creating customizable dialogs.', 1, '2025-07-10 07:42:15', 5, 0, 0),
(7, 'Employ libraries like jQuery UI (e.g., $.dialog), Bootstrap modals, or other dedicated modal libraries (e.g., SweetAlert) that provide pre-built components and functionalities for creating customizable dialogs', 1, '2025-07-10 07:43:02', 5, 0, 0),
(8, 'Workaround:\r\nTo achieve a customizable prompt with a specific title, you must create a custom modal or dialog box using HTML, CSS, and JavaScript. This approach allows full control over the appearance, including the title, content, and buttons.', 1, '2025-07-10 07:45:37', 5, 0, 0),
(9, 'It is not possible to directly rename or customize the title bar of a standard JavaScript prompt() dialog box. This is a security measure implemented by browsers to prevent malicious websites from mimicking system dialogs. The title of a standard prompt box is typically controlled by the browser and often displays the name of the HTML file or the domain.', 1, '2025-07-10 07:46:33', 5, 0, 0),
(10, 'It is not possible to directly rename or customize the title bar of a standard JavaScript prompt() dialog box. This is a security measure implemented by browsers to prevent malicious websites from mimicking system dialogs. The title of a standard prompt box is typically controlled by the browser and often displays the name of the HTML file or the domain.', 2, '2025-07-10 07:46:39', 4, 0, 0),
(11, 'salut man\r\n', 1, '2025-07-10 08:01:08', 5, 0, 0),
(12, 'On dis quoi alors?\r\n', 1, '2025-07-10 08:01:19', 5, 0, 0),
(13, 'Je suis pose bro et toi?\r\n', 1, '2025-07-10 08:02:19', 5, 0, 0),
(14, 'on m\'a tok que tu es troop high', 1, '2025-07-10 08:02:33', 5, 0, 0),
(15, 'Ou meme , je me bats seulement LLOK LES GMANS', 1, '2025-07-10 08:03:09', 4, 0, 0),
(16, 'ah ka laisse sa c\'est leste', 1, '2025-07-10 08:04:25', 5, 0, 0),
(17, 'By using a custom modal, you can effectively present a prompt to the user with a title and appearance tailored to your application\'s needs, overcoming the limitations of the default prompt() function.', 1, '2025-07-10 08:27:55', 4, 0, 0),
(18, 'ces épreuves étaient sans doute rude, mais vous avez sur vous battre j\'usquau bout, bon courage a vous soldat\r\nje suis tres reconnaissant', 1, '2025-07-10 08:32:22', 5, 0, 0),
(19, 'Hawwe', 1, '2025-07-10 08:45:27', 5, 0, 0),
(20, 'Je suis de votre cote Caron', 1, '2025-07-10 08:45:39', 5, 0, 0),
(21, 'Ekiekk comment norh bro', 1, '2025-07-10 08:45:50', 4, 0, 0),
(22, 'Senegal , youffi doff', 1, '2025-07-10 08:51:12', 5, 0, 0),
(25, 'Recevez saotao le dictateur', 1, '2025-07-10 09:03:17', 5, 0, 0),
(30, 'Mon cher ami, comment on se retrouve. tu te souviens de moi? on s\'est croise l\'an dernier', 1, '2025-07-10 10:10:46', 5, 0, 0),
(32, 'oopppp', 1, '2025-07-10 10:12:48', 5, 0, 0),
(33, 'pppkkp', 1, '2025-07-10 10:12:58', 5, 0, 0),
(35, 'comment était l\'exam d\'hier norh>', 1, '2025-07-10 10:13:57', 5, 0, 0),
(38, 'dfsdf pdf', 1, '2025-07-10 10:16:47', 5, 0, 0),
(39, 'fdfsdfs dfjsjdfsdf', 1, '2025-07-10 10:18:04', 5, 0, 0),
(54, '', 1, '2025-07-10 10:51:31', 4, 0, 0),
(58, '', 1, '2025-07-10 17:43:04', 5, 0, 0),
(60, 'Salut les amis, quoi de neuf? Je reviendrais avec mes voeux de succes avec plein de KDO', 1, '2025-07-10 17:59:31', 4, 0, 0),
(61, 'Salut les amis, quoi de neuf? Je reviendrais avec mes voeux de succes avec plein de KDO\r\n----------------\r\nRectifie ta réponse bro, je reviens avec flop de revendications 90', 1, '2025-07-10 18:00:40', 5, 0, 0),
(62, 'On fais comment alors? 90', 1, '2025-07-10 18:19:29', 4, 0, 0),
(63, '', 1, '2025-07-10 23:48:18', 4, 0, 0),
(66, '', 1, '2025-07-11 00:19:32', 4, 0, 0),
(69, 'kkkkkkk', 1, '2025-07-11 00:28:46', 4, 0, 0),
(70, '', 1, '2025-07-11 00:31:20', 5, 0, 0),
(72, '', 1, '2025-07-11 01:03:58', 4, 0, 0),
(73, 'D\'accord, j\'enregistre', 1, '2025-07-11 01:08:30', 5, 0, 0),
(74, '', 1, '2025-07-11 01:08:40', 4, 0, 0),
(75, '', 1, '2025-07-11 01:16:14', 5, 0, 0),
(77, '', 1, '2025-07-11 01:18:11', 4, 0, 0),
(78, '', 1, '2025-07-11 01:19:36', 4, 0, 0),
(79, 'fxdf', 6, '2025-07-12 11:32:21', 4, 0, 0),
(80, 'fff', 7, '2025-07-13 17:14:10', 12, 0, 0),
(81, 'gggngn', 7, '2025-07-28 10:00:55', 4, 0, 0),
(82, 'nng ffg', 7, '2025-07-28 10:01:00', 4, 0, 0),
(83, 'ffff', 10, '2025-07-28 10:30:23', 4, 0, 0),
(84, 'gfgfg', 10, '2025-07-28 10:30:25', 4, 0, 0),
(85, 'rrgfgfg', 7, '2025-07-28 18:22:38', 4, 0, 0),
(86, '', 7, '2025-07-28 18:22:47', 4, 0, 0),
(87, '', 7, '2025-07-28 18:22:57', 4, 0, 0),
(88, '', 7, '2025-07-28 18:23:21', 4, 0, 0),
(89, '', 7, '2025-07-28 18:24:55', 12, 0, 0),
(90, 'ddvv', 7, '2025-07-28 18:25:17', 12, 0, 0),
(91, 'dddd', 7, '2025-07-28 18:25:27', 4, 0, 0),
(92, '', 7, '2025-07-28 18:29:50', 12, 0, 0),
(93, '', 7, '2025-07-28 18:30:30', 4, 0, 0),
(94, '', 7, '2025-07-28 18:31:32', 12, 0, 0),
(95, '', 7, '2025-07-28 18:32:42', 4, 0, 0),
(96, '', 7, '2025-07-28 18:33:11', 4, 0, 0),
(97, '', 7, '2025-07-28 18:40:12', 12, 0, 0),
(98, '', 7, '2025-07-28 18:40:26', 4, 0, 0),
(99, '', 7, '2025-07-28 18:42:38', 12, 0, 0),
(100, '', 7, '2025-07-28 18:42:59', 4, 0, 0),
(101, 'Hello la famille de Remy', 14, '2025-11-17 09:08:21', 15, 0, 0),
(103, 'OK on commence les choses serieuses', 14, '2025-11-17 09:09:27', 15, 0, 0),
(104, 'Demain on a cours a 7h30 les gars\r\n', 15, '2025-11-17 09:13:22', 15, 0, 0),
(105, 'Donc je suis nouveau comme sa?\r\n', 16, '2025-11-17 10:07:21', 15, 0, 0),
(106, 'allez a toute', 16, '2025-11-17 10:07:24', 15, 0, 0),
(107, 'Hello les mecs comment sa va?\r\n', 16, '2025-11-17 10:07:49', 12, 0, 0),
(108, 'Trop fort le mec, tu es géniale', 16, '2025-11-17 10:07:58', 12, 0, 0),
(109, 'Donc je suis seule? Heyama', 11, '2025-11-17 10:43:12', 15, 0, 0),
(110, 'ekie', 14, '2025-11-17 10:43:32', 15, 0, 0),
(111, 'dddd', 14, '2025-11-17 10:44:18', 15, 0, 0),
(116, 'cccc', 11, '2025-11-17 10:48:54', 15, 0, 0),
(117, 'lol\r\n', 7, '2025-11-17 10:49:30', 12, 0, 0),
(118, 'les chosss', 16, '2025-11-17 10:49:46', 12, 0, 0),
(119, 'Le devenir a pouvoir', 16, '2025-11-18 06:55:25', 4, 0, 0),
(120, 'Alors je revenu avec mille sous', 16, '2025-11-18 07:15:13', 4, 118, 0),
(121, 'Donc je suis revenu avec vous quoi', 16, '2025-11-18 07:16:01', 4, 106, 0),
(122, 'donc je reviendrais encore avec vous?', 16, '2025-11-18 07:29:53', 12, 119, 0),
(123, 'Ben voyons comment répondre a sa?', 16, '2025-11-18 07:32:12', 12, 106, 0),
(124, 'donc je revie', 16, '2025-11-18 07:33:13', 4, 122, 0),
(125, 'ok', 16, '2025-11-18 07:33:21', 4, 0, 0),
(126, '', 16, '2025-11-18 07:33:26', 4, 0, 0),
(127, 'Hello les mecs', 21, '2025-11-19 11:25:27', 16, 0, 22),
(128, 'ok les mecs on se calme\r\nje suis la , tout va bien', 21, '2025-11-19 11:42:43', 16, 0, 23),
(129, 'la putaine de famille de Remy', 20, '2025-11-19 11:43:19', 16, 0, 24),
(130, 'alors ce projet , Ca vient les mecs?', 20, '2025-11-19 11:43:31', 16, 0, 25),
(131, 'Hello les remy', 22, '2025-11-19 11:53:53', 16, 0, 26),
(132, 'on se porte bien ?', 22, '2025-11-19 11:54:00', 16, 0, 27),
(133, 'Ok je viens tout de suite,', 23, '2025-11-19 11:54:13', 16, 0, 28),
(134, 'Putain de remy de merde', 23, '2025-11-19 11:54:19', 16, 0, 29),
(135, 'OK je m\'en chrage le vieu', 23, '2025-11-19 11:56:58', 16, 0, 30),
(136, 'soit tranquille\r\n', 23, '2025-11-19 11:57:06', 16, 0, 31),
(137, 'Ok les amis on arrete', 0, '2025-11-19 12:15:28', 16, 0, 32),
(138, 'voici ma communaute', 21, '2025-11-19 12:15:58', 16, 0, 33),
(139, 'Je partage de super commentaire avec les mecs, ', 33, '2025-11-19 12:16:48', 12, 0, 34),
(140, 'c\'est trop oklm', 33, '2025-11-19 12:16:53', 12, 0, 35),
(141, 'tu as parfaitement raison mon frere', 33, '2025-11-19 12:17:13', 16, 0, 36),
(142, 'je communique tout seule ici les mecs\r\n', 37, '2025-11-19 12:18:08', 12, 0, 38),
(143, 'trop EPIC 890 tesse le GOAT', 21, '2025-11-19 12:18:53', 16, 0, 39),
(144, 'et alors?', 23, '2025-11-19 12:49:59', 12, 133, 40),
(145, 'et alors sa ne fonctionne plus ton truc ?', 23, '2025-11-19 12:50:18', 12, 136, 41),
(146, 'ajout norw', 23, '2025-11-19 12:52:11', 16, 0, 42),
(147, 'et toi tu te crois malin?', 23, '2025-11-19 12:52:34', 16, 145, 43),
(148, 'soyons franc', 23, '2025-11-19 12:54:04', 16, 144, 44),
(149, 'j\'arrive mon BB', 23, '2025-11-19 12:54:55', 16, 144, 45),
(150, 'et alors', 21, '2025-11-19 13:34:40', 16, 0, 46);

-- --------------------------------------------------------

--
-- Table structure for table `chat_message_reaction`
--

CREATE TABLE `chat_message_reaction` (
  `id` int(11) NOT NULL,
  `image_id` int(11) NOT NULL,
  `chat_message_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_message_reaction`
--

INSERT INTO `chat_message_reaction` (`id`, `image_id`, `chat_message_id`, `user_id`, `created_at`) VALUES
(2, 10, 131, 16, '2025-11-19 13:14:56'),
(3, 8, 132, 16, '2025-11-19 13:15:13'),
(7, 5, 143, 16, '2025-11-19 13:16:03'),
(8, 9, 143, 12, '2025-11-19 13:16:12'),
(9, 11, 138, 12, '2025-11-19 13:16:15'),
(10, 13, 128, 12, '2025-11-19 13:16:18'),
(13, 6, 127, 12, '2025-11-19 13:24:41'),
(23, 10, 138, 16, '2025-11-19 13:56:50'),
(48, 4, 150, 16, '2025-11-24 18:31:00');

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `city_id` int(11) NOT NULL,
  `city_name` varchar(255) NOT NULL,
  `region_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`city_id`, `city_name`, `region_id`) VALUES
(3, 'Dschang', 1),
(4, 'Bafoussam', 1),
(5, 'Yaounde', 2),
(6, 'Edea', 2),
(9, 'xjjfsf', 11),
(10, 'dfsdfsdf', 11),
(11, 'Kidal', 12),
(12, 'Lobu', 12);

-- --------------------------------------------------------

--
-- Table structure for table `communaute`
--

CREATE TABLE `communaute` (
  `communaute_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `chat_id` int(11) NOT NULL,
  `nom_communaute` varchar(255) NOT NULL,
  `logo_communaute` longtext NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `communaute`
--

INSERT INTO `communaute` (`communaute_id`, `user_id`, `chat_id`, `nom_communaute`, `logo_communaute`, `created_at`) VALUES
(2, 15, 14, 'Ogeral Community', 'http://localhost:3000/backend_files/bd_92243blob.png', '2025-11-17 08:39:38'),
(3, 15, 15, 'Afro Center', 'http://localhost:3000/backend_files/bd_5C96ERender_4.png', '2025-11-17 08:44:10'),
(7, 4, 19, 'AfroCommunity', 'http://localhost:3000/backend_files/bd_22593blob.png', '2025-11-18 06:55:06'),
(8, 16, 21, 'Hello HiteCom', 'http://localhost:3000/backend_files/bd_09EE1blob.png', '2025-11-19 11:25:15'),
(9, 12, 37, 'Jovanie center', 'http://localhost:3000/backend_files/bd_641F3blob.png', '2025-11-19 12:17:53');

-- --------------------------------------------------------

--
-- Table structure for table `communaute_user`
--

CREATE TABLE `communaute_user` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `communaute_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `communaute_user`
--

INSERT INTO `communaute_user` (`id`, `user_id`, `communaute_id`, `created_at`) VALUES
(2, 15, 2, '2025-11-17 08:39:38'),
(3, 15, 3, '2025-11-17 08:44:10'),
(7, 12, 2, '2025-11-17 10:06:55'),
(10, 4, 7, '2025-11-18 06:55:06'),
(11, 16, 8, '2025-11-19 11:25:15'),
(13, 12, 8, '2025-11-19 12:16:22'),
(14, 12, 9, '2025-11-19 12:17:53');

-- --------------------------------------------------------

--
-- Table structure for table `comptes_best_deal`
--

CREATE TABLE `comptes_best_deal` (
  `compte_id` int(11) NOT NULL,
  `operateur` varchar(255) NOT NULL,
  `numero` varchar(255) NOT NULL,
  `nom` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comptes_best_deal`
--

INSERT INTO `comptes_best_deal` (`compte_id`, `operateur`, `numero`, `nom`) VALUES
(2, 'MTN Cameroon', '678724995', 'Hamdjoda dewa'),
(3, 'Orange Cameroon', '697830033', 'Assongmo Jean'),
(4, 'ddd', '666', 'jjjj');

-- --------------------------------------------------------

--
-- Table structure for table `condition_and_about`
--

CREATE TABLE `condition_and_about` (
  `id` int(11) NOT NULL,
  `app_about` text NOT NULL,
  `app_condition_use` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `condition_and_about`
--

INSERT INTO `condition_and_about` (`id`, `app_about`, `app_condition_use`) VALUES
(1, '<h1>BestDeal</h1><p>bestdeal the best</p>', '<h1>Condition d&#39;utilisation</h1><p>BestDeal the best way to communicate</p><ul><li>vbvb</li><li>vbcvbcb</li></ul>');

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `country_id` int(11) NOT NULL,
  `country_name` varchar(255) NOT NULL,
  `country_flag` varchar(255) DEFAULT NULL,
  `country_created_date` date DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `monnaie` varchar(255) NOT NULL DEFAULT 'XAF'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`country_id`, `country_name`, `country_flag`, `country_created_date`, `code`, `monnaie`) VALUES
(251, 'Cameroun', '', '2025-07-01', '+237', 'XAF'),
(257, 'Congo', NULL, NULL, '+', 'XAF');

-- --------------------------------------------------------

--
-- Table structure for table `depot`
--

CREATE TABLE `depot` (
  `depot_id` int(11) NOT NULL,
  `montant` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `valide` int(11) NOT NULL DEFAULT 0,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `depot`
--

INSERT INTO `depot` (`depot_id`, `montant`, `user_id`, `created_at`, `valide`, `url`) VALUES
(1, '900F', 4, '2025-07-11 08:30:34', 1, 'http://localhost:3000/backend_files/depot_20257583034149pharaon.png'),
(2, '18000F', 4, '2025-07-11 08:31:42', 1, 'http://localhost:3000/backend_files/depot_20257583142959BG.png'),
(5, '30000', 5, '2025-07-11 09:12:06', 1, 'http://localhost:3000/backend_files/depot_2025759126247pharaon.png'),
(6, '9000', 12, '2025-07-12 12:29:57', 1, 'http://localhost:3000/backend_files/depot_202576122957289BG.png'),
(7, '1000', 12, '2025-07-12 12:34:46', 1, 'http://localhost:3000/backend_files/depot_202576123446507Render_4.png');

-- --------------------------------------------------------

--
-- Table structure for table `faq`
--

CREATE TABLE `faq` (
  `faq_id` int(11) NOT NULL,
  `faq_question` text NOT NULL,
  `faq_reponse` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faq`
--

INSERT INTO `faq` (`faq_id`, `faq_question`, `faq_reponse`) VALUES
(1, 'Comment contactez le service client?', 'C\'est simple '),
(4, 'dfsd sdfsd', 'sdf sdf sdfs df'),
(5, 'sdasdjas dajsdja sdjajsd asnd?', 'dsjfsjdf sdjfsd fjsdjf sdjfsd\r\nfskdfjsd fjsdjfs dfjsjdf\r\nsdfjjsdf sdjfjsdf sdf'),
(6, 'dsdf', 'sdfsdf'),
(7, 'dfsdfs', 'sdfsdfsdf'),
(8, 'ffg', 'fgdfg'),
(9, 'rg', 'dfgdfg'),
(10, 'gfgdfg', 'dfgdfgdfgdfg'),
(11, 'gdfg', 'dfgdfg'),
(13, 'fbcbcvbgdfgdfg fgdfg', 'dfgdfgdfg.  dfgd fggfgdfgdfg xfs ');

-- --------------------------------------------------------

--
-- Table structure for table `favoris`
--

CREATE TABLE `favoris` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `offre_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favoris`
--

INSERT INTO `favoris` (`id`, `user_id`, `offre_id`, `created_at`) VALUES
(2, 15, 18, '2025-11-17 06:20:32');

-- --------------------------------------------------------

--
-- Table structure for table `history_depot`
--

CREATE TABLE `history_depot` (
  `id` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `history_depot`
--

INSERT INTO `history_depot` (`id`, `amount`, `user_id`, `created_at`) VALUES
(1, 3500, 4, '2025-07-13 19:24:53'),
(2, 5000, 5, '2025-07-13 19:24:53'),
(3, 100, 4, '2025-07-13 19:30:01'),
(4, 300, 4, '2025-07-13 19:31:07'),
(5, 300, 4, '2025-07-13 19:31:34');

-- --------------------------------------------------------

--
-- Table structure for table `history_retrait`
--

CREATE TABLE `history_retrait` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `history_retrait`
--

INSERT INTO `history_retrait` (`id`, `user_id`, `amount`, `created_at`) VALUES
(1, 5, 600, '2025-07-13 19:25:20'),
(2, 7, 7600, '2025-07-13 19:49:10'),
(3, 4, 100, '2025-07-13 19:29:29');

-- --------------------------------------------------------

--
-- Table structure for table `min_retrait`
--

CREATE TABLE `min_retrait` (
  `id` int(11) NOT NULL,
  `min` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `min_retrait`
--

INSERT INTO `min_retrait` (`id`, `min`) VALUES
(1, 1500);

-- --------------------------------------------------------

--
-- Table structure for table `nextbridge`
--

CREATE TABLE `nextbridge` (
  `nextbridge_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `domaine` varchar(255) NOT NULL,
  `grade` varchar(255) DEFAULT NULL,
  `porte` varchar(255) NOT NULL,
  `active` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nextbridge`
--

INSERT INTO `nextbridge` (`nextbridge_id`, `user_id`, `domaine`, `grade`, `porte`, `active`, `created_at`) VALUES
(2, 5, 'Visite technique', 'Tertiaire', 'Entre regions', 1, '2025-07-09 08:47:44');

-- --------------------------------------------------------

--
-- Table structure for table `nextbridge_docs`
--

CREATE TABLE `nextbridge_docs` (
  `id` int(11) NOT NULL,
  `nextbridge_id` int(11) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nextbridge_docs`
--

INSERT INTO `nextbridge_docs` (`id`, `nextbridge_id`, `titre`, `url`) VALUES
(1, 1, 'BestDeal Cahier de charges', 'http://localhost:3000/backend_files/bd_1BestDeal_Cahier_de_charges.pdf'),
(2, 1, 'Best Deal Description generale', 'http://localhost:3000/backend_files/bd_1Best_Deal_Description_generale.pdf'),
(3, 2, 'Cahier de Charges Application Auto-Fish', 'http://localhost:3000/backend_files/bd_2Cahier_de_Charges_Application_Auto-Fish.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `notif_id` int(11) NOT NULL,
  `notif_content` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`notif_id`, `notif_content`, `user_id`, `created_at`) VALUES
(1, 'Votre compte a ete active - Profiter de votre experience dans BestDeal', 10, '2025-07-07 13:06:52'),
(2, 'Compte rejete \n Zones a problemes: Description, Numero de la CNI ou KIT recepisse, Face avant de la CNI,  \n ff fgdf ', 5, '2025-07-07 13:29:23'),
(3, 'dfjjdf sdjfjsd fsjdf sdjfjsd fjsdjf sdfjjsdf sdjjfs dfjsjdf sdjfsdfsdf', 4, '2025-07-07 14:52:11'),
(4, 'dsfnsdf sdjfs dfjsd fnsdjfs dfjsdfs sdfsdffsdf', 4, '2025-07-07 14:52:11'),
(5, 'sdsda sdjasjd fjsdf sdfjsd fsjdf sdjfjsd fjsjdf sfjs dfnsdjf sdfjsjdfsdfsdf', 4, '2025-07-07 14:52:30'),
(6, 'sdasdjas djajsd asjdjas djasjd asjdjas dajsjdas djajsd asjdjas djasdasd', 4, '2025-07-07 14:52:30'),
(7, 'Je suis venu vous dire bonjour', 4, '2025-07-07 15:00:59'),
(8, 'Votre compte a ete active - Profiter de votre experience dans BestDeal', 5, '2025-07-08 12:44:34'),
(9, 'Votre demande de retrait de 9500F a ete traite. veuillez consulter votre compte de retrait.', 4, '2025-07-08 14:09:10'),
(10, 'Votre demande de retrait de 80000F a ete rejete.\n -Numero de telephone invalide', 4, '2025-07-08 14:09:47'),
(11, 'Votre demande de retrait de 8000F a ete rejete.\n -Service MTN actuellement indisponible', 4, '2025-07-08 14:10:01'),
(12, 'Votre demande de retrait de 8000F a ete traite. veuillez consulter votre compte de retrait.', 4, '2025-07-08 14:10:04'),
(13, 'Requette pour service NextBrige - \nDocuments invalide', 4, '2025-07-09 09:22:07'),
(14, 'Vous etes desormais un agent NextBridge sur BestDeal', 4, '2025-07-09 09:35:34'),
(15, 'Votre recharge de 13500F a ete rejetee pour Nous n\'avons pas recu votre argent', 5, '2025-07-11 09:03:19'),
(16, 'Votre recharge de 9000F a ete rejetee pour Nous n\'avons pas recu votre argent', 5, '2025-07-11 09:03:24'),
(17, 'Votre demande de retrait de 60000F a ete traite. veuillez consulter votre compte de retrait.', 5, '2025-07-11 09:11:03'),
(18, 'Votre recharge de 30000 a ete confirmee', 5, '2025-07-11 09:12:19'),
(19, 'Votre demande de retrait de 600000F a ete traite. veuillez consulter votre compte de retrait.', 4, '2025-07-11 09:14:29'),
(20, 'Votre Compte a ete active - Profiter de votre experience dans BestDeal', 12, '2025-07-11 22:28:06'),
(21, 'Votre demande de retrait de 125000F a ete traite. veuillez consulter votre compte de retrait.', 12, '2025-07-12 12:26:48'),
(22, 'Votre recharge de 9000 F a ete confirmee', 12, '2025-07-12 12:31:15'),
(23, 'Votre recharge de 1000 F a ete confirmee', 12, '2025-07-12 12:34:58'),
(24, 'je serais la lundi les nazes', 4, '2025-07-28 08:49:52'),
(25, 'je serais la lundi les nazes', 5, '2025-07-28 08:49:52'),
(26, 'je serais la lundi les nazes', 7, '2025-07-28 08:49:52'),
(27, 'je serais la lundi les nazes', 8, '2025-07-28 08:49:52'),
(28, 'je serais la lundi les nazes', 9, '2025-07-28 08:49:52'),
(29, 'je serais la lundi les nazes', 12, '2025-07-28 08:49:52'),
(30, 'je serais la lundi les nazes', 13, '2025-07-28 08:49:52'),
(31, 'je serais la lundi les nazes', 14, '2025-07-28 08:49:52'),
(32, 'python eserver', 4, '2025-07-28 08:50:32'),
(33, 'python eserver', 5, '2025-07-28 08:50:32'),
(34, 'python eserver', 7, '2025-07-28 08:50:32'),
(35, 'python eserver', 8, '2025-07-28 08:50:32'),
(36, 'python eserver', 9, '2025-07-28 08:50:32'),
(37, 'python eserver', 12, '2025-07-28 08:50:32'),
(38, 'python eserver', 13, '2025-07-28 08:50:32'),
(39, 'python eserver', 14, '2025-07-28 08:50:32'),
(40, 'juste pour tester la recherche', 16, '2025-11-19 09:56:28'),
(41, 'Donc je reviens tres Tot', 16, '2025-11-19 09:56:28');

-- --------------------------------------------------------

--
-- Table structure for table `offre`
--

CREATE TABLE `offre` (
  `offre_id` int(11) NOT NULL,
  `offre_description` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `offre_prix` varchar(255) NOT NULL,
  `offre_titre` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `type` varchar(255) NOT NULL,
  `views` varchar(255) NOT NULL DEFAULT '0',
  `city_id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `region_id` int(11) NOT NULL,
  `categorie_sous_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offre_image`
--

CREATE TABLE `offre_image` (
  `offre_image_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL,
  `offre_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offre_image`
--

INSERT INTO `offre_image` (`offre_image_id`, `url`, `offre_id`) VALUES
(56, 'http://localhost:3000/backend_files/bd_19pharaon.png', 19),
(57, 'http://localhost:3000/backend_files/bd_19Render_4.png', 19),
(58, 'http://localhost:3000/backend_files/bd_20BG.png', 20),
(59, 'http://localhost:3000/backend_files/bd_20download.jpeg', 20),
(60, 'http://localhost:3000/backend_files/bd_20Happy_birthday@4x.png', 20),
(61, 'http://localhost:3000/backend_files/bd_21vecteezyWorldMapCountryName1FV0223_generated.jpg', 21),
(62, 'http://localhost:3000/backend_files/bd_21world2.jpeg', 21),
(63, 'http://localhost:3000/backend_files/bd_22download.jpeg', 22),
(64, 'http://localhost:3000/backend_files/bd_22Happy_birthday@4x.png', 22),
(65, 'http://localhost:3000/backend_files/bd_22pharaon.png', 22);

-- --------------------------------------------------------

--
-- Table structure for table `pub`
--

CREATE TABLE `pub` (
  `pub_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `expired_at` datetime NOT NULL,
  `link` text DEFAULT NULL,
  `banner` int(11) NOT NULL DEFAULT 0,
  `days` int(11) NOT NULL,
  `country_id` int(11) NOT NULL DEFAULT 251,
  `all_country` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pub_prix`
--

CREATE TABLE `pub_prix` (
  `id` int(11) NOT NULL,
  `full_screen_prix_jour` int(11) NOT NULL,
  `banner_prix_jour` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pub_prix`
--

INSERT INTO `pub_prix` (`id`, `full_screen_prix_jour`, `banner_prix_jour`) VALUES
(1, 5000, 1500);

-- --------------------------------------------------------

--
-- Table structure for table `region`
--

CREATE TABLE `region` (
  `region_id` int(11) NOT NULL,
  `region_name` varchar(255) NOT NULL,
  `country_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `region`
--

INSERT INTO `region` (`region_id`, `region_name`, `country_id`) VALUES
(1, 'Ouest', 251),
(2, 'Centre', 251),
(7, 'Nord', 256),
(8, 'vxvxcvxcv', 256),
(9, 'xcv xx xfxf', 256),
(10, 'fgdfgdfg', 256),
(11, 'dfgdfgdfg', 256),
(12, 'Nord', 257);

-- --------------------------------------------------------

--
-- Table structure for table `retrait`
--

CREATE TABLE `retrait` (
  `retrait_id` int(11) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `user_id` int(11) NOT NULL,
  `valide` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `retrait`
--

INSERT INTO `retrait` (`retrait_id`, `amount`, `created_at`, `user_id`, `valide`) VALUES
(1, '8000', '2025-07-08 12:35:55', 4, 1),
(4, '9500', '2025-07-08 13:11:06', 4, 1),
(5, '60000', '2025-07-11 09:10:44', 5, 1),
(6, '600000', '2025-07-11 09:14:14', 4, 1),
(7, '125000', '2025-07-12 12:26:17', 12, 1);

-- --------------------------------------------------------

--
-- Table structure for table `signal_chat`
--

CREATE TABLE `signal_chat` (
  `signal_chat_id` int(11) NOT NULL,
  `chat_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `signal_offre`
--

CREATE TABLE `signal_offre` (
  `signal_offre_id` int(11) NOT NULL,
  `offre_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `user_phone` varchar(255) NOT NULL,
  `pays_id` int(11) NOT NULL,
  `region_id` int(11) NOT NULL,
  `ville_id` int(11) NOT NULL,
  `user_full_name` varchar(255) NOT NULL,
  `user_password` varchar(255) DEFAULT NULL,
  `user_activated` int(11) NOT NULL DEFAULT 0,
  `user_bio` text DEFAULT NULL,
  `phone_verification_code` varchar(255) DEFAULT NULL,
  `email_verification_code` varchar(255) DEFAULT NULL,
  `user_phone_verification_pending` int(11) NOT NULL DEFAULT 0,
  `user_mail_verification_pending` int(11) NOT NULL DEFAULT 0,
  `user_mail_verified` int(11) NOT NULL DEFAULT 0,
  `user_phone_verified` int(11) NOT NULL DEFAULT 0,
  `user_created_date` datetime NOT NULL,
  `type` varchar(255) NOT NULL,
  `photo_face_structure` varchar(255) DEFAULT NULL,
  `numero_id_card` varchar(255) DEFAULT NULL,
  `geo_lat` varchar(255) DEFAULT '0',
  `geo_long` varchar(255) DEFAULT '0',
  `quartier_rue` varchar(255) DEFAULT NULL,
  `cni_front` varchar(255) DEFAULT NULL,
  `cni_back` varchar(255) DEFAULT NULL,
  `photo_cni` varchar(255) DEFAULT NULL,
  `reject_message` text DEFAULT NULL,
  `code_affiliation` varchar(255) DEFAULT NULL,
  `grace_code_affiliation` varchar(255) DEFAULT NULL,
  `password_reset_code` varchar(255) DEFAULT NULL,
  `login_code` varchar(255) DEFAULT NULL,
  `user_avatar` varchar(255) DEFAULT NULL,
  `solde` varchar(255) NOT NULL DEFAULT '0',
  `num_retrait` varchar(255) DEFAULT NULL,
  `nom_retrait` varchar(255) DEFAULT NULL,
  `operateur` varchar(255) DEFAULT NULL,
  `nom_structure` varchar(255) NOT NULL DEFAULT 'RAS'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `user_email`, `user_phone`, `pays_id`, `region_id`, `ville_id`, `user_full_name`, `user_password`, `user_activated`, `user_bio`, `phone_verification_code`, `email_verification_code`, `user_phone_verification_pending`, `user_mail_verification_pending`, `user_mail_verified`, `user_phone_verified`, `user_created_date`, `type`, `photo_face_structure`, `numero_id_card`, `geo_lat`, `geo_long`, `quartier_rue`, `cni_front`, `cni_back`, `photo_cni`, `reject_message`, `code_affiliation`, `grace_code_affiliation`, `password_reset_code`, `login_code`, `user_avatar`, `solde`, `num_retrait`, `nom_retrait`, `operateur`, `nom_structure`) VALUES
(4, 'dongmodonzap@gmail.com', '+237653916556', 251, 1, 4, 'Tesse brunel', '9528967d7233a147d3a90cb13b070c11d3f94e0b96b05672897bd3b39d00317d', 0, 'Je suis trooop high, look ma boutique comment c\'est mo, vous etes vous? hshdd fshdhfs dhfhsdf sdhhfsd fhsdhf sdhfhsd fshdhfsdfsdfsdfndhhfsd fhhsd fshdhf sdhfhsd fhsdhfsd sdfhshdf sdhfsdfs f sdhfs dfhsdf sdf', '4651', '2140', 0, 0, 1, 1, '2025-07-02 17:45:42', 'Gestionnaire', NULL, '123456789', '3.8480', '11.5021', 'En bas de Rainbow bilingual High School 2', 'http://localhost:3000/backend_files/auth_4_4006.png', 'http://localhost:3000/backend_files/auth_4_2827.png', 'http://localhost:3000/backend_files/auth_photo_cni_4_0633.png', NULL, 'BD2564-4', NULL, '3310', '0674', 'http://localhost:3000/backend_files/BG.png', '143000', '678724994', 'Hamadjoda dewa', 'MTN Cameroon', 'RAS');

-- --------------------------------------------------------

--
-- Table structure for table `user_to_activate`
--

CREATE TABLE `user_to_activate` (
  `to_activate_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activated` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_to_activate`
--

INSERT INTO `user_to_activate` (`to_activate_id`, `user_id`, `activated`) VALUES
(5, 4, 1),
(7, 7, 1),
(10, 5, 1),
(11, 12, 1);

-- --------------------------------------------------------

--
-- Table structure for table `vue`
--

CREATE TABLE `vue` (
  `vue_id` int(11) NOT NULL,
  `offre_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vue`
--

INSERT INTO `vue` (`vue_id`, `offre_id`, `user_id`) VALUES
(1, 12, 4),
(2, 14, 4),
(3, 15, 4),
(4, 11, 12),
(5, 15, 12),
(6, 16, 4),
(7, 13, 4),
(8, 12, 12),
(9, 11, 4),
(10, 18, 4),
(11, 17, 4),
(12, 15, 15),
(13, 18, 15),
(14, 19, 4),
(15, 19, 16),
(16, 21, 16),
(17, 20, 17),
(18, 22, 4),
(19, 20, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`categorie_id`);

--
-- Indexes for table `categorie_sous`
--
ALTER TABLE `categorie_sous`
  ADD PRIMARY KEY (`categorie_sous_id`);

--
-- Indexes for table `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`chat_id`);

--
-- Indexes for table `chat_audio`
--
ALTER TABLE `chat_audio`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chat_file`
--
ALTER TABLE `chat_file`
  ADD PRIMARY KEY (`chat_file_id`);

--
-- Indexes for table `chat_image`
--
ALTER TABLE `chat_image`
  ADD PRIMARY KEY (`chat_image_id`);

--
-- Indexes for table `chat_message`
--
ALTER TABLE `chat_message`
  ADD PRIMARY KEY (`chat_message_id`);

--
-- Indexes for table `chat_message_reaction`
--
ALTER TABLE `chat_message_reaction`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`city_id`);

--
-- Indexes for table `communaute`
--
ALTER TABLE `communaute`
  ADD PRIMARY KEY (`communaute_id`);

--
-- Indexes for table `communaute_user`
--
ALTER TABLE `communaute_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comptes_best_deal`
--
ALTER TABLE `comptes_best_deal`
  ADD PRIMARY KEY (`compte_id`);

--
-- Indexes for table `condition_and_about`
--
ALTER TABLE `condition_and_about`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`country_id`);

--
-- Indexes for table `depot`
--
ALTER TABLE `depot`
  ADD PRIMARY KEY (`depot_id`);

--
-- Indexes for table `faq`
--
ALTER TABLE `faq`
  ADD PRIMARY KEY (`faq_id`);

--
-- Indexes for table `favoris`
--
ALTER TABLE `favoris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `history_depot`
--
ALTER TABLE `history_depot`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `history_retrait`
--
ALTER TABLE `history_retrait`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `min_retrait`
--
ALTER TABLE `min_retrait`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nextbridge`
--
ALTER TABLE `nextbridge`
  ADD PRIMARY KEY (`nextbridge_id`);

--
-- Indexes for table `nextbridge_docs`
--
ALTER TABLE `nextbridge_docs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`notif_id`);

--
-- Indexes for table `offre`
--
ALTER TABLE `offre`
  ADD PRIMARY KEY (`offre_id`);

--
-- Indexes for table `offre_image`
--
ALTER TABLE `offre_image`
  ADD PRIMARY KEY (`offre_image_id`);

--
-- Indexes for table `pub`
--
ALTER TABLE `pub`
  ADD PRIMARY KEY (`pub_id`);

--
-- Indexes for table `pub_prix`
--
ALTER TABLE `pub_prix`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `region`
--
ALTER TABLE `region`
  ADD PRIMARY KEY (`region_id`);

--
-- Indexes for table `retrait`
--
ALTER TABLE `retrait`
  ADD PRIMARY KEY (`retrait_id`);

--
-- Indexes for table `signal_chat`
--
ALTER TABLE `signal_chat`
  ADD PRIMARY KEY (`signal_chat_id`);

--
-- Indexes for table `signal_offre`
--
ALTER TABLE `signal_offre`
  ADD PRIMARY KEY (`signal_offre_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_to_activate`
--
ALTER TABLE `user_to_activate`
  ADD PRIMARY KEY (`to_activate_id`);

--
-- Indexes for table `vue`
--
ALTER TABLE `vue`
  ADD PRIMARY KEY (`vue_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `categorie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `categorie_sous`
--
ALTER TABLE `categorie_sous`
  MODIFY `categorie_sous_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `chat`
--
ALTER TABLE `chat`
  MODIFY `chat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `chat_audio`
--
ALTER TABLE `chat_audio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `chat_file`
--
ALTER TABLE `chat_file`
  MODIFY `chat_file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `chat_image`
--
ALTER TABLE `chat_image`
  MODIFY `chat_image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `chat_message`
--
ALTER TABLE `chat_message`
  MODIFY `chat_message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `chat_message_reaction`
--
ALTER TABLE `chat_message_reaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `city`
--
ALTER TABLE `city`
  MODIFY `city_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `communaute`
--
ALTER TABLE `communaute`
  MODIFY `communaute_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `communaute_user`
--
ALTER TABLE `communaute_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `comptes_best_deal`
--
ALTER TABLE `comptes_best_deal`
  MODIFY `compte_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `condition_and_about`
--
ALTER TABLE `condition_and_about`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=260;

--
-- AUTO_INCREMENT for table `depot`
--
ALTER TABLE `depot`
  MODIFY `depot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `faq`
--
ALTER TABLE `faq`
  MODIFY `faq_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `favoris`
--
ALTER TABLE `favoris`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `history_depot`
--
ALTER TABLE `history_depot`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `history_retrait`
--
ALTER TABLE `history_retrait`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `min_retrait`
--
ALTER TABLE `min_retrait`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `nextbridge`
--
ALTER TABLE `nextbridge`
  MODIFY `nextbridge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `nextbridge_docs`
--
ALTER TABLE `nextbridge_docs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notification`
--
ALTER TABLE `notification`
  MODIFY `notif_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `offre`
--
ALTER TABLE `offre`
  MODIFY `offre_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `offre_image`
--
ALTER TABLE `offre_image`
  MODIFY `offre_image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `pub`
--
ALTER TABLE `pub`
  MODIFY `pub_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pub_prix`
--
ALTER TABLE `pub_prix`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `region`
--
ALTER TABLE `region`
  MODIFY `region_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `retrait`
--
ALTER TABLE `retrait`
  MODIFY `retrait_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `signal_chat`
--
ALTER TABLE `signal_chat`
  MODIFY `signal_chat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `signal_offre`
--
ALTER TABLE `signal_offre`
  MODIFY `signal_offre_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `user_to_activate`
--
ALTER TABLE `user_to_activate`
  MODIFY `to_activate_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `vue`
--
ALTER TABLE `vue`
  MODIFY `vue_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
