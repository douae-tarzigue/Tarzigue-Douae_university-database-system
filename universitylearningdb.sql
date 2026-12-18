-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: universitylearningdb_10table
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
-- Table structure for table `assignment_submissions`
--

DROP TABLE IF EXISTS `assignment_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_submissions` (
  `submission_id` int NOT NULL AUTO_INCREMENT,
  `section_id` int NOT NULL,
  `student_id` int NOT NULL,
  `assignment_title` varchar(150) NOT NULL,
  `due_date` date DEFAULT NULL,
  `max_score` decimal(7,2) NOT NULL,
  `weight_percent` decimal(5,2) NOT NULL,
  `submission_status` enum('NOT_SUBMITTED','SUBMITTED','LATE','MISSING') NOT NULL DEFAULT 'NOT_SUBMITTED',
  `submitted_at` datetime DEFAULT NULL,
  `score` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`submission_id`),
  UNIQUE KEY `uq_student_assignment` (`section_id`,`student_id`,`assignment_title`),
  KEY `idx_submissions_student_section` (`student_id`,`section_id`),
  CONSTRAINT `fk_submissions_student_section` FOREIGN KEY (`student_id`, `section_id`) REFERENCES `enrollments` (`student_id`, `section_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_assignment_max_score` CHECK ((`max_score` > 0)),
  CONSTRAINT `chk_assignment_score` CHECK (((`score` is null) or ((`score` >= 0) and (`score` <= `max_score`)))),
  CONSTRAINT `chk_assignment_weight` CHECK (((`weight_percent` >= 0) and (`weight_percent` <= 100)))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_submissions`
--

LOCK TABLES `assignment_submissions` WRITE;
/*!40000 ALTER TABLE `assignment_submissions` DISABLE KEYS */;
INSERT INTO `assignment_submissions` VALUES (1,1,1,'Programming Assignment 1','2026-10-10',100.00,20.00,'SUBMITTED','2026-10-09 14:00:00',90.00),(2,1,1,'Programming Assignment 2','2026-10-25',100.00,20.00,'SUBMITTED','2026-10-24 16:00:00',95.00),(3,1,2,'Programming Assignment 1','2026-10-10',100.00,20.00,'SUBMITTED','2026-10-10 12:00:00',60.00),(4,1,2,'Programming Assignment 2','2026-10-25',100.00,20.00,'SUBMITTED','2026-10-25 15:00:00',50.00),(5,1,3,'Programming Assignment 1','2026-10-10',100.00,20.00,'SUBMITTED','2026-10-09 10:00:00',80.00),(6,1,3,'Programming Assignment 2','2026-10-25',100.00,20.00,'SUBMITTED','2026-10-24 11:00:00',90.00),(7,2,1,'Database Assignment 1','2026-10-12',100.00,20.00,'SUBMITTED','2026-10-11 13:00:00',85.00),(8,2,1,'Database Assignment 2','2026-10-28',100.00,20.00,'SUBMITTED','2026-10-27 16:00:00',90.00),(9,2,2,'Database Assignment 1','2026-10-12',100.00,20.00,'SUBMITTED','2026-10-11 15:00:00',75.00),(10,2,2,'Database Assignment 2','2026-10-28',100.00,20.00,'SUBMITTED','2026-10-28 17:00:00',60.00),(11,2,3,'Database Assignment 1','2026-10-12',100.00,20.00,'SUBMITTED','2026-10-12 10:00:00',50.00),(12,2,3,'Database Assignment 2','2026-10-28',100.00,20.00,'SUBMITTED','2026-10-29 10:00:00',60.00);
/*!40000 ALTER TABLE `assignment_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance_records`
--

DROP TABLE IF EXISTS `attendance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_records` (
  `attendance_id` int NOT NULL AUTO_INCREMENT,
  `section_id` int NOT NULL,
  `student_id` int NOT NULL,
  `class_date` date NOT NULL,
  `attendance_status` enum('PRESENT','ABSENT','LATE','EXCUSED') NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`attendance_id`),
  UNIQUE KEY `uq_student_class_date` (`section_id`,`student_id`,`class_date`),
  KEY `idx_attendance_student_section` (`student_id`,`section_id`),
  CONSTRAINT `fk_attendance_student_section` FOREIGN KEY (`student_id`, `section_id`) REFERENCES `enrollments` (`student_id`, `section_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_records`
--

LOCK TABLES `attendance_records` WRITE;
/*!40000 ALTER TABLE `attendance_records` DISABLE KEYS */;
INSERT INTO `attendance_records` VALUES (1,1,1,'2026-10-05','PRESENT','Attended class'),(2,1,1,'2026-10-12','PRESENT','Attended class'),(3,1,1,'2026-10-19','LATE','Arrived late'),(4,1,2,'2026-10-05','PRESENT','Attended class'),(5,1,2,'2026-10-12','ABSENT','Did not attend'),(6,1,2,'2026-10-19','ABSENT','Did not attend'),(7,1,3,'2026-10-05','PRESENT','Attended class'),(8,1,3,'2026-10-12','PRESENT','Attended class'),(9,1,3,'2026-10-19','PRESENT','Attended class'),(10,2,1,'2026-10-06','PRESENT','Attended class'),(11,2,1,'2026-10-13','PRESENT','Attended class'),(12,2,1,'2026-10-20','PRESENT','Attended class'),(13,2,2,'2026-10-06','PRESENT','Attended class'),(14,2,2,'2026-10-13','PRESENT','Attended class'),(15,2,2,'2026-10-20','ABSENT','Did not attend'),(16,2,3,'2026-10-06','ABSENT','Did not attend'),(17,2,3,'2026-10-13','LATE','Arrived late'),(18,2,3,'2026-10-20','ABSENT','Did not attend');
/*!40000 ALTER TABLE `attendance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_sections`
--

DROP TABLE IF EXISTS `course_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_sections` (
  `section_id` int NOT NULL AUTO_INCREMENT,
  `course_id` int NOT NULL,
  `semester_id` int NOT NULL,
  `instructor_id` int NOT NULL,
  `section_code` varchar(20) NOT NULL,
  `classroom` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`section_id`),
  UNIQUE KEY `uq_course_section` (`course_id`,`semester_id`,`section_code`),
  KEY `idx_sections_course` (`course_id`),
  KEY `idx_sections_semester` (`semester_id`),
  KEY `idx_sections_instructor` (`instructor_id`),
  CONSTRAINT `fk_sections_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sections_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`instructor_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sections_semester` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`semester_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_sections`
--

LOCK TABLES `course_sections` WRITE;
/*!40000 ALTER TABLE `course_sections` DISABLE KEYS */;
INSERT INTO `course_sections` VALUES (1,1,1,1,'CS101-A','Teaching Building A101'),(2,2,1,2,'CS202-A','Teaching Building B205');
/*!40000 ALTER TABLE `course_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_id` int NOT NULL AUTO_INCREMENT,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(120) NOT NULL,
  `credit_hours` decimal(3,1) NOT NULL DEFAULT '0.0',
  `department_id` int NOT NULL,
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `course_code` (`course_code`),
  KEY `idx_courses_department` (`department_id`),
  CONSTRAINT `fk_courses_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_courses_credit_hours` CHECK ((`credit_hours` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'CS101','Introduction to Programming',3.0,1),(2,'CS202','Database Systems',3.0,1);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `department_code` varchar(20) NOT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`),
  UNIQUE KEY `department_code` (`department_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Computer Science and Technology','CST'),(2,'Information Technology','IT');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `enrollment_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `section_id` int NOT NULL,
  `enrollment_date` date NOT NULL,
  `enrollment_status` enum('ENROLLED','DROPPED','COMPLETED') NOT NULL DEFAULT 'ENROLLED',
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `uq_student_section` (`student_id`,`section_id`),
  KEY `idx_enrollments_section` (`section_id`),
  CONSTRAINT `fk_enrollments_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_enrollments_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,1,1,'2026-09-02','ENROLLED'),(2,2,1,'2026-09-02','ENROLLED'),(3,3,1,'2026-09-02','ENROLLED'),(4,1,2,'2026-09-03','ENROLLED'),(5,2,2,'2026-09-03','ENROLLED'),(6,3,2,'2026-09-03','ENROLLED');
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_results`
--

DROP TABLE IF EXISTS `exam_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_results` (
  `exam_result_id` int NOT NULL AUTO_INCREMENT,
  `section_id` int NOT NULL,
  `student_id` int NOT NULL,
  `exam_title` varchar(150) NOT NULL,
  `exam_type` enum('QUIZ','MIDTERM','FINAL','OTHER') NOT NULL,
  `exam_date` date DEFAULT NULL,
  `max_score` decimal(7,2) NOT NULL,
  `weight_percent` decimal(5,2) NOT NULL,
  `score` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`exam_result_id`),
  UNIQUE KEY `uq_student_exam` (`section_id`,`student_id`,`exam_title`),
  KEY `idx_exams_student_section` (`student_id`,`section_id`),
  CONSTRAINT `fk_exam_student_section` FOREIGN KEY (`student_id`, `section_id`) REFERENCES `enrollments` (`student_id`, `section_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_exam_max_score` CHECK ((`max_score` > 0)),
  CONSTRAINT `chk_exam_score` CHECK (((`score` is null) or ((`score` >= 0) and (`score` <= `max_score`)))),
  CONSTRAINT `chk_exam_weight` CHECK (((`weight_percent` >= 0) and (`weight_percent` <= 100)))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_results`
--

LOCK TABLES `exam_results` WRITE;
/*!40000 ALTER TABLE `exam_results` DISABLE KEYS */;
INSERT INTO `exam_results` VALUES (1,1,1,'Programming Midterm','MIDTERM','2026-11-05',100.00,20.00,90.00),(2,1,1,'Programming Final','FINAL','2026-12-10',100.00,40.00,95.00),(3,1,2,'Programming Midterm','MIDTERM','2026-11-05',100.00,20.00,55.00),(4,1,2,'Programming Final','FINAL','2026-12-10',100.00,40.00,50.00),(5,1,3,'Programming Midterm','MIDTERM','2026-11-05',100.00,20.00,80.00),(6,1,3,'Programming Final','FINAL','2026-12-10',100.00,40.00,85.00),(7,2,1,'Database Midterm','MIDTERM','2026-11-07',100.00,20.00,85.00),(8,2,1,'Database Final','FINAL','2026-12-12',100.00,40.00,90.00),(9,2,2,'Database Midterm','MIDTERM','2026-11-07',100.00,20.00,70.00),(10,2,2,'Database Final','FINAL','2026-12-12',100.00,40.00,65.00),(11,2,3,'Database Midterm','MIDTERM','2026-11-07',100.00,20.00,50.00),(12,2,3,'Database Final','FINAL','2026-12-12',100.00,40.00,55.00);
/*!40000 ALTER TABLE `exam_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructors`
--

DROP TABLE IF EXISTS `instructors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructors` (
  `instructor_id` int NOT NULL AUTO_INCREMENT,
  `instructor_number` varchar(30) NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`instructor_id`),
  UNIQUE KEY `instructor_number` (`instructor_number`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_instructors_department` (`department_id`),
  CONSTRAINT `fk_instructors_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructors`
--

LOCK TABLES `instructors` WRITE;
/*!40000 ALTER TABLE `instructors` DISABLE KEYS */;
INSERT INTO `instructors` VALUES (1,'INS001','Li','Ming','li.ming@example.com',1),(2,'INS002','Wang','Hua','wang.hua@example.com',1);
/*!40000 ALTER TABLE `instructors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semesters`
--

DROP TABLE IF EXISTS `semesters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semesters` (
  `semester_id` int NOT NULL AUTO_INCREMENT,
  `semester_name` varchar(60) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`semester_id`),
  UNIQUE KEY `uq_semester` (`semester_name`,`academic_year`),
  CONSTRAINT `chk_semester_dates` CHECK (((`end_date` is null) or (`start_date` is null) or (`end_date` >= `start_date`)))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semesters`
--

LOCK TABLES `semesters` WRITE;
/*!40000 ALTER TABLE `semesters` DISABLE KEYS */;
INSERT INTO `semesters` VALUES (1,'Fall Semester','2026-2027','2026-09-01','2027-01-15');
/*!40000 ALTER TABLE `semesters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `student_number` varchar(30) NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `department_id` int NOT NULL,
  `enrollment_year` year DEFAULT NULL,
  `student_status` enum('ACTIVE','INACTIVE','GRADUATED') NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `student_number` (`student_number`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_students_department` (`department_id`),
  CONSTRAINT `fk_students_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'202453080165','Douae','Doudi','douae.doudi@example.com',1,2024,'ACTIVE'),(2,'202453080166','Zineb','Ahmed','zineb.ahmed@example.com',1,2024,'ACTIVE'),(3,'202453080167','Safaa','Chen','safaa.chen@example.com',2,2024,'ACTIVE');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_assignment_analytics`
--

DROP TABLE IF EXISTS `v_assignment_analytics`;
/*!50001 DROP VIEW IF EXISTS `v_assignment_analytics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_assignment_analytics` AS SELECT 
 1 AS `student_id`,
 1 AS `section_id`,
 1 AS `assignment_contribution`,
 1 AS `graded_assignment_weight`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_attendance_analytics`
--

DROP TABLE IF EXISTS `v_attendance_analytics`;
/*!50001 DROP VIEW IF EXISTS `v_attendance_analytics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_attendance_analytics` AS SELECT 
 1 AS `student_id`,
 1 AS `section_id`,
 1 AS `counted_sessions`,
 1 AS `attended_sessions`,
 1 AS `attendance_percentage`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_exam_analytics`
--

DROP TABLE IF EXISTS `v_exam_analytics`;
/*!50001 DROP VIEW IF EXISTS `v_exam_analytics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_exam_analytics` AS SELECT 
 1 AS `student_id`,
 1 AS `section_id`,
 1 AS `exam_contribution`,
 1 AS `graded_exam_weight`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_student_course_analytics`
--

DROP TABLE IF EXISTS `v_student_course_analytics`;
/*!50001 DROP VIEW IF EXISTS `v_student_course_analytics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_student_course_analytics` AS SELECT 
 1 AS `student_id`,
 1 AS `section_id`,
 1 AS `attendance_percentage`,
 1 AS `assignment_contribution`,
 1 AS `exam_contribution`,
 1 AS `overall_score`,
 1 AS `academic_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_assignment_analytics`
--

/*!50001 DROP VIEW IF EXISTS `v_assignment_analytics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_assignment_analytics` AS select `assignment_submissions`.`student_id` AS `student_id`,`assignment_submissions`.`section_id` AS `section_id`,round(sum((case when (`assignment_submissions`.`score` is not null) then ((`assignment_submissions`.`score` / `assignment_submissions`.`max_score`) * `assignment_submissions`.`weight_percent`) else 0 end)),2) AS `assignment_contribution`,round(sum((case when (`assignment_submissions`.`score` is not null) then `assignment_submissions`.`weight_percent` else 0 end)),2) AS `graded_assignment_weight` from `assignment_submissions` group by `assignment_submissions`.`student_id`,`assignment_submissions`.`section_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_attendance_analytics`
--

/*!50001 DROP VIEW IF EXISTS `v_attendance_analytics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_attendance_analytics` AS select `attendance_records`.`student_id` AS `student_id`,`attendance_records`.`section_id` AS `section_id`,count((case when (`attendance_records`.`attendance_status` in ('PRESENT','LATE','ABSENT')) then 1 end)) AS `counted_sessions`,sum((case when (`attendance_records`.`attendance_status` in ('PRESENT','LATE')) then 1 else 0 end)) AS `attended_sessions`,round(((100.0 * sum((case when (`attendance_records`.`attendance_status` in ('PRESENT','LATE')) then 1 else 0 end))) / nullif(count((case when (`attendance_records`.`attendance_status` in ('PRESENT','LATE','ABSENT')) then 1 end)),0)),2) AS `attendance_percentage` from `attendance_records` group by `attendance_records`.`student_id`,`attendance_records`.`section_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_exam_analytics`
--

/*!50001 DROP VIEW IF EXISTS `v_exam_analytics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_exam_analytics` AS select `exam_results`.`student_id` AS `student_id`,`exam_results`.`section_id` AS `section_id`,round(sum((case when (`exam_results`.`score` is not null) then ((`exam_results`.`score` / `exam_results`.`max_score`) * `exam_results`.`weight_percent`) else 0 end)),2) AS `exam_contribution`,round(sum((case when (`exam_results`.`score` is not null) then `exam_results`.`weight_percent` else 0 end)),2) AS `graded_exam_weight` from `exam_results` group by `exam_results`.`student_id`,`exam_results`.`section_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_student_course_analytics`
--

/*!50001 DROP VIEW IF EXISTS `v_student_course_analytics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_student_course_analytics` AS select `e`.`student_id` AS `student_id`,`e`.`section_id` AS `section_id`,`va`.`attendance_percentage` AS `attendance_percentage`,`aa`.`assignment_contribution` AS `assignment_contribution`,`ea`.`exam_contribution` AS `exam_contribution`,(case when ((`aa`.`assignment_contribution` is null) and (`ea`.`exam_contribution` is null)) then NULL else round((coalesce(`aa`.`assignment_contribution`,0) + coalesce(`ea`.`exam_contribution`,0)),2) end) AS `overall_score`,(case when ((`va`.`attendance_percentage` is null) and (`aa`.`assignment_contribution` is null) and (`ea`.`exam_contribution` is null)) then 'INSUFFICIENT_DATA' when (((`va`.`attendance_percentage` is not null) and (`va`.`attendance_percentage` < 75)) or (((`aa`.`assignment_contribution` is not null) or (`ea`.`exam_contribution` is not null)) and ((coalesce(`aa`.`assignment_contribution`,0) + coalesce(`ea`.`exam_contribution`,0)) < 60))) then 'AT_RISK' else 'ON_TRACK' end) AS `academic_status` from (((`enrollments` `e` left join `v_attendance_analytics` `va` on(((`va`.`student_id` = `e`.`student_id`) and (`va`.`section_id` = `e`.`section_id`)))) left join `v_assignment_analytics` `aa` on(((`aa`.`student_id` = `e`.`student_id`) and (`aa`.`section_id` = `e`.`section_id`)))) left join `v_exam_analytics` `ea` on(((`ea`.`student_id` = `e`.`student_id`) and (`ea`.`section_id` = `e`.`section_id`)))) */;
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

-- Dump completed on 2026-12-18 18:51:45
