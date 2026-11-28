-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: hr_employees_analysis
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `performance_reviews`
--

DROP TABLE IF EXISTS `performance_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance_reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `review_date` date NOT NULL,
  `rating` decimal(3,2) DEFAULT NULL,
  `comments` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `performance_reviews_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance_reviews`
--

LOCK TABLES `performance_reviews` WRITE;
/*!40000 ALTER TABLE `performance_reviews` DISABLE KEYS */;
INSERT INTO `performance_reviews` VALUES (1,1,'2026-01-15',4.80,'Excellent leadership'),(2,2,'2026-02-10',4.20,'Strong HR coordination'),(3,3,'2026-01-20',4.50,'Excellent technical skills'),(4,4,'2026-02-15',4.60,'Strong analytical ability'),(5,5,'2026-03-10',3.50,'Good technical support'),(6,6,'2026-01-12',4.90,'Outstanding financial management'),(7,7,'2026-02-18',4.00,'Reliable accounting work'),(8,8,'2026-03-15',4.30,'Creative marketing ideas'),(9,9,'2026-01-25',3.80,'Good SEO performance'),(10,10,'2026-04-10',4.10,'Consistent performance'),(11,11,'2026-02-20',4.70,'Excellent sales leadership'),(12,12,'2026-03-05',3.90,'Good sales performance'),(13,13,'2026-04-15',3.50,'Meets sales expectations'),(14,14,'2026-01-18',4.60,'Strong operational leadership'),(15,15,'2026-02-22',4.20,'Good operational planning'),(16,16,'2026-03-20',3.70,'Good customer support'),(17,17,'2026-04-12',4.00,'Effective customer communication'),(18,18,'2026-02-25',4.50,'Strong research skills'),(19,19,'2026-03-18',4.30,'Good research contribution'),(20,20,'2026-01-30',4.70,'Excellent project management'),(21,21,'2026-02-28',3.80,'Good marketing contribution'),(22,22,'2026-03-22',4.10,'Reliable accounting work'),(23,23,'2026-04-20',3.60,'Meets sales expectations'),(24,24,'2026-01-10',4.40,'Strong HR experience'),(25,25,'2024-06-15',3.50,'Satisfactory technical work'),(26,26,'2024-12-10',3.20,'Needs improvement in SEO'),(27,27,'2025-05-15',3.00,'Average sales performance'),(28,28,'2025-12-15',3.40,'Satisfactory customer support'),(29,29,'2026-05-10',4.30,'Good software development'),(30,30,'2026-06-15',4.10,'Good SEO contribution');
/*!40000 ALTER TABLE `performance_reviews` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29  5:28:59
