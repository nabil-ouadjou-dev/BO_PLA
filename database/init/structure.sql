-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: plastima
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `article_entreprise`
--

DROP TABLE IF EXISTS `article_entreprise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `article_entreprise` (
  `id_article` int(11) NOT NULL,
  `id_bo` int(11) NOT NULL,
  `Titre` text DEFAULT NULL,
  `article` text DEFAULT NULL,
  `ent0` varchar(255) DEFAULT NULL,
  `ent1` varchar(255) DEFAULT NULL,
  `ent2` varchar(255) DEFAULT NULL,
  `ent3` varchar(255) DEFAULT NULL,
  `ent4` varchar(255) DEFAULT NULL,
  `RC` varchar(50) DEFAULT NULL,
  `page` int(11) DEFAULT NULL,
  `etat` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `article_mahakim`
--

DROP TABLE IF EXISTS `article_mahakim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `article_mahakim` (
  `id_article` int(11) NOT NULL,
  `id_bo` int(11) NOT NULL,
  `Titre` text DEFAULT NULL,
  `article` text DEFAULT NULL,
  `ent1` varchar(255) DEFAULT NULL,
  `ent2` varchar(255) DEFAULT NULL,
  `ent3` varchar(255) DEFAULT NULL,
  `ent4` varchar(255) DEFAULT NULL,
  `ent5` varchar(255) DEFAULT NULL,
  `ent6` varchar(255) DEFAULT NULL,
  `etat` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id_article`,`id_bo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `articles_similarite`
--

DROP TABLE IF EXISTS `articles_similarite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `articles_similarite` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tiers_id` varchar(11) DEFAULT NULL,
  `article_id` int(11) DEFAULT NULL,
  `article_bo_id` int(11) DEFAULT NULL,
  `entite_trouvee` varchar(255) DEFAULT NULL,
  `type` enum('judiciaire','legale') DEFAULT NULL,
  `chemin` text DEFAULT NULL,
  `etat` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bulletin_officiel`
--

DROP TABLE IF EXISTS `bulletin_officiel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bulletin_officiel` (
  `id_bo` int(11) NOT NULL AUTO_INCREMENT,
  `numero_bo` bigint(20) DEFAULT NULL,
  `chemin` text DEFAULT NULL,
  `taille` float DEFAULT NULL,
  `etat` tinyint(4) DEFAULT NULL,
  `date_telechargement` date DEFAULT NULL,
  `date_publication` date DEFAULT NULL,
  PRIMARY KEY (`id_bo`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tier`
--

DROP TABLE IF EXISTS `tier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tier` (
  `ID` varchar(255) NOT NULL,
  `NOM` varchar(255) DEFAULT NULL,
  `Nom_Site` varchar(255) DEFAULT NULL,
  `ICE` varchar(255) DEFAULT NULL,
  `ICE_Site` varchar(255) DEFAULT NULL,
  `RC` varchar(255) DEFAULT NULL,
  `RC_Site` varchar(255) DEFAULT NULL,
  `etat` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `hashed_password` varchar(255) DEFAULT NULL,
  `role` enum('admin','responsable','operateur') DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-17 15:44:46
