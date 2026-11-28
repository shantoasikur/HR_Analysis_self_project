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
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `hire_date` date NOT NULL,
  `termination_date` date DEFAULT NULL,
  `employment_status` varchar(20) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `job_id` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `department_id` (`department_id`),
  KEY `job_id` (`job_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `employees_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `job_titles` (`job_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Rahim','Ahmed','Male','2019-03-15',NULL,'Active',1,1),(2,'Nusrat','Jahan','Female','2021-06-10',NULL,'Active',1,2),(3,'Sakib','Hasan','Male','2020-01-20',NULL,'Active',2,3),(4,'Ayesha','Rahman','Female','2022-04-12',NULL,'Active',2,4),(5,'Tanvir','Hossain','Male','2023-02-18',NULL,'Active',2,5),(6,'Farzana','Akter','Female','2018-08-05',NULL,'Active',3,7),(7,'Imran','Khan','Male','2021-11-22',NULL,'Active',3,6),(8,'Maliha','Islam','Female','2020-07-14',NULL,'Active',4,8),(9,'Arif','Mahmud','Male','2022-09-01',NULL,'Active',4,9),(10,'Sumaiya','Chowdhury','Female','2024-01-15',NULL,'Active',4,8),(11,'Fahim','Ahmed','Male','2019-05-20',NULL,'Active',5,10),(12,'Sadia','Akter','Female','2021-03-08',NULL,'Active',5,11),(13,'Rakib','Hassan','Male','2023-06-12',NULL,'Active',5,11),(14,'Mehedi','Hasan','Male','2018-12-10',NULL,'Active',6,12),(15,'Tania','Sultana','Female','2022-02-01',NULL,'Active',6,12),(16,'Shakil','Ahmed','Male','2020-10-18',NULL,'Active',7,13),(17,'Mim','Akter','Female','2023-08-25',NULL,'Active',7,13),(18,'Nabil','Rahman','Male','2021-01-11',NULL,'Active',8,14),(19,'Jannat','Ara','Female','2024-03-19',NULL,'Active',8,14),(20,'Rafi','Islam','Male','2019-09-23',NULL,'Active',2,15),(21,'Sabbir','Hossain','Male','2020-05-15',NULL,'Active',4,8),(22,'Priya','Das','Female','2022-07-10',NULL,'Active',3,6),(23,'Anik','Roy','Male','2023-01-05',NULL,'Active',5,11),(24,'Sanjida','Islam','Female','2017-04-20',NULL,'Active',1,2),(25,'Rashed','Karim','Male','2018-06-30','2024-08-15','Terminated',2,3),(26,'Nabila','Sultana','Female','2019-02-12','2025-03-20','Terminated',4,9),(27,'Jahid','Hasan','Male','2020-11-08','2025-07-31','Terminated',5,11),(28,'Rumana','Akter','Female','2021-05-16','2026-02-28','Terminated',7,13),(29,'Shuvo','Rahman','Male','2024-06-01',NULL,'Active',2,3),(30,'Mariya','Haque','Female','2025-01-10',NULL,'Active',4,9);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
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
