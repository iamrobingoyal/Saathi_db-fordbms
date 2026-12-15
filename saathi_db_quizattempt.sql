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
-- Table structure for table `quizattempt`
--

DROP TABLE IF EXISTS `quizattempt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quizattempt` (
  `AttemptID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `QuestionID` int NOT NULL,
  `SelectedAnswer` varchar(255) NOT NULL,
  `IsCorrect` tinyint(1) NOT NULL,
  `AttemptDateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ScoreAwarded` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`AttemptID`),
  KEY `UserID` (`UserID`),
  KEY `QuestionID` (`QuestionID`),
  CONSTRAINT `quizattempt_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `quizattempt_ibfk_2` FOREIGN KEY (`QuestionID`) REFERENCES `quizquestion` (`QuestionID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `quizattempt_chk_1` CHECK ((`ScoreAwarded` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=1002 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizattempt`
--

LOCK TABLES `quizattempt` WRITE;
/*!40000 ALTER TABLE `quizattempt` DISABLE KEYS */;
INSERT INTO `quizattempt` VALUES (1001,1,801,'No',1,'2026-11-17 04:53:45',10);
/*!40000 ALTER TABLE `quizattempt` ENABLE KEYS */;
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
