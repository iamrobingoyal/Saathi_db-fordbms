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
-- Dumping events for database 'saathi_db'
--

--
-- Dumping routines for database 'saathi_db'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_account_available_balance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_account_available_balance`(p_account_id INT) RETURNS decimal(12,2)
    READS SQL DATA
BEGIN
    DECLARE v_balance DECIMAL(12,2) DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_balance = NULL;

    SELECT CurrentBalance INTO v_balance
    FROM FinancialAccount WHERE AccountID = p_account_id;

    IF v_balance IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    RETURN v_balance;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_user_total_quiz_score` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_user_total_quiz_score`(p_user_id INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_total_score INT DEFAULT 0;
    DECLARE v_user_count INT DEFAULT 0;

    SELECT COUNT(*) INTO v_user_count
    FROM Users WHERE UserID = p_user_id;

    IF v_user_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot calculate score: user does not exist';
    END IF;

    SELECT COALESCE(SUM(ScoreAwarded), 0)
      INTO v_total_score
    FROM QuizAttempt WHERE UserID = p_user_id;

    RETURN v_total_score;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cursor_open_support_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cursor_open_support_tickets`()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_ticket_id INT;
    DECLARE v_user_id INT;
    DECLARE v_subject VARCHAR(150);
    DECLARE v_status VARCHAR(12);

    DECLARE cur_tickets CURSOR FOR
        SELECT TicketID, UserID, TicketSubject, TicketStatus
        FROM SupportTicket
        WHERE TicketStatus IN ('Open', 'In Progress')
        ORDER BY RaisedDateTime;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS tmp_open_ticket_report;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS tmp_open_ticket_report;
    CREATE TEMPORARY TABLE tmp_open_ticket_report (
        TicketID INT, UserID INT,
        TicketSubject VARCHAR(150), TicketStatus VARCHAR(12)
    );

    OPEN cur_tickets;
    ticket_loop: LOOP
        FETCH cur_tickets INTO v_ticket_id, v_user_id, v_subject, v_status;
        IF v_done = 1 THEN
            LEAVE ticket_loop;
        END IF;
        INSERT INTO tmp_open_ticket_report
        VALUES (v_ticket_id, v_user_id, v_subject, v_status);
    END LOOP;
    CLOSE cur_tickets;

    SELECT * FROM tmp_open_ticket_report ORDER BY TicketID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cursor_user_quiz_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cursor_user_quiz_report`()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_user_id INT;
    DECLARE v_first_name VARCHAR(50);
    DECLARE v_total_score INT DEFAULT 0;
    DECLARE v_attempt_count INT DEFAULT 0;

    DECLARE cur_users CURSOR FOR
        SELECT UserID, FirstName FROM Users ORDER BY UserID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS tmp_user_quiz_report;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS tmp_user_quiz_report;
    CREATE TEMPORARY TABLE tmp_user_quiz_report (
        UserID INT, FirstName VARCHAR(50),
        AttemptCount INT, TotalScore INT
    );

    OPEN cur_users;
    user_loop: LOOP
        FETCH cur_users INTO v_user_id, v_first_name;
        IF v_done = 1 THEN
            LEAVE user_loop;
        END IF;

        SELECT COUNT(*), COALESCE(SUM(ScoreAwarded), 0)
          INTO v_attempt_count, v_total_score
        FROM QuizAttempt WHERE UserID = v_user_id;

        INSERT INTO tmp_user_quiz_report
        VALUES (v_user_id, v_first_name, v_attempt_count, v_total_score);
    END LOOP;
    CLOSE cur_users;

    SELECT * FROM tmp_user_quiz_report ORDER BY UserID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_user_financial_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_user_financial_summary`(
    IN p_user_id INT,
    OUT p_account_count INT,
    OUT p_total_balance DECIMAL(14,2),
    OUT p_successful_transfers INT
)
BEGIN
    DECLARE v_user_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_account_count = 0;
        SET p_total_balance = 0.00;
        SET p_successful_transfers = 0;
        RESIGNAL;
    END;

    SELECT COUNT(*) INTO v_user_count
    FROM Users WHERE UserID = p_user_id;

    IF v_user_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'User does not exist';
    END IF;

    SELECT COUNT(*), COALESCE(SUM(CurrentBalance), 0.00)
      INTO p_account_count, p_total_balance
    FROM FinancialAccount WHERE UserID = p_user_id;

    SELECT COUNT(*) INTO p_successful_transfers
    FROM MoneyTransfer
    WHERE UserID = p_user_id AND TransferStatus = 'Successful';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_resolve_support_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_resolve_support_ticket`(
    IN p_ticket_id INT,
    IN p_resolution TEXT,
    OUT p_result VARCHAR(200)
)
BEGIN
    DECLARE v_ticket_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_result = 'Error: ticket could not be updated.';
        RESIGNAL;
    END;

    IF p_resolution IS NULL OR TRIM(p_resolution) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Resolution details cannot be empty';
    END IF;

    SELECT COUNT(*) INTO v_ticket_count
    FROM SupportTicket WHERE TicketID = p_ticket_id;

    IF v_ticket_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Support ticket does not exist';
    END IF;

    START TRANSACTION;
    UPDATE SupportTicket
       SET TicketStatus = 'Resolved',
           ResolutionDetails = p_resolution
     WHERE TicketID = p_ticket_id
       AND TicketStatus IN ('Open', 'In Progress');

    IF ROW_COUNT() = 0 THEN
        ROLLBACK;
        SET p_result = 'Ticket was already resolved or closed.';
    ELSE
        COMMIT;
        SET p_result = 'Support ticket resolved successfully.';
    END IF;
END ;;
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

-- Dump completed on 2026-12-14 17:50:03
