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
-- Table structure for table `safetyscenario`
--

DROP TABLE IF EXISTS `safetyscenario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `safetyscenario` (
  `ScenarioID` int NOT NULL AUTO_INCREMENT,
  `ScenarioTitle` varchar(150) NOT NULL,
  `ScamCategory` varchar(50) NOT NULL,
  `ScenarioDescription` text NOT NULL,
  `RecommendedAction` text NOT NULL,
  `RiskLevel` varchar(6) NOT NULL,
  `ScenarioStatus` varchar(10) NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`ScenarioID`),
  CONSTRAINT `safetyscenario_chk_1` CHECK ((`RiskLevel` in (_cp850'Low',_cp850'Medium',_cp850'High'))),
  CONSTRAINT `safetyscenario_chk_2` CHECK ((`ScenarioStatus` in (_cp850'Active',_cp850'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=702 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `safetyscenario`
--

LOCK TABLES `safetyscenario` WRITE;
/*!40000 ALTER TABLE `safetyscenario` DISABLE KEYS */;
INSERT INTO `safetyscenario` VALUES (701,'Fake OTP Call','OTP','Caller asks for OTP','Never share OTP','High','Active');
/*!40000 ALTER TABLE `safetyscenario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 17:50:02
