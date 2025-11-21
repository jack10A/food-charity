CREATE DATABASE  IF NOT EXISTS `food_donation` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `food_donation`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: food_donation
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `area`
--

DROP TABLE IF EXISTS `area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `area` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `zip_code` varchar(10) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `area`
--

LOCK TABLES `area` WRITE;
/*!40000 ALTER TABLE `area` DISABLE KEYS */;
INSERT INTO `area` VALUES (1,'Downtown Park','Central','12345','California','Los Angeles'),(2,'Lakeside Village','Northern','54321','New York','Buffalo'),(3,'Greenfield Estate','Western','98765','Texas','Dallas'),(4,'Blue River District','Southern','56789','Florida','Miami'),(5,'Sunset Heights','Eastern','11223','California','San Francisco'),(6,'Crystal Bay','Northern','65432','Illinois','Chicago'),(7,'Meadowbrook','Western','77654','Nevada','Las Vegas'),(8,'Hilltop Terrace','Central','88901','Colorado','Denver');
/*!40000 ALTER TABLE `area` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `comp_loc`
--

DROP TABLE IF EXISTS `comp_loc`;
/*!50001 DROP VIEW IF EXISTS `comp_loc`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `comp_loc` AS SELECT 
 1 AS `company_name`,
 1 AS `email`,
 1 AS `area_name`,
 1 AS `city`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `company`
--

DROP TABLE IF EXISTS `company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `number` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company`
--

LOCK TABLES `company` WRITE;
/*!40000 ALTER TABLE `company` DISABLE KEYS */;
INSERT INTO `company` VALUES (1,'Tech Innovators Inc.','1234567890','contact@techinnovators.com','123 Innovation Lane, San Francisco, CA'),(2,'Global Supplies Ltd.','9876543210','info@globalsupplies.com','456 Market Street, New York, NY'),(3,'Green Energy Solutions','5551234567','support@greenenergy.com','789 Solar Drive, Austin, TX'),(4,'NextGen Tech','4449876543','hello@nextgentech.com','321 Future Way, Seattle, WA'),(5,'Healthcare Partners','3336789012','care@healthpartners.com','99 Wellness Avenue, Miami, FL'),(6,'Bright Minds Corp.','2223456789','team@brightminds.com','77 Inspiration Blvd, Denver, CO'),(7,'EcoBuilders','1112345678','build@ecobuilders.com','88 Green Construction Road, Portland, OR'),(8,'Digital Horizons LLC','6668901234','contact@digitalhorizons.com','123 Cloud Lane, Chicago, IL'),(9,'Tech Innovators Inc.','1234567890','contact@techinnovators.com','123 Innovation Lane, San Francisco, CA'),(10,'Global Supplies Ltd.','9876543210','info@globalsupplies.com','456 Market Street, New York, NY'),(11,'Green Energy Solutions','5551234567','support@greenenergy.com','789 Solar Drive, Austin, TX'),(12,'NextGen Tech','4449876543','hello@nextgentech.com','321 Future Way, Seattle, WA'),(13,'Healthcare Partners','3336789012','care@healthpartners.com','99 Wellness Avenue, Miami, FL'),(14,'Bright Minds Corp.','2223456789','team@brightminds.com','77 Inspiration Blvd, Denver, CO'),(15,'EcoBuilders','1112345678','build@ecobuilders.com','88 Green Construction Road, Portland, OR'),(16,'Digital Horizons LLC','6668901234','contact@digitalhorizons.com','123 Cloud Lane, Chicago, IL');
/*!40000 ALTER TABLE `company` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donationtransaction`
--

