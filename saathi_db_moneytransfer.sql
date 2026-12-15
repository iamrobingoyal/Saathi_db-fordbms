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
-- Table structure for table `moneytransfer`
--

DROP TABLE IF EXISTS `moneytransfer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `moneytransfer` (
  `TransferID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `AccountID` int NOT NULL,
  `BeneficiaryID` int NOT NULL,
  `TransferAmount` decimal(12,2) NOT NULL,
  `TransferDateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TransferStatus` varchar(10) NOT NULL DEFAULT 'Initiated',
  `TransferReference` varchar(30) NOT NULL,
  `TransferMode` varchar(20) NOT NULL DEFAULT 'UPI',
  PRIMARY KEY (`TransferID`),
  UNIQUE KEY `TransferReference` (`TransferReference`),
  KEY `UserID` (`UserID`),
  KEY `AccountID` (`AccountID`),
  KEY `BeneficiaryID` (`BeneficiaryID`),
  CONSTRAINT `moneytransfer_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `moneytransfer_ibfk_2` FOREIGN KEY (`AccountID`) REFERENCES `financialaccount` (`AccountID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `moneytransfer_ibfk_3` FOREIGN KEY (`BeneficiaryID`) REFERENCES `beneficiary` (`BeneficiaryID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `moneytransfer_chk_1` CHECK ((`TransferAmount` > 0)),
  CONSTRAINT `moneytransfer_chk_2` CHECK ((`TransferStatus` in (_cp850'Initiated',_cp850'Successful',_cp850'Failed',_cp850'Cancelled')))
) ENGINE=InnoDB AUTO_INCREMENT=303 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `moneytransfer`
--

LOCK TABLES `moneytransfer` WRITE;
/*!40000 ALTER TABLE `moneytransfer` DISABLE KEYS */;
INSERT INTO `moneytransfer` VALUES (301,1,101,201,500.00,'2026-11-17 04:51:55','Successful','SAATHI-TR-301','UPI'),(302,1,101,201,100.00,'2026-12-09 23:04:20','Successful','SAATHI-P4-TEST-001','UPI');
/*!40000 ALTER TABLE `moneytransfer` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_transfer_before_insert` BEFORE INSERT ON `moneytransfer` FOR EACH ROW BEGIN
    DECLARE v_balance DECIMAL(12,2) DEFAULT NULL;
    DECLARE v_account_user INT DEFAULT NULL;
    DECLARE v_beneficiary_user INT DEFAULT NULL;
    DECLARE v_account_status VARCHAR(10);
    DECLARE v_beneficiary_status VARCHAR(10);

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_balance = NULL;

    SELECT UserID, CurrentBalance, AccountStatus
      INTO v_account_user, v_balance, v_account_status
    FROM FinancialAccount WHERE AccountID = NEW.AccountID;

    SELECT UserID, BeneficiaryStatus
      INTO v_beneficiary_user, v_beneficiary_status
    FROM Beneficiary WHERE BeneficiaryID = NEW.BeneficiaryID;

    IF v_balance IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Source account or beneficiary does not exist';
    END IF;
    IF v_account_user <> NEW.UserID THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Source account does not belong to this user';
    END IF;
    IF v_beneficiary_user <> NEW.UserID THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Beneficiary does not belong to this user';
    END IF;
    IF v_account_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Source account is not active';
    END IF;
    IF v_beneficiary_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Beneficiary is not active';
    END IF;
    IF NEW.TransferAmount <= 0 OR NEW.TransferAmount > v_balance THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid transfer amount or insufficient balance';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_complete_successful_transfer_after_update` AFTER UPDATE ON `moneytransfer` FOR EACH ROW BEGIN
    DECLARE v_balance DECIMAL(12,2) DEFAULT NULL;

    IF OLD.TransferStatus <> 'Successful'
       AND NEW.TransferStatus = 'Successful' THEN

        SELECT CurrentBalance INTO v_balance
        FROM FinancialAccount WHERE AccountID = NEW.AccountID;

        IF v_balance IS NULL OR NEW.TransferAmount > v_balance THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Transfer cannot be completed: insufficient balance';
        END IF;

        UPDATE FinancialAccount
           SET CurrentBalance = CurrentBalance - NEW.TransferAmount
         WHERE AccountID = NEW.AccountID;

        INSERT INTO FinancialTransaction
            (AccountID, TransferID, TransactionType, TransactionAmount,
             TransactionCategory, TransactionDescription, TransactionStatus)
        VALUES
            (NEW.AccountID, NEW.TransferID, 'Debit', NEW.TransferAmount,
             'Transfer', CONCAT('Successful transfer: ', NEW.TransferReference),
             'Successful');
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 17:50:01
