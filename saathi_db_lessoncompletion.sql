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
-- Table structure for table `lessoncompletion`
--

DROP TABLE IF EXISTS `lessoncompletion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessoncompletion` (
  `CompletionID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `LessonID` int NOT NULL,
  `CompletionDate` datetime DEFAULT NULL,
  `CompletionStatus` varchar(15) NOT NULL DEFAULT 'In Progress',
  `ProgressPercentage` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`CompletionID`),
  UNIQUE KEY `UserID` (`UserID`,`LessonID`),
  KEY `LessonID` (`LessonID`),
  CONSTRAINT `lessoncompletion_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `lessoncompletion_ibfk_2` FOREIGN KEY (`LessonID`) REFERENCES `learninglesson` (`LessonID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `lessoncompletion_chk_1` CHECK ((`CompletionStatus` in (_cp850'In Progress',_cp850'Completed'))),
  CONSTRAINT `lessoncompletion_chk_2` CHECK ((`ProgressPercentage` between 0 and 100)),
  CONSTRAINT `lessoncompletion_chk_3` CHECK (((`CompletionStatus` <> _cp850'Completed') or (`ProgressPercentage` = 100)))
) ENGINE=InnoDB AUTO_INCREMENT=603 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessoncompletion`
--

LOCK TABLES `lessoncompletion` WRITE;
/*!40000 ALTER TABLE `lessoncompletion` DISABLE KEYS */;
INSERT INTO `lessoncompletion` VALUES (601,1,501,'2026-11-17 04:52:57','Completed',100),(602,2,502,NULL,'In Progress',40);
/*!40000 ALTER TABLE `lessoncompletion` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 17:50:00
