-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 04:24
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `anatomia_forum`
--

-- --------------------------------------------------------

--
-- Structure de la table `forum_comments`
--

CREATE TABLE `forum_comments` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `parent_comment_id` int(11) DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `author_name` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_comments`
--

INSERT INTO `forum_comments` (`id`, `post_id`, `parent_comment_id`, `user_id`, `author_name`, `content`, `created_at`) VALUES
(5, 4, NULL, 2, 'ahmed mohsen', 'commentaire', '2026-12-08 11:24:09'),
(6, 4, 5, 2, 'ahmed mohsen', 'hhhhh', '2026-12-08 11:24:14'),
(7, 4, NULL, 2, 'ahmed mohsen', 'cest pas vrai', '2026-12-08 12:52:25'),
(8, 4, 7, 3, 'medecin wejiha', 'oui', '2026-12-08 13:00:03'),
(9, 5, NULL, 5, 'sara hjel', 'ya quoi?', '2026-12-08 13:30:21'),
(10, 4, 7, 5, 'sara hjel', 'oui', '2026-12-08 13:38:22'),
(11, 5, 9, 5, 'sara hjel', 'oui oui vrai', '2026-12-08 13:43:24'),
(12, 6, NULL, 5, 'sara hjel', 'jbjhgh', '2026-12-08 14:49:31'),
(14, 5, 9, 5, 'sara hjel', 'hahahahaha', '2026-12-08 21:49:13'),
(15, 4, 5, 5, 'sara hjel', 'nonnn', '2026-12-08 21:49:45'),
(16, 7, NULL, 3, 'medecin wejiha', 'jncjbcbjdsbcjhs', '2026-12-08 22:59:19'),
(17, 9, NULL, 2, 'ahmed mohsen', 'kjdsncds,', '2026-12-09 01:36:28');

-- --------------------------------------------------------

--
-- Structure de la table `forum_comment_reports`
--

CREATE TABLE `forum_comment_reports` (
  `id` int(11) NOT NULL,
  `comment_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `reporter_name` varchar(255) NOT NULL,
  `reason` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_comment_reports`
--

INSERT INTO `forum_comment_reports` (`id`, `comment_id`, `user_id`, `reporter_name`, `reason`, `status`, `created_at`) VALUES
(1, 12, 1, 'Anatomia Admin', 'bad words and scams', 'processed', '2026-12-08 20:57:15');

-- --------------------------------------------------------

--
-- Structure de la table `forum_favorites`
--

CREATE TABLE `forum_favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `post_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_favorites`
--

INSERT INTO `forum_favorites` (`id`, `user_id`, `post_id`, `created_at`) VALUES
(1, 2, 7, '2026-12-09 00:11:17'),
(3, 2, 5, '2026-12-09 01:48:10'),
(4, 3, 9, '2026-12-09 03:23:49');

-- --------------------------------------------------------

--
-- Structure de la table `forum_likes`
--

