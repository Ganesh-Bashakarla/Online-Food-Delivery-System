-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: food_delivery_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `food_delivery_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `food_delivery_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `food_delivery_db`;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `street` varchar(150) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`address_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (1,1,'Uppal Main Road','Hyderabad','500039'),(2,2,'Madhapur','Hyderabad','500081'),(3,3,'Brodipet','Guntur','522002'),(4,4,'Ameerpet','Hyderabad','500016'),(5,5,'Benz Circle','Vijayawada','520010'),(6,6,'Kukatpally','Hyderabad','500072'),(7,7,'Hanamkonda','Warangal','506001'),(8,8,'Miyapur','Hyderabad','500049'),(9,9,'Governorpet','Vijayawada','520002'),(10,10,'Gandhi Nagar','Vijayawada','520003'),(11,11,'LB Nagar','Hyderabad','500074'),(12,12,'Kazipet','Warangal','506003');
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Rahul','rahul@gmail.com','9000000001','pass123','Hyderabad'),(2,'Priya','priya@gmail.com','9000000002','pass123','Hyderabad'),(3,'Manoj','manoj@gmail.com','9000000003','pass123','Guntur'),(4,'Divya','divya@gmail.com','9000000004','pass123','Hyderabad'),(5,'Arjun','arjun@gmail.com','9000000005','pass123','Vijayawada'),(6,'Sneha','sneha@gmail.com','9000000006','pass123','Hyderabad'),(7,'Kiran','kiran@gmail.com','9000000007','pass123','Warangal'),(8,'Anjali','anjali@gmail.com','9000000008','pass123','Hyderabad'),(9,'Vijay','vijay@gmail.com','9000000009','pass123','Guntur'),(10,'Suresh','suresh@gmail.com','9000000010','pass123','Vijayawada'),(11,'Ravi','ravi@gmail.com','9000000011','pass123','Hyderabad'),(12,'Pavan','pavan@gmail.com','9000000012','pass123','Warangal');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_customer_delete` BEFORE DELETE ON `customers` FOR EACH ROW BEGIN
    IF EXISTS (
        SELECT 1
        FROM orders
        WHERE customer_id = OLD.customer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete customer with existing orders';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `delivery_partners`
--

DROP TABLE IF EXISTS `delivery_partners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_partners` (
  `partner_id` int NOT NULL AUTO_INCREMENT,
  `partner_name` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `vehicle_number` varchar(20) DEFAULT NULL,
  `vehicle_type` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  PRIMARY KEY (`partner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_partners`
--

LOCK TABLES `delivery_partners` WRITE;
/*!40000 ALTER TABLE `delivery_partners` DISABLE KEYS */;
INSERT INTO `delivery_partners` VALUES (1,'Ramesh','9100000001','TS09AB1234','Bike',4.8),(2,'Suresh Kumar','9100000002','TS10CD2345','Scooter',4.5),(3,'Karthik','9100000003','AP16EF3456','Bike',4.9),(4,'Naresh','9100000004','TS08GH4567','Electric Bike',4.2),(5,'Ravi','9100000005','AP07IJ5678','Bike',4.7),(6,'Ajay','9100000006','TS09KL6789','Scooter',4.3);
/*!40000 ALTER TABLE `delivery_partners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `restaurant_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int DEFAULT '0',
  `category` varchar(50) DEFAULT NULL,
  `availability` varchar(20) DEFAULT 'Available',
  PRIMARY KEY (`item_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  CONSTRAINT `menu_items_chk_1` CHECK ((`price` >= 0)),
  CONSTRAINT `menu_items_chk_2` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (1,1,'Chicken Biryani',250.00,30,'Biryani','Available'),(2,1,'Mutton Biryani',420.00,20,'Biryani','Available'),(3,1,'Veg Biryani',180.00,25,'Biryani','Available'),(4,1,'Paneer Biryani',280.00,15,'Biryani','Available'),(5,1,'Family Chicken Biryani',650.00,10,'Biryani','Available'),(6,1,'Chicken 65',220.00,20,'Starters','Available'),(7,1,'Paneer Tikka',350.00,15,'Starters','Available'),(8,1,'Chicken Tikka',380.00,12,'Starters','Available'),(9,1,'Butter Chicken',400.00,18,'Main Course','Available'),(10,1,'Chicken Curry',300.00,20,'Main Course','Available'),(11,1,'Paneer Butter Masala',320.00,15,'Main Course','Available'),(12,1,'Veg Fried Rice',180.00,20,'Rice','Available'),(13,1,'Chicken Fried Rice',260.00,20,'Rice','Available'),(14,1,'Egg Fried Rice',200.00,20,'Rice','Available'),(15,1,'Masala Dosa',100.00,25,'Breakfast','Available'),(16,1,'Idli Sambar',80.00,30,'Breakfast','Available'),(17,1,'Gulab Jamun',100.00,20,'Dessert','Available'),(18,1,'Chocolate Brownie',150.00,15,'Dessert','Available'),(19,1,'Ice Cream',120.00,20,'Dessert','Available'),(20,1,'Special Thali',350.00,10,'Meals','Available'),(21,1,'Family Special Thali',550.00,8,'Meals','Available'),(22,2,'Veg Noodles',200.00,20,'Chinese','Available'),(23,2,'Chicken Manchuria',280.00,15,'Chinese','Available'),(24,2,'Schezwan Fried Rice',320.00,12,'Chinese','Available'),(25,3,'Special Mutton Biryani',450.00,15,'Biryani','Available'),(26,4,'Margherita Pizza',350.00,20,'Pizza','Available'),(27,4,'Farmhouse Pizza',450.00,15,'Pizza','Available'),(28,5,'South Indian Meals',150.00,25,'Meals','Available');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_menu_delete` BEFORE DELETE ON `menu_items` FOR EACH ROW BEGIN
    IF OLD.availability = 'Available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete available menu item';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`),
  CONSTRAINT `order_items_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `order_items_chk_2` CHECK ((`price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,100,250.00),(2,2,1,100,250.00),(3,3,1,100,250.00),(4,4,1,100,250.00),(5,5,1,100,250.00),(6,6,1,100,250.00),(7,7,1,100,250.00),(8,8,1,100,250.00),(9,9,1,100,250.00),(10,10,1,100,250.00),(11,11,1,100,250.00),(12,12,22,1,200.00),(13,13,25,1,450.00),(14,14,26,1,350.00),(15,15,28,2,150.00),(16,16,23,1,280.00),(17,17,25,1,450.00),(18,18,2,1,420.00),(19,19,27,1,450.00),(20,20,28,2,150.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `restaurant_id` int NOT NULL,
  `address_id` int NOT NULL,
  `partner_id` int DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(10,2) DEFAULT '0.00',
  `order_status` varchar(30) DEFAULT 'PLACED',
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `restaurant_id` (`restaurant_id`),
  KEY `address_id` (`address_id`),
  KEY `partner_id` (`partner_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`address_id`),
  CONSTRAINT `orders_ibfk_4` FOREIGN KEY (`partner_id`) REFERENCES `delivery_partners` (`partner_id`),
  CONSTRAINT `orders_chk_1` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(2,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(3,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(4,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(5,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(6,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(7,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(8,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(9,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(10,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(11,1,1,1,1,'2026-12-20 19:26:57',25000.00,'COMPLETED'),(12,2,2,2,2,'2026-12-20 19:26:57',500.00,'COMPLETED'),(13,3,3,3,3,'2026-12-20 19:26:57',700.00,'COMPLETED'),(14,4,4,4,4,'2026-12-20 19:26:57',450.00,'PLACED'),(15,5,5,5,5,'2026-12-20 19:26:57',300.00,'COMPLETED'),(16,6,2,6,6,'2026-12-20 19:26:57',600.00,'CANCELLED'),(17,7,3,7,3,'2026-12-20 19:26:57',800.00,'COMPLETED'),(18,8,1,8,1,'2026-12-20 19:26:57',900.00,'COMPLETED'),(19,9,4,9,4,'2026-12-20 19:26:57',400.00,'PLACED'),(20,10,5,10,5,'2026-12-20 19:26:57',350.00,'COMPLETED');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_status` varchar(30) DEFAULT NULL,
  `payment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `payments_chk_1` CHECK ((`amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(2,2,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(3,3,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(4,4,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(5,5,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(6,6,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(7,7,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(8,8,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(9,9,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(10,10,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(11,11,25000.00,'UPI','Paid','2026-12-20 19:29:59'),(12,12,500.00,'UPI','Paid','2026-12-20 19:29:59'),(13,13,700.00,'UPI','Paid','2026-12-20 19:29:59'),(14,14,450.00,'UPI','Paid','2026-12-20 19:29:59'),(15,15,300.00,'UPI','Paid','2026-12-20 19:29:59'),(16,16,600.00,'UPI','Refunded','2026-12-20 19:29:59'),(17,17,800.00,'UPI','Paid','2026-12-20 19:29:59'),(18,18,900.00,'UPI','Paid','2026-12-20 19:29:59'),(19,19,400.00,'UPI','Paid','2026-12-20 19:29:59'),(20,20,350.00,'UPI','Paid','2026-12-20 19:29:59');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurants`
--

DROP TABLE IF EXISTS `restaurants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurants` (
  `restaurant_id` int NOT NULL AUTO_INCREMENT,
  `restaurant_name` varchar(100) NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `owner_name` varchar(100) DEFAULT NULL,
  `cuisine` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  PRIMARY KEY (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurants`
--

LOCK TABLES `restaurants` WRITE;
/*!40000 ALTER TABLE `restaurants` DISABLE KEYS */;
INSERT INTO `restaurants` VALUES (1,'Spice Hub','Uppal','9876500001','Ramesh Kumar','Indian','Hyderabad',4.8),(2,'Chinese Wok','Madhapur','9876500002','Suresh Rao','Chinese','Hyderabad',4.6),(3,'Royal Biryani','Benz Circle','9876500003','Mahesh Reddy','Indian','Vijayawada',4.9),(4,'Pizza Corner','Brodipet','9876500004','Kiran Kumar','Italian','Guntur',4.2),(5,'Green Leaf','Hanamkonda','9876500005','Anil Kumar','South Indian','Warangal',4.5);
/*!40000 ALTER TABLE `restaurants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `restaurant_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `comments` varchar(255) DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `customer_id` (`customer_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`),
  CONSTRAINT `reviews_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,1,1,5,'Excellent food',NULL),(2,2,2,4,'Good Chinese food',NULL),(3,3,3,5,'Very tasty biryani',NULL),(4,4,4,4,'Nice pizza',NULL),(5,5,5,5,'Delicious meals',NULL),(6,6,2,3,'Average experience',NULL),(7,7,3,5,'Excellent service',NULL),(8,8,1,4,'Good quality food',NULL),(9,9,4,3,'Food was okay',NULL),(10,10,5,5,'Very good experience',NULL);
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'food_delivery_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `GetAllRestaurants` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAllRestaurants`()
BEGIN
    SELECT * FROM restaurants;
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

-- Dump completed on 2026-12-22 19:55:28
