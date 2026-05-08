CREATE DATABASE  IF NOT EXISTS `carservicesystem` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `carservicesystem`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: carservicesystem
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'Sumanth','sumanth005','car95');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_details`
--

DROP TABLE IF EXISTS `car_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_details` (
  `car_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `car_manufacturer` varchar(100) DEFAULT NULL,
  `car_make` varchar(100) DEFAULT NULL,
  `year_of_manufacture` int DEFAULT NULL,
  `vehicle_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`car_id`),
  UNIQUE KEY `vehicle_number` (`vehicle_number`),
  KEY `username` (`username`),
  CONSTRAINT `car_details_ibfk_1` FOREIGN KEY (`username`) REFERENCES `customer` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_details`
--

LOCK TABLES `car_details` WRITE;
/*!40000 ALTER TABLE `car_details` DISABLE KEYS */;
INSERT INTO `car_details` VALUES (6,'Raju123','Volkswagen','vitrus',2018,'KA - 04 - lb - 1430'),(8,'Sumo143','Audi','A5',2019,'KA04MA4444'),(9,'Sumo143','Jeep','compass',2018,'CKO63'),(10,'Sumo143','Skoda','rapid',2015,'TN01MA5670'),(11,'Sumo143','BMW','2.5',2019,'KA04VC2323'),(13,'Santhosh','Mahindra','xuv700',2023,'DL05BR2345'),(15,'Santhosh','byn','electric',2024,'TN02RY5678'),(17,'gagan123','lambo','x5',2017,'6788'),(22,'aa1','Hyundai','xuv300',2018,'876'),(23,'bb1','Volkswagen','hylex',2017,'789'),(24,'cc1','Toyota','hylex',2018,'9898'),(25,'dd1','Hyundai','create',2018,'6543'),(26,'ff2','Volkswagen','vitrus',2023,'786'),(27,'ff2','Skoda','rapid',2017,'123'),(28,'Raju123','Maruti Suzuki','800',2004,'12345'),(30,'sevanth13','Audi','A6',2014,'KA03HA8567'),(31,'sevanth13','Kia','ester',2008,'KA03HA2244'),(33,'shashank','Toyota','innova',2004,'KA04MA4441'),(34,'Raju123','Skoda','khusqa',2017,'JK560'),(36,'manu','Toyota','A6',2000,'KA03HA2240'),(37,'Raju123','Ford','ecoSport',2021,'OD456'),(38,'Raju123','Mercedes-Benz','s-class',2018,'QR1234'),(39,'Raju123','BMW','a-class',2024,'FU234'),(40,'Raju123','Maruti Suzuki','rrr',2010,'567'),(43,'Raju123','Honda','i29',2019,'KA0410'),(44,'Raju123','Renault','d',2023,'124'),(45,'Raju123','Maruti Suzuki','800',2000,'KA04TC55671');
/*!40000 ALTER TABLE `car_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `name` varchar(100) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phoneNumber` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES ('aa','aa1','hy','a@gmil.com','987654'),('bb','bb1','nn','a@gmil.com','9578003456'),('cc','cc1','xx','cc@gmail.com','78876875'),('dd','dd1','dd3','dd@gmail.com','7765656'),('ff1','ff2','ff','ff@gmail.com','87487845'),('gagan','gagan123','gugu','gagan@gmail.com','753984'),('kiran','kiran123','kiran456','kiran@gmail.com','9578003456'),('manu','manu','manu@123','manu@gmail.com','3698758745'),('Raju','Raju123','1234567','Raju@gmail.com','995454586'),('Santhosh','Santhosh','123','santhosh@gmail.com','997722'),('sevanth bh','sevanth13','13052004','sevanthbh@gmail.com','9035476849'),('sevanth','sevanthBH','sevanth123','sevanth@gmail.com','9850983209'),('shashank','shashank','1234','shash@gmail.com','1234567890'),('Sumanth ','Sumanthcr7','cr7','asumanth911@gmail.com','220611'),('Sumo','Sumo143','sumo143','sumo@gmail.com','8905454951'),('swapna','swapna','12345678','swapna@gmailcom','99999');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_request`
--

DROP TABLE IF EXISTS `service_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_request` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `vehicle_number` varchar(20) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `service_type` varchar(500) DEFAULT NULL,
  `requested_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `price` decimal(10,2) DEFAULT '0.00',
  `paint_color` varchar(50) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT 'Unpaid',
  PRIMARY KEY (`request_id`),
  KEY `vehicle_number` (`vehicle_number`),
  KEY `username` (`username`),
  CONSTRAINT `service_request_ibfk_1` FOREIGN KEY (`vehicle_number`) REFERENCES `car_details` (`vehicle_number`) ON DELETE CASCADE,
  CONSTRAINT `service_request_ibfk_2` FOREIGN KEY (`username`) REFERENCES `customer` (`username`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_request`
--

LOCK TABLES `service_request` WRITE;
/*!40000 ALTER TABLE `service_request` DISABLE KEYS */;
INSERT INTO `service_request` VALUES (1,'124','Raju123','AC Service & Repair, Batteries, Denting & Painting, Car Inspections','2025-07-18','In Progress',15000.00,'red','Cash after Service');
/*!40000 ALTER TABLE `service_request` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-07 17:31:20
