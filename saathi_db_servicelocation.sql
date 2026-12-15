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
-- Table structure for table `servicelocation`
--

DROP TABLE IF EXISTS `servicelocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicelocation` (
  `LocationID` int NOT NULL AUTO_INCREMENT,
  `LocationName` varchar(150) NOT NULL,
  `LocationType` varchar(12) NOT NULL,
  `Latitude` decimal(9,6) NOT NULL,
  `Longitude` decimal(9,6) NOT NULL,
  `BuildingOrArea` varchar(150) NOT NULL,
  `City` varchar(60) NOT NULL,
  `State` varchar(60) NOT NULL,
  `PostalCode` char(6) NOT NULL,
  `ServiceStatus` varchar(10) NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`LocationID`),
  CONSTRAINT `servicelocation_chk_1` CHECK ((`LocationType` in (_cp850'ATM',_cp850'Bank',_cp850'CSC',_cp850'Post Office'))),
  CONSTRAINT `servicelocation_chk_2` CHECK ((`Latitude` between -(90) and 90)),
  CONSTRAINT `servicelocation_chk_3` CHECK ((`Longitude` between -(180) and 180)),
  CONSTRAINT `servicelocation_chk_4` CHECK (regexp_like(`PostalCode`,_cp850'^[1-9][0-9]{5}$')),
  CONSTRAINT `servicelocation_chk_5` CHECK ((`ServiceStatus` in (_cp850'Active',_cp850'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=1102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicelocation`
--

LOCK TABLES `servicelocation` WRITE;
/*!40000 ALTER TABLE `servicelocation` DISABLE KEYS */;
INSERT INTO `servicelocation` VALUES (1101,'Central CSC','CSC',30.484000,76.594000,'Main Market','Rajpura','Punjab','140401','Active');
/*!40000 ALTER TABLE `servicelocation` ENABLE KEYS */;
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
