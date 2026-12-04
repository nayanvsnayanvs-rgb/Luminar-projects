-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: flowers
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(255) DEFAULT NULL,
  `id` bigint DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=503 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (452,'Nayan','9645-668-234',NULL),(502,'Kichu','9895-262-346',NULL);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_seq`
--

DROP TABLE IF EXISTS `customer_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_seq`
--

LOCK TABLES `customer_seq` WRITE;
/*!40000 ALTER TABLE `customer_seq` DISABLE KEYS */;
INSERT INTO `customer_seq` VALUES (601);
/*!40000 ALTER TABLE `customer_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flower_rate_details`
--

DROP TABLE IF EXISTS `flower_rate_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flower_rate_details` (
  `flower_rate_id` bigint NOT NULL AUTO_INCREMENT,
  `flower_id` bigint NOT NULL,
  `flower_date` date NOT NULL,
  `flower_rate` double NOT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`flower_rate_id`),
  KEY `fk_rate_flowername_idx` (`flower_id`),
  CONSTRAINT `fk_rate_flowername` FOREIGN KEY (`flower_id`) REFERENCES `flowername` (`flower_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flower_rate_details`
--

LOCK TABLES `flower_rate_details` WRITE;
/*!40000 ALTER TABLE `flower_rate_details` DISABLE KEYS */;
INSERT INTO `flower_rate_details` VALUES (8,653,'2026-12-04',10,3),(9,702,'2026-12-03',100,52);
/*!40000 ALTER TABLE `flower_rate_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flower_rate_details_seq`
--

DROP TABLE IF EXISTS `flower_rate_details_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flower_rate_details_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flower_rate_details_seq`
--

LOCK TABLES `flower_rate_details_seq` WRITE;
/*!40000 ALTER TABLE `flower_rate_details_seq` DISABLE KEYS */;
INSERT INTO `flower_rate_details_seq` VALUES (151);
/*!40000 ALTER TABLE `flower_rate_details_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flowername`
--

DROP TABLE IF EXISTS `flowername`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flowername` (
  `flower_id` bigint NOT NULL,
  `flower_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`flower_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flowername`
--

LOCK TABLES `flowername` WRITE;
/*!40000 ALTER TABLE `flowername` DISABLE KEYS */;
INSERT INTO `flowername` VALUES (552,NULL),(602,NULL),(652,'rose'),(653,'rose'),(702,'Sunflower');
/*!40000 ALTER TABLE `flowername` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flowername_seq`
--

DROP TABLE IF EXISTS `flowername_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flowername_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flowername_seq`
--

LOCK TABLES `flowername_seq` WRITE;
/*!40000 ALTER TABLE `flowername_seq` DISABLE KEYS */;
INSERT INTO `flowername_seq` VALUES (801);
/*!40000 ALTER TABLE `flowername_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` bigint NOT NULL,
  `payment_date` datetime(6) DEFAULT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_payment_salesmain_idx` (`sale_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (11,203,'2026-12-04 00:00:00.000000','Card',253),(12,252,'2026-12-03 00:00:00.000000','UPI',302);
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_seq`
--

DROP TABLE IF EXISTS `payment_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_seq`
--

LOCK TABLES `payment_seq` WRITE;
/*!40000 ALTER TABLE `payment_seq` DISABLE KEYS */;
INSERT INTO `payment_seq` VALUES (401);
/*!40000 ALTER TABLE `payment_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_main_details`
--

DROP TABLE IF EXISTS `sales_main_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_main_details` (
  `sales_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` bigint NOT NULL,
  `bill_no` int NOT NULL,
  `sales_date` datetime(6) DEFAULT NULL,
  `sales_total_amount` double NOT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`sales_id`,`id`),
  KEY `fk_sales_customer_idx` (`customer_id`),
  CONSTRAINT `fk_sales_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_main_details`
--

LOCK TABLES `sales_main_details` WRITE;
/*!40000 ALTER TABLE `sales_main_details` DISABLE KEYS */;
INSERT INTO `sales_main_details` VALUES (7,452,0,'2026-12-04 00:00:00.000000',0,203),(8,502,0,'2026-12-03 00:00:00.000000',0,252);
/*!40000 ALTER TABLE `sales_main_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_main_details_seq`
--

DROP TABLE IF EXISTS `sales_main_details_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_main_details_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_main_details_seq`
--

LOCK TABLES `sales_main_details_seq` WRITE;
/*!40000 ALTER TABLE `sales_main_details_seq` DISABLE KEYS */;
INSERT INTO `sales_main_details_seq` VALUES (351);
/*!40000 ALTER TABLE `sales_main_details_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_sub_item_details`
--

DROP TABLE IF EXISTS `sales_sub_item_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_sub_item_details` (
  `sales_item_id` int NOT NULL AUTO_INCREMENT,
  `flower_id` bigint NOT NULL,
  `flower_quantity` decimal(38,2) DEFAULT NULL,
  `flower_rate` double NOT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`sales_item_id`),
  KEY `FK7f8rpgaonuc3pda7vu2ma2moa` (`flower_id`),
  CONSTRAINT `FK7f8rpgaonuc3pda7vu2ma2moa` FOREIGN KEY (`flower_id`) REFERENCES `flowername` (`flower_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_sub_item_details`
--

LOCK TABLES `sales_sub_item_details` WRITE;
/*!40000 ALTER TABLE `sales_sub_item_details` DISABLE KEYS */;
INSERT INTO `sales_sub_item_details` VALUES (4,653,200.00,2000,53),(5,702,10.00,1000,102);
/*!40000 ALTER TABLE `sales_sub_item_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_sub_item_details_seq`
--

DROP TABLE IF EXISTS `sales_sub_item_details_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_sub_item_details_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_sub_item_details_seq`
--

LOCK TABLES `sales_sub_item_details_seq` WRITE;
/*!40000 ALTER TABLE `sales_sub_item_details_seq` DISABLE KEYS */;
INSERT INTO `sales_sub_item_details_seq` VALUES (201);
/*!40000 ALTER TABLE `sales_sub_item_details_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `stock_id` int NOT NULL AUTO_INCREMENT,
  `flower_id` bigint NOT NULL,
  `stock_quantity` decimal(38,2) DEFAULT NULL,
  `stock_status` varchar(255) DEFAULT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`stock_id`),
  KEY `f_idx` (`flower_id`),
  CONSTRAINT `fk_stock_flowername` FOREIGN KEY (`flower_id`) REFERENCES `flowername` (`flower_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES (9,653,200.00,'Available',303),(10,702,10.00,'Available',352);
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_seq`
--

DROP TABLE IF EXISTS `stock_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_seq`
--

LOCK TABLES `stock_seq` WRITE;
/*!40000 ALTER TABLE `stock_seq` DISABLE KEYS */;
INSERT INTO `stock_seq` VALUES (451);
/*!40000 ALTER TABLE `stock_seq` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 11:44:38
