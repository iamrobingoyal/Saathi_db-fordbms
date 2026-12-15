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
-- Table structure for table `financialtransaction`
--

DROP TABLE IF EXISTS `financialtransaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `financialtransaction` (
  `TransactionID` int NOT NULL AUTO_INCREMENT,
  `AccountID` int NOT NULL,
  `TransferID` int DEFAULT NULL,
  `TransactionType` varchar(6) NOT NULL,
  `TransactionAmount` decimal(12,2) NOT NULL,
  `TransactionDateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TransactionCategory` varchar(20) NOT NULL,
  `TransactionDescription` varchar(255) DEFAULT NULL,
  `TransactionStatus` varchar(10) NOT NULL DEFAULT 'Successful',
  PRIMARY KEY (`TransactionID`),
  UNIQUE KEY `TransferID` (`TransferID`),
  KEY `AccountID` (`AccountID`),
  CONSTRAINT `financialtransaction_ibfk_1` FOREIGN KEY (`AccountID`) REFERENCES `financialaccount` (`AccountID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `financialtransaction_ibfk_2` FOREIGN KEY (`TransferID`) REFERENCES `moneytransfer` (`TransferID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `financialtransaction_chk_1` CHECK ((`TransactionType` in (_cp850'Credit',_cp850'Debit'))),
  CONSTRAINT `financialtransaction_chk_2` CHECK ((`TransactionAmount` > 0)),
  CONSTRAINT `financialtransaction_chk_3` CHECK ((`TransactionCategory` in (_cp850'Income',_cp850'Shopping',_cp850'Bills',_cp850'Transfer',_cp850'Recharge'))),
  CONSTRAINT `financialtransaction_chk_4` CHECK ((`TransactionStatus` in (_cp850'Successful',_cp850'Failed',_cp850'Pending')))
) ENGINE=InnoDB AUTO_INCREMENT=403 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financialtransaction`
--

LOCK TABLES `financialtransaction` WRITE;
/*!40000 ALTER TABLE `financialtransaction` DISABLE KEYS */;
INSERT INTO `financialtransaction` VALUES (401,101,301,'Debit',500.00,'2026-11-17 04:52:11','Transfer','Simulated transfer to Ravi','Successful'),(402,101,302,'Debit',100.00,'2026-12-09 23:04:20','Transfer','Successful transfer: SAATHI-P4-TEST-001','Successful');
/*!40000 ALTER TABLE `financialtransaction` ENABLE KEYS */;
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