DROP TABLE IF EXISTS `donationtransaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donationtransaction` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `quantity` int NOT NULL,
  `date_donated` date NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `donor_id` int DEFAULT NULL,
  `transportation_id` int DEFAULT NULL,
  `recipient_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_donor_id` (`donor_id`),
  KEY `fk_transportation_id` (`transportation_id`),
  KEY `fk_recipient_id` (`recipient_id`),
  KEY `fk_item_id` (`item_id`),
  CONSTRAINT `fk_donor_id` FOREIGN KEY (`donor_id`) REFERENCES `donor` (`Donor_Id`),
  CONSTRAINT `fk_item_id` FOREIGN KEY (`item_id`) REFERENCES `item` (`ID`),
  CONSTRAINT `fk_recipient_id` FOREIGN KEY (`recipient_id`) REFERENCES `recipient` (`Recipient_Id`),
  CONSTRAINT `fk_transportation_id` FOREIGN KEY (`transportation_id`) REFERENCES `transportation` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donationtransaction`
--

LOCK TABLES `donationtransaction` WRITE;
/*!40000 ALTER TABLE `donationtransaction` DISABLE KEYS */;
INSERT INTO `donationtransaction` VALUES (1,10,'2024-11-25','Completed',NULL,NULL,NULL,NULL),(2,5,'2024-11-28','Pending',NULL,NULL,NULL,NULL),(3,20,'2024-11-30','Completed',NULL,NULL,NULL,NULL),(4,15,'2024-12-01','Completed',NULL,NULL,NULL,NULL),(5,7,'2024-11-27','Pending',NULL,NULL,NULL,NULL),(6,12,'2024-12-02','Completed',NULL,NULL,NULL,NULL),(7,30,'2024-12-03','Pending',NULL,NULL,NULL,NULL),(8,25,'2024-11-29','Completed',NULL,NULL,NULL,NULL),(9,10,'2024-11-25','Completed',10,1,1,1),(10,5,'2024-11-28','Pending',176,2,2,2),(11,20,'2024-11-30','Completed',177,3,3,3),(12,15,'2024-12-01','Completed',178,4,4,4),(13,7,'2024-11-27','Pending',179,5,5,5),(14,12,'2024-12-02','Completed',180,6,6,6),(15,30,'2024-12-03','Pending',181,7,7,7),(16,25,'2024-11-29','Completed',182,8,8,8);
/*!40000 ALTER TABLE `donationtransaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donor`
--

DROP TABLE IF EXISTS `donor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor` (
  `Donor_Id` int NOT NULL AUTO_INCREMENT,
  `Donor_email` varchar(50) DEFAULT NULL,
  `D_add` varchar(100) DEFAULT NULL,
  `D_name` varchar(100) DEFAULT NULL,
  `amount` decimal(50,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `type` enum('individual','organization') DEFAULT NULL,
  PRIMARY KEY (`Donor_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donor`
--

LOCK TABLES `donor` WRITE;
/*!40000 ALTER TABLE `donor` DISABLE KEYS */;
INSERT INTO `donor` VALUES (10,'john.doe@gmail.com','123 Elm Street, NY','John Doe',250.50,'2024-12-01','individual'),(176,'jane.doe@example.com','456 Elm St, Townsville','Jane Doe',200.00,'2024-12-05','individual'),(177,'corp.donations@exampl','789 Maple Rd, Metropolis','Big Corp',5000.00,'2024-12-06','organization'),(178,'alice.smith@example.com','12 Oak Lane, Greenville','Alice Smith',500.00,'2024-11-30','individual'),(179,'bob.jones@example.com','34 Pine St, Smalltown','Bob Jones',1000.00,'2024-12-01','individual'),(180,'carol.brown@example.com','56 Maple Ave, Riverside','Carol Brown',750.50,'2024-12-02','individual'),(181,'charity.org@example.com','78 Birch Blvd, Big City','Charity Org',5000.00,'2024-12-03','organization'),(182,'corp.donations@example.com','910 Elmwood Rd, Industrial Park','Corporate Donor Co.',10000.00,'2024-12-04','organization'),(183,'helpinghands@example.com','11 Willow Way, Uptown','Helping Hands',2500.00,'2024-12-05','organization'),(184,'david.miller@example.com','100 Cherry St, Hilltown','David Miller',300.00,'2024-11-20','individual'),(185,'susan.wilson@example.com','200 Cedar Ave, Forest City','Susan Wilson',450.75,'2024-11-25','individual'),(186,'emma.jackson@example.com','15 Birch Lane, Lakeview','Emma Jackson',125.50,'2024-12-01','individual'),(187,'john.doe@example.net','500 Spruce Dr, Countryside','John Doe',800.00,'2024-12-06','individual'),(188,'nancy.carter@example.net','300 Walnut Rd, Woodland','Nancy Carter',600.00,'2024-11-28','individual'),(189,'green.planet@org.com','25 Greenway Blvd, EcoCity','Green Planet Org',15000.00,'2024-11-22','organization'),(190,'future.foundation@org.org','60 Horizon Dr, NextGen Town','Future Foundation',20000.00,'2024-11-30','organization'),(191,'food.rescue@ngo.com','85 Charity Lane, Helpville','Food Rescue NGO',5000.00,'2024-12-02','organization'),(192,'tech4good@corp.com','120 Tech Valley, Silicon Plains','Tech for Good Corp',10000.00,'2024-12-03','organization'),(193,'world.aid@nonprofit.org','150 Global Rd, International City','World Aid Nonprofit',30000.00,'2024-11-25','organization');
/*!40000 ALTER TABLE `donor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donor_phone`
--

DROP TABLE IF EXISTS `donor_phone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_phone` (
  `Phone_Id` int NOT NULL AUTO_INCREMENT,
  `Donor_Id` int NOT NULL,
  `D_phone` varchar(11) NOT NULL,
  PRIMARY KEY (`Phone_Id`),
  KEY `Donor_Id` (`Donor_Id`),
  CONSTRAINT `donor_phone_ibfk_1` FOREIGN KEY (`Donor_Id`) REFERENCES `donor` (`Donor_Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donor_phone`
--

LOCK TABLES `donor_phone` WRITE;
/*!40000 ALTER TABLE `donor_phone` DISABLE KEYS */;
INSERT INTO `donor_phone` VALUES (1,10,'12345678901'),(2,10,'98765432101'),(3,176,'23456789012'),(4,177,'34567890123'),(5,177,'45678901234'),(6,178,'56789012345'),(7,179,'67890123456'),(8,179,'78901234567'),(9,180,'89012345678'),(10,181,'90123456789'),(11,182,'12345678012'),(12,182,'23456789123'),(13,183,'34567890234'),(14,184,'45678901345'),(15,185,'56789012456'),(16,186,'67890123567'),(17,187,'78901234678'),(18,188,'89012345789'),(19,189,'90123456890'),(20,189,'12345678902'),(21,190,'23456789013'),(22,190,'34567890124'),(23,191,'45678901235'),(24,192,'56789012346'),(25,193,'67890123457'),(26,193,'78901234568');
/*!40000 ALTER TABLE `donor_phone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `goal_quantity` int DEFAULT NULL,
  `comp_id` int DEFAULT NULL,
  `address` text,
  PRIMARY KEY (`ID`),
  KEY `fk_comp_id` (`comp_id`),
  CONSTRAINT `fk_comp_id` FOREIGN KEY (`comp_id`) REFERENCES `company` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'Food Drive for the Homeless','2024-12-01','2024-12-15',500,NULL,NULL),(2,'Clothing Donation Campaign','2024-12-05','2024-12-20',1000,NULL,NULL),(3,'Toys for Tots Collection','2024-12-10','2024-12-24',800,NULL,NULL),(4,'Blood Donation Drive','2024-12-07','2024-12-14',300,NULL,NULL),(5,'Winter Coat Distribution','2024-12-15','2024-12-22',600,NULL,NULL),(6,'School Supplies Drive','2024-12-01','2024-12-15',400,NULL,NULL),(7,'Shelter Fundraiser Event','2024-12-10','2024-12-20',200,NULL,NULL),(8,'Holiday Meal Donation','2024-12-12','2024-12-18',1000,NULL,NULL),(9,'Food Drive for the Homeless','2024-12-01','2024-12-15',500,1,'123 Innovation Lane, San Francisco, CA'),(10,'Clothing Donation Campaign','2024-12-05','2024-12-20',1000,2,'456 Market Street, New York, NY'),(11,'Toys for Tots Collection','2024-12-10','2024-12-24',800,3,'789 Solar Drive, Austin, TX'),(12,'Blood Donation Drive','2024-12-07','2024-12-14',300,4,'321 Future Way, Seattle, WA'),(13,'Winter Coat Distribution','2024-12-15','2024-12-22',600,5,'99 Wellness Avenue, Miami, FL'),(14,'School Supplies Drive','2024-12-01','2024-12-15',400,6,'77 Inspiration Blvd, Denver, CO'),(15,'Shelter Fundraiser Event','2024-12-10','2024-12-20',200,7,'88 Green Construction Road, Portland, OR'),(16,'Holiday Meal Donation','2024-12-12','2024-12-18',1000,8,'123 Cloud Lane, Chicago, IL');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `comment` text,
  `rating` int DEFAULT NULL,
  `REC_ID` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_rec_id` (`REC_ID`),
  CONSTRAINT `fk_rec_id` FOREIGN KEY (`REC_ID`) REFERENCES `recipient` (`Recipient_Id`),
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,'Great service and easy to donate. Highly recommend!',5,NULL),(2,'The website is a bit slow, but overall a positive experience.',4,NULL),(3,'I had some issues with the donation process, but the support team helped quickly.',3,NULL),(4,'Wonderful initiative! Will definitely donate again.',5,NULL),(5,'The process was smooth, but I would appreciate more information about how the donations are used.',4,NULL),(6,'I encountered some errors during checkout, but it was resolved eventually.',3,NULL),(7,'Excellent platform for helping those in need. Very satisfied!',5,NULL),(8,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,NULL),(9,'Great service and easy to donate. Highly recommend!',5,1),(10,'The website is a bit slow, but overall a positive experience.',4,2),(11,'I had some issues with the donation process, but the support team helped quickly.',3,3),(12,'Wonderful initiative! Will definitely donate again.',5,4),(13,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(14,'Excellent platform for helping those in need. Very satisfied!',5,6),(15,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(16,'Very satisfied with the platform. Will donate again.',5,8),(17,'Great service and easy to donate. Highly recommend!',5,1),(18,'The website is a bit slow, but overall a positive experience.',4,2),(19,'I had some issues with the donation process, but the support team helped quickly.',3,3),(20,'Wonderful initiative! Will definitely donate again.',5,4),(21,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(22,'Excellent platform for helping those in need. Very satisfied!',5,6),(23,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(24,'Very satisfied with the platform. Will donate again.',5,8),(25,'Great service and easy to donate. Highly recommend!',5,1),(26,'The website is a bit slow, but overall a positive experience.',4,2),(27,'I had some issues with the donation process, but the support team helped quickly.',3,3),(28,'Wonderful initiative! Will definitely donate again.',5,4),(29,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(30,'Excellent platform for helping those in need. Very satisfied!',5,6),(31,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(32,'Very satisfied with the platform. Will donate again.',5,8),(33,'Great service and easy to donate. Highly recommend!',5,1),(34,'The website is a bit slow, but overall a positive experience.',4,2),(35,'I had some issues with the donation process, but the support team helped quickly.',3,3),(36,'Wonderful initiative! Will definitely donate again.',5,4),(37,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(38,'Excellent platform for helping those in need. Very satisfied!',5,6),(39,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(40,'Very satisfied with the platform. Will donate again.',5,8),(41,'Great service and easy to donate. Highly recommend!',5,1),(42,'The website is a bit slow, but overall a positive experience.',4,2),(43,'I had some issues with the donation process, but the support team helped quickly.',3,3),(44,'Wonderful initiative! Will definitely donate again.',5,4),(45,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(46,'Excellent platform for helping those in need. Very satisfied!',5,6),(47,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(48,'Very satisfied with the platform. Will donate again.',5,8),(49,'Great service and easy to donate. Highly recommend!',5,1),(50,'The website is a bit slow, but overall a positive experience.',4,2),(51,'I had some issues with the donation process, but the support team helped quickly.',3,3),(52,'Wonderful initiative! Will definitely donate again.',5,4),(53,'The process was smooth, but I would appreciate more information about how the donations are used.',4,5),(54,'Excellent platform for helping those in need. Very satisfied!',5,6),(55,'I had trouble accessing my receipt, but customer service was very helpful in resolving it.',4,7),(56,'Very satisfied with the platform. Will donate again.',5,8);
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `give`
--

DROP TABLE IF EXISTS `give`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `give` (
  `Donor_Id` int NOT NULL,
  `Company_ID` int NOT NULL,
  PRIMARY KEY (`Donor_Id`,`Company_ID`),
  KEY `fk_company` (`Company_ID`),
  CONSTRAINT `fk_company` FOREIGN KEY (`Company_ID`) REFERENCES `company` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_donor` FOREIGN KEY (`Donor_Id`) REFERENCES `donor` (`Donor_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `give`
--

LOCK TABLES `give` WRITE;
/*!40000 ALTER TABLE `give` DISABLE KEYS */;
/*!40000 ALTER TABLE `give` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item`
--

DROP TABLE IF EXISTS `item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `description` text,
  `quality` varchar(50) DEFAULT NULL,
  `request` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item`
--

LOCK TABLES `item` WRITE;
/*!40000 ALTER TABLE `item` DISABLE KEYS */;
INSERT INTO `item` VALUES (1,'Canned Beans','Food',2.50,'2025-06-01',150,'Canned beans for emergency food supply.','Good','yes'),(2,'Winter Coat','Clothing',45.99,'2024-12-31',75,'A warm winter coat for cold weather.','Excellent','no'),(3,'Toys for Children','Toys',10.00,'2025-01-15',200,'Variety of toys for kids, suitable for ages 3-10.','Good','yes'),(4,'Water Bottles','Beverages',1.99,'2026-05-01',500,'Reusable water bottles for daily use.','Fair','no'),(5,'First Aid Kit','Medical',25.00,'2025-12-31',100,'Comprehensive first aid kit for emergencies.','Excellent','yes'),(6,'Blankets','Clothing',15.99,'2024-12-01',50,'Soft and warm blankets for cold nights.','Good','no'),(7,'Canned Soup','Food',3.75,'2025-02-20',120,'Canned vegetable soup, ready to eat.','Fair','yes'),(8,'Bikes for Children','Toys',99.99,'2025-06-30',30,'Sturdy bicycles for kids aged 5-12.','Excellent','no');
/*!40000 ALTER TABLE `item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `particibate`
--

DROP TABLE IF EXISTS `particibate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `particibate` (
  `volunteer_Id` int NOT NULL,
  `event_ID` int NOT NULL,
  PRIMARY KEY (`volunteer_Id`,`event_ID`),
  KEY `fk_event` (`event_ID`),
  CONSTRAINT `fk_event` FOREIGN KEY (`event_ID`) REFERENCES `event` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_v` FOREIGN KEY (`volunteer_Id`) REFERENCES `volunteer` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `particibate`
--

LOCK TABLES `particibate` WRITE;
/*!40000 ALTER TABLE `particibate` DISABLE KEYS */;
/*!40000 ALTER TABLE `particibate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipient`
--

DROP TABLE IF EXISTS `recipient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipient` (
  `Recipient_Id` int NOT NULL AUTO_INCREMENT,
  `R_name` varchar(100) DEFAULT NULL,
  `R_phone` varchar(11) DEFAULT NULL,
  `R_add` varchar(100) DEFAULT NULL,
  `year` date DEFAULT NULL,
  `month` date DEFAULT NULL,
  `day` date DEFAULT NULL,
  `needs` text,
  PRIMARY KEY (`Recipient_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipient`
--

LOCK TABLES `recipient` WRITE;
/*!40000 ALTER TABLE `recipient` DISABLE KEYS */;
INSERT INTO `recipient` VALUES (1,'John Doe','12345678901','789 Elm Street, Springfield, IL','2024-01-01','2024-01-01','2024-01-01','Food and clothing for winter'),(2,'Jane Smith','98765432101','456 Oak Road, Madison, WI','2024-02-01','2024-02-01','2024-02-01','Shelter assistance and medical supplies'),(3,'Robert Johnson','55512345678','123 Pine Avenue, Seattle, WA','2024-03-01','2024-03-01','2024-03-01','School supplies for children'),(4,'Emily Davis','44498765432','234 Maple Street, Miami, FL','2024-04-01','2024-04-01','2024-04-01','Food, clothing, and personal hygiene products'),(5,'Michael Brown','33312345678','567 Birch Lane, Denver, CO','2024-05-01','2024-05-01','2024-05-01','Winter jackets and blankets'),(6,'Olivia Taylor','22298765432','890 Cedar Drive, Los Angeles, CA','2024-06-01','2024-06-01','2024-06-01','Emergency food and first aid kits'),(7,'James Wilson','11123456789','123 Oak Street, New York, NY','2024-07-01','2024-07-01','2024-07-01','Clothing and hygiene products for children'),(8,'Sophia Moore','77765432100','234 Elm Road, Chicago, IL','2024-08-01','2024-08-01','2024-08-01','Toys for children and school supplies');
/*!40000 ALTER TABLE `recipient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storage`
--

DROP TABLE IF EXISTS `storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `storage` (
  `location` varchar(255) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `area_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  KEY `fk_area_id` (`area_id`),
  KEY `fk_item_storage` (`item_id`),
  CONSTRAINT `fk_area_id` FOREIGN KEY (`area_id`) REFERENCES `area` (`ID`),
  CONSTRAINT `fk_item_storage` FOREIGN KEY (`item_id`) REFERENCES `item` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storage`
--

LOCK TABLES `storage` WRITE;
/*!40000 ALTER TABLE `storage` DISABLE KEYS */;
INSERT INTO `storage` VALUES ('Warehouse A, New York','canned',5000,NULL,1),('Warehouse B, Chicago','clothing',3000,NULL,2),('Warehouse C, Los Angeles','food boxes',2000,NULL,3),('Warehouse D, Miami','dehydrated',1500,NULL,4),('Warehouse E, Seattle','refrigerated',4000,NULL,5),('Warehouse F, Denver','glass jars',1000,NULL,6),('Warehouse G, San Francisco','emergency supplies',2500,NULL,7),('Warehouse H, Dallas','freeze dried',3500,NULL,8);
/*!40000 ALTER TABLE `storage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transportation`
--

DROP TABLE IF EXISTS `transportation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transportation` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `driver_name` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `address_dest` varchar(255) DEFAULT NULL,
  `availability_status` varchar(50) DEFAULT NULL,
  `license_no` int DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transportation`
--

LOCK TABLES `transportation` WRITE;
/*!40000 ALTER TABLE `transportation` DISABLE KEYS */;
INSERT INTO `transportation` VALUES (1,'John Smith','Truck','2024-12-01','789 Elm Street, Springfield, IL','Available',123456),(2,'Jane Doe','Van','2024-12-02','456 Oak Road, Madison, WI','Unavailable',987654),(3,'Robert Johnson','Bus','2024-12-03','123 Pine Avenue, Seattle, WA','Available',112233),(4,'Emily Davis','Truck','2024-12-04','234 Maple Street, Miami, FL','Available',445566),(5,'Michael Brown','Van','2024-12-05','567 Birch Lane, Denver, CO','Unavailable',778899),(6,'Olivia Taylor','Truck','2024-12-06','890 Cedar Drive, Los Angeles, CA','Available',334455),(7,'James Wilson','Bus','2024-12-07','123 Oak Street, New York, NY','Available',667788),(8,'Sophia Moore','Van','2024-12-08','234 Elm Road, Chicago, IL','Unavailable',990011);
/*!40000 ALTER TABLE `transportation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `volunteer`
--

DROP TABLE IF EXISTS `volunteer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `volunteer` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `volunteer`
--

LOCK TABLES `volunteer` WRITE;
/*!40000 ALTER TABLE `volunteer` DISABLE KEYS */;
INSERT INTO `volunteer` VALUES (1,'John Doe','john.doe@example.com'),(2,'Jane Smith','jane.smith@example.com'),(3,'Robert Johnson','robert.johnson@example.com'),(4,'Emily Davis','emily.davis@example.com'),(5,'Michael Brown','michael.brown@example.com'),(6,'Olivia Taylor','olivia.taylor@example.com'),(7,'James Wilson','james.wilson@example.com'),(8,'Sophia Moore','sophia.moore@example.com');
/*!40000 ALTER TABLE `volunteer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `volunteer_phone`
--

DROP TABLE IF EXISTS `volunteer_phone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `volunteer_phone` (
  `Phone_Id` int NOT NULL AUTO_INCREMENT,
  `Volunteer_Id` int NOT NULL,
  `phone` varchar(15) NOT NULL,
  PRIMARY KEY (`Phone_Id`),
  KEY `Volunteer_Id` (`Volunteer_Id`),
  CONSTRAINT `volunteer_phone_ibfk_1` FOREIGN KEY (`Volunteer_Id`) REFERENCES `volunteer` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `volunteer_phone`
--

LOCK TABLES `volunteer_phone` WRITE;
/*!40000 ALTER TABLE `volunteer_phone` DISABLE KEYS */;
INSERT INTO `volunteer_phone` VALUES (1,1,'1234567890'),(2,2,'9876543210'),(3,3,'5551234567'),(4,4,'4449876543'),(5,5,'3331234567'),(6,6,'2229876543'),(7,7,'1112345678'),(8,8,'7776543210');
/*!40000 ALTER TABLE `volunteer_phone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `comp_loc`
--

/*!50001 DROP VIEW IF EXISTS `comp_loc`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `comp_loc` AS select `company`.`name` AS `company_name`,`company`.`email` AS `email`,`area`.`name` AS `area_name`,`area`.`city` AS `city` from (`company` join `area` on((`company`.`ID` = `area`.`ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-17 14:53:18