CREATE TABLE `forum_likes` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `member_name` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_likes`
--

INSERT INTO `forum_likes` (`id`, `post_id`, `user_id`, `member_name`, `created_at`) VALUES
(1, 1, 2, 'ahmed mohsen', '2026-12-07 20:10:58'),
(2, 2, 2, 'ahmed mohsen', '2026-12-07 20:15:54'),
(4, 5, 3, 'medecin wejiha', '2026-12-08 13:15:52'),
(5, 6, 1, 'Anatomia Admin', '2026-12-08 13:27:40'),
(6, 4, 2, 'ahmed mohsen', '2026-12-08 21:54:18'),
(7, 7, 2, 'ahmed mohsen', '2026-12-09 00:09:03'),
(8, 8, 1, 'Anatomia Admin', '2026-12-09 02:08:50');

-- --------------------------------------------------------

--
-- Structure de la table `forum_posts`
--

CREATE TABLE `forum_posts` (
  `id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `author_name` varchar(200) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `status` enum('active','hidden','deleted') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_posts`
--

INSERT INTO `forum_posts` (`id`, `user_id`, `author_name`, `title`, `content`, `status`, `created_at`, `updated_at`, `image_path`) VALUES
(1, 2, 'ahmed mohsen', 'test', 'testestestest', 'deleted', '2026-12-07 20:10:49', '2026-12-08 13:26:00', NULL),
(2, 2, 'ahmed mohsen', 'test 2', 'hello world!', 'deleted', '2026-12-07 20:15:52', '2026-12-08 13:25:55', NULL),
(3, 2, 'ahmed mohsen', 'test photo1', 'cest une juste test', 'deleted', '2026-12-08 10:52:09', '2026-12-08 10:52:38', 'uploads/forum/6e9d45716b3bac05f9fc1379fb88b5be.png'),
(4, 2, 'ahmed mohsen', 'test photo', 'prends soin de toi!', 'deleted', '2026-12-08 10:54:24', '2026-12-08 21:54:54', 'uploads/forum/259f2beef1d26af6bcdb43e7746248a3.png'),
(5, 3, 'medecin wejiha', 'pour avoir une bonne santé', 'manger 5 fruits et legumes chaque jour', 'active', '2026-12-08 13:15:49', '2026-12-08 13:15:49', 'uploads/forum/626b57dd6bda18e3a93877179b6b91c0.jpg'),
(6, 1, 'Anatomia Admin', 'admin anatomia', 'chers utilisateurs nous sommes ladmin anatomia !', 'active', '2026-12-08 13:27:34', '2026-12-08 13:27:34', NULL),
(7, 2, 'ahmed mohsen', 'testtt', 'hjhghgffdghfjyfytrdtyd', 'deleted', '2026-12-08 22:18:24', '2026-12-09 01:51:28', NULL),
(8, 3, 'medecin wejiha', 'quelque chose', 'hghjghgftgfjutiytutrduytg', 'active', '2026-12-09 00:36:08', '2026-12-09 00:36:08', NULL),
(9, 2, 'ahmed mohsen', 'hjbjhdbcjhnd', 'jksnd,nskd js;db;jnds', 'active', '2026-12-09 01:36:20', '2026-12-09 01:36:20', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `forum_reports`
--

CREATE TABLE `forum_reports` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `reporter_name` varchar(200) NOT NULL,
  `reason` varchar(500) NOT NULL,
  `status` enum('pending','processed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `forum_reports`
--

INSERT INTO `forum_reports` (`id`, `post_id`, `user_id`, `reporter_name`, `reason`, `status`, `created_at`) VALUES
(1, 1, 3, 'medecin wejiha', 'contenu mal fait', 'pending', '2026-12-07 20:20:22');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `actor_id` int(10) UNSIGNED DEFAULT NULL,
  `comment_id` int(11) DEFAULT NULL,
  `post_id` int(11) DEFAULT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `actor_id`, `comment_id`, `post_id`, `message`, `is_read`, `created_at`) VALUES
(1, 2, 5, 15, NULL, 'sara hjel a répondu à votre commentaire.', 1, '2026-12-08 21:49:45'),
(2, 2, 3, 16, NULL, 'medecin wejiha a commenté votre publication.', 1, '2026-12-08 22:59:19'),
(3, 3, 1, NULL, 8, 'Anatomia Admin a aimé votre publication.', 1, '2026-12-09 02:08:50');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('utilisateur','medecin','admin') NOT NULL DEFAULT 'utilisateur',
  `telephone` varchar(20) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `genre` enum('femme','homme','autre') DEFAULT NULL,
  `taille` decimal(5,1) DEFAULT NULL,
  `poids` decimal(5,1) DEFAULT NULL,
  `specialite` varchar(150) DEFAULT NULL,
  `numero_ordre` varchar(30) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `statut_compte` enum('actif','desactive') NOT NULL DEFAULT 'actif',
  `statut_verification` enum('en_attente','verifie','refuse') DEFAULT NULL,
  `motif_refus` varchar(500) DEFAULT NULL,
  `verifie_par` int(10) UNSIGNED DEFAULT NULL,
  `verifie_le` datetime DEFAULT NULL,
  `justificatif_fichier` varchar(80) DEFAULT NULL,
  `justificatif_nom` varchar(255) DEFAULT NULL,
  `justificatif_mime` varchar(100) DEFAULT NULL,
  `tentatives_echec` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `verrouille_jusqua` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `photo_profil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `nom`, `prenom`, `email`, `password`, `role`, `telephone`, `date_naissance`, `genre`, `taille`, `poids`, `specialite`, `numero_ordre`, `ville`, `bio`, `statut_compte`, `statut_verification`, `motif_refus`, `verifie_par`, `verifie_le`, `justificatif_fichier`, `justificatif_nom`, `justificatif_mime`, `tentatives_echec`, `verrouille_jusqua`, `created_at`, `updated_at`, `photo_profil`) VALUES
