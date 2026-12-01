CREATE DATABASE  IF NOT EXISTS `laptops_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `laptops_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: laptops_db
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
-- Table structure for table `device_records`
--

DROP TABLE IF EXISTS `device_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `device_records` (
  `device_id` int NOT NULL AUTO_INCREMENT,
  `serial_number` varchar(100) NOT NULL,
  `type_device` varchar(60) NOT NULL,
  `brand` varchar(45) NOT NULL,
  `ram_cap` int NOT NULL,
  `storage` int NOT NULL,
  `processor` varchar(45) NOT NULL,
  `os` varchar(45) NOT NULL,
  `date_bought` date NOT NULL,
  `warranty_date` date NOT NULL,
  `date_received` date NOT NULL,
  `school_id` int NOT NULL,
  PRIMARY KEY (`device_id`),
  UNIQUE KEY `device_id_UNIQUE` (`device_id`),
  KEY `school_id_idx` (`school_id`),
  CONSTRAINT `school_id` FOREIGN KEY (`school_id`) REFERENCES `school_records` (`school_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_records`
--

LOCK TABLES `device_records` WRITE;
/*!40000 ALTER TABLE `device_records` DISABLE KEYS */;
INSERT INTO `device_records` VALUES
(1,'7K9M2P4 ','Laptop','HP',8,256,'Intel Core / Core Ultra','Windows 11','2026-10-17','2028-10-14','2026-11-06',2),
(2,'D4CE0460D0G ','Laptop','Lenovo',9,256,'Intel Core','Windows 11','2026-11-11','2028-10-29','2026-11-17',4),
(3,'4CE0460D0G ','Laptop','Lenovo',10,256,'Intel Core','Windows 11','2026-10-11','2028-10-29','2026-11-17',4);
/*!40000 ALTER TABLE `device_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintain_records`
--

DROP TABLE IF EXISTS `maintain_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintain_records` (
  `maintenance_id` int NOT NULL AUTO_INCREMENT,
  `device_id` int NOT NULL,
  `date_checked` date NOT NULL,
  `problem_des` varchar(255) NOT NULL,
  `issue_category` varchar(100) NOT NULL,
  `status` varchar(45) NOT NULL,
  `date_resolved` date DEFAULT NULL,
  `tech_service_provider` varchar(100) NOT NULL,
  `remarks` varchar(100) NOT NULL,
  PRIMARY KEY (`maintenance_id`),
  KEY `device_id_idx` (`device_id`),
  CONSTRAINT `fk_device_id` FOREIGN KEY (`device_id`) REFERENCES `device_records` (`device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintain_records`
--

LOCK TABLES `maintain_records` WRITE;
/*!40000 ALTER TABLE `maintain_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `maintain_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reqs_records`
--

DROP TABLE IF EXISTS `reqs_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reqs_records` (
  `assess_id` int NOT NULL AUTO_INCREMENT,
  `prevAssess_date` date DEFAULT NULL,
  `newAssess_date` date NOT NULL,
  `device_id` int NOT NULL,
  `required_ram_cap` int NOT NULL,
  `required_storage` int NOT NULL,
  `required_processor` varchar(60) NOT NULL,
  `required_os` varchar(60) NOT NULL,
  `assessment_result` enum('Pass','Fail') NOT NULL,
  PRIMARY KEY (`assess_id`),
  KEY `device_id_idx` (`device_id`),
  CONSTRAINT `device_id` FOREIGN KEY (`device_id`) REFERENCES `device_records` (`device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reqs_records`
--

LOCK TABLES `reqs_records` WRITE;
/*!40000 ALTER TABLE `reqs_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `reqs_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `school_records`
--

DROP TABLE IF EXISTS `school_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_records` (
  `school_id` int NOT NULL AUTO_INCREMENT,
  `school_name` varchar(60) NOT NULL,
  `location` varchar(60) NOT NULL,
  `region` varchar(45) NOT NULL,
  `quantity_devices` int NOT NULL,
  `date_received` date NOT NULL,
  PRIMARY KEY (`school_id`),
  UNIQUE KEY `school_id_UNIQUE` (`school_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_records`
--

LOCK TABLES `school_records` WRITE;
/*!40000 ALTER TABLE `school_records` DISABLE KEYS */;
INSERT INTO `school_records` VALUES
(1,'Dagupan City National High School','Dagupan City','Region I',72,'2026-11-09'),
(2,'Lumbocan National High School','Butuan City','Caraga Region',80,'2026-11-01'),
(4,'Maria Integrated School','Siquijor','Region VII',75,'2026-11-06'),
(5,'Amparo National High School','Butuan City','Caraga Region',100,'2026-11-17');
/*!40000 ALTER TABLE `school_records` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30  9:34:35
