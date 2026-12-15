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
-- Table structure for table `learninglesson`
--

DROP TABLE IF EXISTS `learninglesson`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `learninglesson` (
  `LessonID` int NOT NULL AUTO_INCREMENT,
  `LessonTitle` varchar(150) NOT NULL,
  `LessonDescription` text,
  `LessonCategory` varchar(20) NOT NULL,
  `DifficultyLevel` varchar(15) NOT NULL DEFAULT 'Beginner',
  `LessonStatus` varchar(10) NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`LessonID`),
  CONSTRAINT `learninglesson_chk_1` CHECK ((trim(`LessonTitle`) <> _cp850'')),
  CONSTRAINT `learninglesson_chk_2` CHECK ((`LessonCategory` in (_cp850'UPI',_cp850'ATM',_cp850'PIN',_cp850'OTP',_cp850'Interest',_cp850'Loan',_cp850'Insurance'))),
  CONSTRAINT `learninglesson_chk_3` CHECK ((`DifficultyLevel` in (_cp850'Beginner',_cp850'Intermediate',_cp850'Advanced'))),
  CONSTRAINT `learninglesson_chk_4` CHECK ((`LessonStatus` in (_cp850'Active',_cp850'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=503 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `learninglesson`
--

LOCK TABLES `learninglesson` WRITE;
/*!40000 ALTER TABLE `learninglesson` DISABLE KEYS */;
INSERT INTO `learninglesson` VALUES (501,'UPI Safety','Learn safe UPI practices','UPI','Beginner','Active'),(502,'OTP Awareness','Never share OTPs','OTP','Beginner','Active');
/*!40000 ALTER TABLE `learninglesson` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 17:50:03