(1, 'Admin', 'Anatomia', 'admin@anatomia.tn', '$2y$10$KUugITUgTT6zXlGFAYyxGuwu36O1Q71LRqu42l7jzZX7jIOjiZRkm', 'admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'actif', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-07 19:13:01', '2026-12-07 19:13:01', NULL),
(2, 'mohsen', 'ahmed', 'test@gmail.com', '$2y$10$D1vu3H.3eG/cI39nByFPHOdHRwrXTPG0FRfQf5.8RD4b7Ds7oMA4i', 'utilisateur', '+21652542215', '2003-01-15', 'homme', 185.8, 82.4, NULL, NULL, NULL, NULL, 'actif', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-07 20:09:16', '2026-12-08 22:17:59', '7e9742fc2fbda28f40d14a989b2af763.jpg'),
(3, 'wejiha', 'medecin', 'wejiha@gmail.tn', '$2y$10$7XZMJb1hePRRS0oh7.eNKeGaVrMEM99bl11TmLNE3BQiOGz1FrEXS', 'medecin', '55454124', '2005-06-08', 'femme', NULL, NULL, 'Gynécologie', '1542', 'ariana', 'anythi,g', 'actif', 'verifie', NULL, 1, '2026-12-08 14:23:38', '92aa690760ef523088e766221ee796e5.png', 'Capture décran 2026-11-11 190434.png', 'image/png', 0, NULL, '2026-12-07 20:19:24', '2026-12-09 00:35:10', 'eb131b0b00634116d34bec873224442e.webp'),
(4, 'mhemdi', 'ahmed', 'drahmed@gmail.com', '$2y$10$k/yyDQdmT.69Nfzj2Ci2YuKDkayPiNP4dRGHMkFl5p9IpgZX2MaGe', 'medecin', '56987895', '1996-02-01', 'homme', NULL, NULL, 'Médecine générale', '6587', 'tunis', 'hghgfgh', 'actif', 'en_attente', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-08 13:25:22', '2026-12-08 13:25:22', NULL),
(5, 'hjel', 'sara', 'sara@gmail.com', '$2y$10$jWg6koK3XreHUZe5KgrgTO4vWN9hMjovVxjUD63yoI1fifrtZDuyS', 'utilisateur', '55658875', '2009-06-10', 'femme', 165.0, 55.0, NULL, NULL, NULL, NULL, 'actif', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-08 13:29:49', '2026-12-08 13:29:49', NULL),
(6, 'Anatomia', 'Admin', 'admin@gmail.com', '$2y$10$iBQsenJ4Np9.wO/O5ROgNOEMpa6dboJW5QvEK/EGgq6cWNahWhxmS', 'admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'actif', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-09 03:14:13', '2026-12-09 03:14:13', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `forum_comments`
--
ALTER TABLE `forum_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_comments_user` (`user_id`),
  ADD KEY `idx_comments_post` (`post_id`),
  ADD KEY `idx_parent_comment_id` (`parent_comment_id`);

--
-- Index pour la table `forum_comment_reports`
--
ALTER TABLE `forum_comment_reports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_comment_report` (`comment_id`,`user_id`),
  ADD KEY `fk_comment_reports_user` (`user_id`);

--
-- Index pour la table `forum_favorites`
--
ALTER TABLE `forum_favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_post` (`user_id`,`post_id`),
  ADD KEY `fk_favorite_post` (`post_id`);

--
-- Index pour la table `forum_likes`
--
ALTER TABLE `forum_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_like` (`post_id`,`user_id`),
  ADD KEY `fk_likes_user` (`user_id`);

--
-- Index pour la table `forum_posts`
--
ALTER TABLE `forum_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_posts_user` (`user_id`),
  ADD KEY `idx_posts_status` (`status`);

--
-- Index pour la table `forum_reports`
--
ALTER TABLE `forum_reports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_report` (`post_id`,`user_id`),
  ADD KEY `fk_reports_user` (`user_id`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `actor_id` (`actor_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `fk_notif_post` (`post_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_numero_ordre` (`numero_ordre`),
  ADD KEY `idx_users_role` (`role`),
  ADD KEY `idx_users_verification` (`statut_verification`),
  ADD KEY `idx_users_verifie_par` (`verifie_par`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `forum_comments`
--
ALTER TABLE `forum_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT pour la table `forum_comment_reports`
--
ALTER TABLE `forum_comment_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `forum_favorites`
--
ALTER TABLE `forum_favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `forum_likes`
--
ALTER TABLE `forum_likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `forum_posts`
--
ALTER TABLE `forum_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `forum_reports`
--
ALTER TABLE `forum_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `forum_comments`
--
ALTER TABLE `forum_comments`
  ADD CONSTRAINT `fk_comments_post` FOREIGN KEY (`post_id`) REFERENCES `forum_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_parent_comment` FOREIGN KEY (`parent_comment_id`) REFERENCES `forum_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `forum_comment_reports`
--
ALTER TABLE `forum_comment_reports`
  ADD CONSTRAINT `fk_comment_reports_comment` FOREIGN KEY (`comment_id`) REFERENCES `forum_comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_comment_reports_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `forum_favorites`
--
ALTER TABLE `forum_favorites`
  ADD CONSTRAINT `fk_favorite_post` FOREIGN KEY (`post_id`) REFERENCES `forum_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_favorite_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `forum_likes`
--
ALTER TABLE `forum_likes`
  ADD CONSTRAINT `fk_likes_post` FOREIGN KEY (`post_id`) REFERENCES `forum_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_likes_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `forum_posts`
--
ALTER TABLE `forum_posts`
  ADD CONSTRAINT `fk_posts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `forum_reports`
--
ALTER TABLE `forum_reports`
  ADD CONSTRAINT `fk_reports_post` FOREIGN KEY (`post_id`) REFERENCES `forum_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reports_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_post` FOREIGN KEY (`post_id`) REFERENCES `forum_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifications_ibfk_3` FOREIGN KEY (`comment_id`) REFERENCES `forum_comments` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_verifie_par` FOREIGN KEY (`verifie_par`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
