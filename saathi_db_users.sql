-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: saathi_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `MiddleName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `PhoneNumber` char(10) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `RegistrationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `AccountStatus` varchar(10) NOT NULL DEFAULT 'Active',
  `PreferredLanguage` varchar(30) NOT NULL DEFAULT 'English',
  `DarkModePreference` tinyint(1) NOT NULL DEFAULT '0',
  `HighContrastPreference` tinyint(1) NOT NULL DEFAULT '0',
  `FontScale` decimal(3,2) NOT NULL DEFAULT '1.00',
  `VoiceModePreference` tinyint(1) NOT NULL DEFAULT '0',
  `NotificationPreference` varchar(10) NOT NULL DEFAULT 'All',
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `PhoneNumber` (`PhoneNumber`),
  CONSTRAINT `users_chk_1` CHECK ((`Email` like _cp850'_%@_%._%')),
  CONSTRAINT `users_chk_2` CHECK (regexp_like(`PhoneNumber`,_cp850'^[6-9][0-9]{9}$')),
  CONSTRAINT `users_chk_3` CHECK ((`AccountStatus` in (_cp850'Active',_cp850'Inactive',_cp850'Blocked'))),
  CONSTRAINT `users_chk_4` CHECK ((`FontScale` between 0.80 and 2.00)),
  CONSTRAINT `users_chk_5` CHECK ((`NotificationPreference` in (_cp850'All',_cp850'Important',_cp850'None')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Aman',NULL,'Sharma','aman@example.com','9876543210','HASH_AMAN','2026-11-16 21:19:16','Active','Hindi',0,0,1.00,0,'All'),(2,'Neha',NULL,'Verma','neha@example.com','9876543211','HASH_NEHA','2026-11-16 21:19:16','Active','English',0,0,1.00,0,'All');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 17:50:01
