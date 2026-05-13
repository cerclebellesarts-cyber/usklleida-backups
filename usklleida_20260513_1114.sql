-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: usklleida
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `result` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'success',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `properties` json DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_foreign` (`user_id`),
  KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  KEY `activity_logs_action_index` (`action`),
  KEY `activity_logs_created_at_index` (`created_at`),
  CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=311 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for joan@maclleida.com',NULL,'2026-04-28 14:28:00'),(2,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for joan@maclleida.com',NULL,'2026-04-28 14:28:21'),(3,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-28 14:28:57'),(4,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for info@usklleida.com',NULL,'2026-04-28 14:29:54'),(5,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for info@usklleida.com',NULL,'2026-04-28 14:30:14'),(6,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for info@usklleida.com',NULL,'2026-04-28 14:30:33'),(7,1,'profile.password_change','App\\Models\\User',1,'success','85.53.18.10','https://usklleida.com/auth/change-password','POST','Password changed',NULL,'2026-04-28 14:33:10'),(8,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-28 14:33:39'),(9,1,'admin.product.update','App\\Models\\Product',3,'success','85.53.18.10','https://usklleida.com/admin/products/3','PUT','Product updated',NULL,'2026-04-28 16:35:01'),(10,1,'admin.product.update','App\\Models\\Product',1,'success','85.53.18.10','https://usklleida.com/admin/products/1','PUT','Product updated',NULL,'2026-04-28 16:53:52'),(11,1,'admin.product.update','App\\Models\\Product',4,'success','85.53.18.10','https://usklleida.com/admin/products/4','PUT','Product updated',NULL,'2026-04-28 16:54:07'),(12,1,'admin.product.update','App\\Models\\Product',2,'success','85.53.18.10','https://usklleida.com/admin/products/2','PUT','Product updated',NULL,'2026-04-28 16:54:22'),(13,1,'admin.product.create','App\\Models\\Product',6,'success','85.53.18.10','https://usklleida.com/admin/products','POST','Product created: Termo',NULL,'2026-04-28 17:24:38'),(14,1,'auth.logout',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-04-28 21:35:33'),(15,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for admin@usklleida.com',NULL,'2026-04-28 21:36:25'),(16,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-28 21:36:45'),(17,1,'auth.logout',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-04-28 21:39:32'),(18,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-28 21:39:35'),(19,1,'admin.challenge.create','App\\Models\\Challenge',1,'success','85.53.18.10','https://usklleida.com/admin/challenges','POST','Challenge created: Capta una sonrisa',NULL,'2026-04-28 22:00:34'),(20,1,'admin.user.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/users/delete','POST','User deleted','{\"user_id\": \"4\"}','2026-04-28 22:01:19'),(21,1,'admin.user.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/users/delete','POST','User deleted','{\"user_id\": \"6\"}','2026-04-28 22:01:42'),(22,NULL,'auth.register','App\\Models\\User',9,'success','85.53.18.10','https://usklleida.com/auth/register','POST','New user registered: neurotao@gmail.com',NULL,'2026-04-28 22:08:02'),(23,9,'profile.update','App\\Models\\User',9,'success','85.53.18.10','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-04-28 22:36:06'),(24,NULL,'auth.register','App\\Models\\User',10,'success','85.53.18.10','https://usklleida.com/auth/register','POST','New user registered: joan@maclleida.com',NULL,'2026-04-29 05:21:47'),(25,1,'admin.user.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/users/delete','POST','User deleted','{\"user_id\": \"10\"}','2026-04-29 05:55:55'),(26,NULL,'auth.register','App\\Models\\User',11,'success','85.53.18.10','https://usklleida.com/auth/register','POST','New user registered: joan@maclleida.com',NULL,'2026-04-29 05:58:58'),(27,1,'admin.user.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/users/delete','POST','User deleted','{\"user_id\": \"11\"}','2026-04-29 06:28:27'),(28,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://usklleida.com/auth/login','POST','Failed login attempt for joan@maclleida.com',NULL,'2026-04-29 06:29:11'),(29,NULL,'auth.register','App\\Models\\User',12,'success','85.53.18.10','https://usklleida.com/auth/register','POST','New user registered: joan@maclleida.com',NULL,'2026-04-29 06:30:00'),(30,1,'admin.event.save','App\\Models\\Event',3,'success','85.53.18.10','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TARRÉS',NULL,'2026-04-29 06:48:49'),(31,1,'admin.event.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/events/delete','POST','Event deleted','{\"event_id\": \"1\"}','2026-04-29 06:48:57'),(32,1,'admin.event.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/events/delete','POST','Event deleted','{\"event_id\": \"2\"}','2026-04-29 06:49:01'),(33,NULL,'auth.register','App\\Models\\User',13,'success','88.29.183.199','https://usklleida.com/auth/register','POST','New user registered: puntocriss@gmail.com',NULL,'2026-04-29 09:22:28'),(34,13,'auth.login',NULL,NULL,'success','88.29.183.199','https://usklleida.com/auth/login','POST','User puntocriss@gmail.com logged in',NULL,'2026-04-29 11:58:25'),(35,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-04-29 19:57:10'),(36,NULL,'profile.update',NULL,NULL,'success','127.0.0.1','https://usklleida.com','GET','Profile updated',NULL,'2026-04-29 20:00:40'),(37,12,'profile.update','App\\Models\\User',12,'success','85.53.18.10','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-04-29 20:38:12'),(38,12,'auth.logout',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-04-29 20:57:48'),(39,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-29 20:58:01'),(40,1,'admin.event.save','App\\Models\\Event',3,'success','85.53.18.10','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TARRÉS',NULL,'2026-04-29 21:45:28'),(41,1,'admin.challenge.update','App\\Models\\Challenge',1,'success','85.53.18.10','https://usklleida.com/admin/challenges/update','POST','Challenge updated: Captura un somriure',NULL,'2026-04-29 22:26:18'),(42,1,'auth.login',NULL,NULL,'success','79.157.39.251','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-30 09:33:28'),(43,1,'auth.login',NULL,NULL,'success','46.6.43.216','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-04-30 13:12:22'),(44,1,'admin.event.save','App\\Models\\Event',4,'success','46.6.43.216','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a CERVERA',NULL,'2026-04-30 13:17:55'),(45,1,'admin.event.save','App\\Models\\Event',5,'success','46.6.43.216','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TORRELAMEU',NULL,'2026-04-30 13:20:51'),(46,1,'admin.user.update','App\\Models\\User',9,'success','46.6.43.216','https://usklleida.com/admin/users/update','POST','User updated: neurotao@gmail.com',NULL,'2026-04-30 13:21:29'),(47,1,'admin.user.update','App\\Models\\User',9,'success','46.6.43.216','https://usklleida.com/admin/users/update','POST','User updated: neurotao@gmail.com',NULL,'2026-04-30 13:49:54'),(48,1,'admin.product.update','App\\Models\\Product',6,'success','85.53.18.10','https://usklleida.com/admin/products/6','PUT','Product updated',NULL,'2026-04-30 17:57:58'),(49,1,'admin.user.update','App\\Models\\User',9,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: neurotao@gmail.com',NULL,'2026-04-30 18:07:38'),(50,1,'admin.user.toggle_verified','App\\Models\\User',5,'success','85.53.18.10','https://usklleida.com/admin/users/toggle-verified','POST','Verification set to true',NULL,'2026-04-30 18:07:48'),(51,9,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-04-30 18:08:16'),(52,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-04-30 20:24:28'),(53,12,'auth.login',NULL,NULL,'success','79.117.209.71','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-01 07:04:04'),(54,NULL,'auth.register','App\\Models\\User',14,'success','79.117.78.22','https://usklleida.com/auth/register','POST','New user registered: ibrabinmoha@gmail.com',NULL,'2026-05-01 07:15:41'),(55,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-01 10:57:42'),(56,1,'admin.user.update','App\\Models\\User',12,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: joan@maclleida.com',NULL,'2026-05-01 10:58:42'),(57,NULL,'auth.login',NULL,NULL,'failure','176.83.89.61','https://usklleida.com/auth/login','POST','Failed login attempt for marsalabella@gmail.com',NULL,'2026-05-01 16:42:11'),(58,NULL,'auth.login',NULL,NULL,'failure','176.83.89.61','https://usklleida.com/auth/login','POST','Failed login attempt for marsalabella@gmail.com',NULL,'2026-05-01 16:43:04'),(59,NULL,'auth.login',NULL,NULL,'failure','176.83.89.61','https://usklleida.com/auth/login','POST','Failed login attempt for marsalabella@gmail.com',NULL,'2026-05-01 16:43:36'),(60,NULL,'auth.register','App\\Models\\User',16,'success','176.83.89.61','https://usklleida.com/auth/register','POST','New user registered: marsalabella@gmaill.com',NULL,'2026-05-01 16:45:21'),(61,12,'admin.event.save','App\\Models\\Event',6,'success','85.53.18.10','https://usklleida.com/admin/events/save','POST','Event saved: Turó de la Seu Vella',NULL,'2026-05-01 17:01:56'),(62,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-01 18:12:58'),(63,NULL,'auth.register','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/register','POST','New user registered: joanmestremorell@gmail.com',NULL,'2026-05-02 10:20:53'),(64,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-02 10:21:40'),(65,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-02 10:23:53'),(66,12,'admin.user.toggle_verified','App\\Models\\User',17,'success','85.53.18.10','https://usklleida.com/admin/users/toggle-verified','POST','Verification set to false',NULL,'2026-05-02 10:23:59'),(67,12,'admin.user.update','App\\Models\\User',17,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: joanmestremorell@gmail.com',NULL,'2026-05-02 10:25:42'),(68,12,'admin.user.update','App\\Models\\User',17,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: joanmestremorell@gmail.com',NULL,'2026-05-02 10:25:49'),(69,12,'event.register','App\\Models\\Event',3,'success','85.53.18.10','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TARRÉS',NULL,'2026-05-02 10:37:14'),(70,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 10:44:15'),(71,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 10:44:15'),(72,9,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-02 11:19:04'),(73,9,'event.register','App\\Models\\Event',3,'success','85.53.18.10','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TARRÉS',NULL,'2026-05-02 11:19:18'),(74,9,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-02 12:47:10'),(75,9,'order.create','App\\Models\\Order',2,'success','85.53.18.10','https://usklleida.com/checkout','POST','Order #2 placed','{\"total\": \"70.00\"}','2026-05-02 12:47:35'),(76,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-02 13:10:16'),(77,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-02 15:19:19'),(78,1,'admin.user.update','App\\Models\\User',15,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: marsalabella@gmail.com',NULL,'2026-05-02 15:33:14'),(79,1,'admin.user.delete',NULL,NULL,'success','85.53.18.10','https://usklleida.com/admin/users/delete','POST','User deleted','{\"user_id\": \"16\"}','2026-05-02 15:33:29'),(80,9,'auth.logout',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-02 15:35:27'),(81,9,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-02 15:35:35'),(82,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 17:01:15'),(83,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 17:01:57'),(84,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 17:02:22'),(85,17,'event.register','App\\Models\\Event',3,'success','84.78.59.7','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TARRÉS',NULL,'2026-05-02 17:22:50'),(86,1,'admin.event.save','App\\Models\\Event',5,'success','85.53.18.10','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TORRELAMEU',NULL,'2026-05-02 17:41:59'),(87,NULL,'auth.login',NULL,NULL,'failure','176.83.85.198','https://usklleida.com/auth/login','POST','Failed login attempt for marsalabella@gmaill.com',NULL,'2026-05-02 17:48:23'),(88,15,'auth.login',NULL,NULL,'success','176.83.85.198','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-02 17:50:15'),(89,15,'profile.update','App\\Models\\User',15,'success','176.83.85.198','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 17:59:27'),(90,15,'auth.login',NULL,NULL,'success','176.83.85.198','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-02 18:24:27'),(91,15,'event.register','App\\Models\\Event',3,'success','176.83.85.198','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TARRÉS',NULL,'2026-05-02 18:25:34'),(92,15,'profile.update','App\\Models\\User',15,'success','176.83.85.198','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-02 18:27:38'),(93,15,'event.register','App\\Models\\Event',4,'success','176.83.85.198','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a CERVERA',NULL,'2026-05-02 18:27:57'),(94,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-02 18:40:09'),(95,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-02 19:17:43'),(96,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-03 07:00:16'),(97,NULL,'auth.register','App\\Models\\User',18,'success','31.221.209.41','https://usklleida.com/auth/register','POST','New user registered: josegokuruiz@gmail.com',NULL,'2026-05-03 09:03:05'),(98,18,'event.register','App\\Models\\Event',3,'success','31.221.209.41','https://usklleida.com/event/register','POST','Registered for event: Dibujamos en TARRÉS',NULL,'2026-05-03 09:06:49'),(99,18,'order.create','App\\Models\\Order',3,'success','31.221.209.41','https://usklleida.com/checkout','POST','Order #3 placed','{\"total\": \"15.00\"}','2026-05-03 09:07:52'),(100,NULL,'auth.login',NULL,NULL,'failure','84.78.59.7','https://usklleida.com/auth/login','POST','Failed login attempt for joanmestremorell@gmail.com',NULL,'2026-05-03 13:28:29'),(101,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-03 13:28:38'),(102,17,'auth.login',NULL,NULL,'success','104.28.34.175','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-03 13:33:47'),(103,17,'auth.logout',NULL,NULL,'success','104.28.34.175','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-03 13:37:37'),(104,17,'auth.login',NULL,NULL,'success','104.28.34.175','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-03 13:37:45'),(105,1,'auth.login',NULL,NULL,'success','79.117.209.71','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-04 09:02:08'),(106,NULL,'auth.register','App\\Models\\User',19,'success','185.208.223.136','https://usklleida.com/auth/register','POST','New user registered: brisda8@gmail.com',NULL,'2026-05-04 09:16:44'),(107,NULL,'auth.login',NULL,NULL,'failure','185.208.223.136','https://usklleida.com/auth/login','POST','Failed login attempt for brisda8@gmail.com',NULL,'2026-05-04 09:17:24'),(108,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-04 15:07:44'),(109,NULL,'auth.login',NULL,NULL,'failure','85.53.18.10','https://www.usklleida.com/auth/login','POST','Failed login attempt for lienzovital@gmail.com',NULL,'2026-05-04 17:34:41'),(110,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-04 17:35:39'),(111,NULL,'auth.register','App\\Models\\User',20,'success','85.53.18.10','https://www.usklleida.com/auth/register','POST','New user registered: lienzovital@gmail.com',NULL,'2026-05-04 17:47:55'),(112,20,'auth.login',NULL,NULL,'success','85.53.18.10','https://www.usklleida.com/auth/login','POST','User lienzovital@gmail.com logged in',NULL,'2026-05-04 17:51:50'),(113,20,'auth.logout',NULL,NULL,'success','85.53.18.10','https://www.usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-04 17:55:01'),(114,20,'auth.login',NULL,NULL,'success','85.53.18.10','https://www.usklleida.com/auth/login','POST','User lienzovital@gmail.com logged in',NULL,'2026-05-04 17:55:54'),(115,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-06 13:30:14'),(116,15,'auth.login',NULL,NULL,'success','176.80.66.141','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-08 15:31:12'),(117,1,'auth.login',NULL,NULL,'success','92.178.204.227','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-08 15:45:00'),(118,9,'auth.login',NULL,NULL,'success','92.178.204.227','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-08 15:45:37'),(119,NULL,'auth.register','App\\Models\\User',21,'success','31.221.169.216','https://usklleida.com/auth/register','POST','New user registered: uskjuanjo@gmail.com',NULL,'2026-05-08 15:46:17'),(120,17,'auth.login',NULL,NULL,'success','172.225.243.145','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-08 15:48:05'),(121,1,'admin.user.update','App\\Models\\User',21,'success','92.178.204.227','https://usklleida.com/admin/users/update','POST','User updated: uskjuanjo@gmail.com',NULL,'2026-05-08 15:56:46'),(122,NULL,'auth.login',NULL,NULL,'failure','92.178.204.227','https://usklleida.com/auth/login','POST','Failed login attempt for lienzovital@gmail.com',NULL,'2026-05-08 16:15:39'),(123,1,'admin.event.save','App\\Models\\Event',7,'success','92.178.204.227','https://usklleida.com/admin/events/save','POST','Event saved: autobuses',NULL,'2026-05-08 16:51:17'),(124,1,'event.register','App\\Models\\Event',7,'success','92.178.204.227','https://usklleida.com/event/register','POST','Registered for event: autobuses',NULL,'2026-05-08 16:52:43'),(125,15,'event.register','App\\Models\\Event',7,'success','176.80.66.141','https://usklleida.com/event/register','POST','Registered for event: autobusos',NULL,'2026-05-08 16:53:22'),(126,NULL,'auth.login',NULL,NULL,'failure','31.221.169.216','https://usklleida.com/auth/login','POST','Failed login attempt for uskjuanjo@gmail.com',NULL,'2026-05-08 16:53:37'),(127,21,'auth.login',NULL,NULL,'success','31.221.169.216','https://usklleida.com/auth/login','POST','User uskjuanjo@gmail.com logged in',NULL,'2026-05-08 16:54:46'),(128,17,'event.register','App\\Models\\Event',7,'success','104.28.34.175','https://usklleida.com/event/register','POST','Registered for event: autobusos',NULL,'2026-05-08 16:54:54'),(129,1,'admin.event.save','App\\Models\\Event',7,'success','92.178.204.227','https://usklleida.com/admin/events/save','POST','Event saved: autobuses',NULL,'2026-05-08 16:55:13'),(130,21,'event.register','App\\Models\\Event',7,'success','31.221.169.216','https://usklleida.com/event/register','POST','Registered for event: autobusos',NULL,'2026-05-08 16:57:39'),(131,1,'admin.event.save','App\\Models\\Event',8,'success','92.178.204.227','https://usklleida.com/admin/events/save','POST','Event saved: Estacion de autobuses de Lleida',NULL,'2026-05-08 17:14:25'),(132,17,'event.unregister','App\\Models\\Event',7,'success','104.28.34.174','https://usklleida.com/event/unregister','POST','Unregistered from event',NULL,'2026-05-08 17:14:48'),(133,1,'admin.event.delete',NULL,NULL,'success','92.178.204.227','https://usklleida.com/admin/events/delete','POST','Event deleted','{\"event_id\": \"7\"}','2026-05-08 17:42:10'),(134,1,'admin.event.delete',NULL,NULL,'success','92.178.204.227','https://usklleida.com/admin/events/delete','POST','Event deleted','{\"event_id\": \"8\"}','2026-05-08 17:42:31'),(135,NULL,'auth.login',NULL,NULL,'failure','83.45.89.211','https://usklleida.com/auth/login','POST','Failed login attempt for numabee@hotmail.com',NULL,'2026-05-08 20:24:34'),(136,NULL,'auth.login',NULL,NULL,'failure','83.45.89.211','https://usklleida.com/auth/login','POST','Failed login attempt for numabee@hotmail.com',NULL,'2026-05-09 00:31:58'),(137,NULL,'auth.login',NULL,NULL,'failure','83.45.89.211','https://usklleida.com/auth/login','POST','Failed login attempt for nuriamazobecerra@gmail.com',NULL,'2026-05-09 00:32:44'),(138,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-09 06:02:30'),(139,NULL,'auth.register','App\\Models\\User',22,'success','2.142.5.172','https://usklleida.com/auth/register','POST','New user registered: ribatlle@gmail.com',NULL,'2026-05-09 06:03:21'),(140,17,'auth.logout',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-09 06:04:21'),(141,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-09 06:04:24'),(142,NULL,'auth.register','App\\Models\\User',23,'success','31.221.204.64','https://usklleida.com/auth/register','POST','New user registered: punsi.angi@gmail.com',NULL,'2026-05-09 06:05:18'),(143,23,'event.register','App\\Models\\Event',4,'success','31.221.204.64','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a CERVERA',NULL,'2026-05-09 06:10:10'),(144,NULL,'auth.register','App\\Models\\User',24,'success','46.136.136.177','https://usklleida.com/auth/register','POST','New user registered: 7.1.99.alex@gmail.com',NULL,'2026-05-09 06:17:22'),(145,NULL,'auth.login',NULL,NULL,'failure','46.6.125.90','https://usklleida.com/auth/login','POST','Failed login attempt for paquitasanchezp@gmail.com',NULL,'2026-05-09 06:30:26'),(146,NULL,'auth.login',NULL,NULL,'failure','46.6.125.90','https://usklleida.com/auth/login','POST','Failed login attempt for paquitasanchezp@gmail.com',NULL,'2026-05-09 06:30:30'),(147,NULL,'auth.login',NULL,NULL,'failure','46.6.125.90','https://usklleida.com/auth/login','POST','Failed login attempt for paquitasanchezp@gmail.com',NULL,'2026-05-09 06:30:57'),(148,NULL,'auth.register','App\\Models\\User',25,'success','46.6.125.90','https://usklleida.com/auth/register','POST','New user registered: paquitasanchezp@gmail.com',NULL,'2026-05-09 06:32:18'),(149,NULL,'auth.login',NULL,NULL,'failure','46.6.125.90','https://usklleida.com/auth/login','POST','Failed login attempt for paquitasanchezp@gmail.com',NULL,'2026-05-09 06:32:39'),(150,NULL,'auth.login',NULL,NULL,'failure','46.6.125.90','https://usklleida.com/auth/login','POST','Failed login attempt for paquitasanchezp@gmail.com',NULL,'2026-05-09 06:32:44'),(151,NULL,'auth.register','App\\Models\\User',26,'success','95.19.139.53','https://usklleida.com/auth/register','POST','New user registered: csmoralejo@hotmail.com',NULL,'2026-05-09 06:38:00'),(152,NULL,'auth.register','App\\Models\\User',27,'success','79.156.67.126','https://usklleida.com/auth/register','POST','New user registered: fernando.grigelmo@gmail.com',NULL,'2026-05-09 06:40:13'),(153,26,'event.register','App\\Models\\Event',4,'success','95.19.139.53','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a CERVERA',NULL,'2026-05-09 06:43:52'),(154,27,'event.register','App\\Models\\Event',3,'success','79.156.67.126','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TARRÉS',NULL,'2026-05-09 06:44:26'),(155,26,'event.register','App\\Models\\Event',5,'success','95.19.139.53','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-09 06:44:51'),(156,26,'profile.update','App\\Models\\User',26,'success','95.19.139.53','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-09 06:47:04'),(157,26,'profile.update','App\\Models\\User',26,'success','95.19.139.53','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-09 06:49:03'),(158,15,'auth.login',NULL,NULL,'success','176.80.71.178','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-09 06:58:04'),(159,NULL,'auth.register','App\\Models\\User',28,'success','31.221.191.223','https://usklleida.com/auth/register','POST','New user registered: edupaso@hotmail.com',NULL,'2026-05-09 07:27:13'),(160,NULL,'auth.register','App\\Models\\User',29,'success','146.66.241.64','https://usklleida.com/auth/register','POST','New user registered: joanportavicente@gmail.com',NULL,'2026-05-09 07:28:07'),(161,NULL,'auth.register','App\\Models\\User',30,'success','146.66.241.64','https://usklleida.com/auth/register','POST','New user registered: pererosinach@gmail.com',NULL,'2026-05-09 07:34:18'),(162,NULL,'auth.register','App\\Models\\User',31,'success','79.116.106.99','https://usklleida.com/auth/register','POST','New user registered: rosamariysac@hotmail.com',NULL,'2026-05-09 07:58:49'),(163,NULL,'auth.register','App\\Models\\User',32,'success','31.4.189.192','https://usklleida.com/auth/register','POST','New user registered: nsanuy65@gmail.com',NULL,'2026-05-09 07:59:19'),(164,NULL,'auth.register','App\\Models\\User',33,'success','151.237.222.251','https://usklleida.com/auth/register','POST','New user registered: josep.esquerda@udl.cat',NULL,'2026-05-09 08:01:23'),(165,31,'auth.login',NULL,NULL,'success','79.116.106.99','https://usklleida.com/auth/login','POST','User rosamariysac@hotmail.com logged in',NULL,'2026-05-09 08:05:44'),(166,33,'auth.login',NULL,NULL,'success','151.237.222.251','https://usklleida.com/auth/login','POST','User josep.esquerda@udl.cat logged in',NULL,'2026-05-09 08:07:47'),(167,NULL,'auth.login',NULL,NULL,'failure','46.37.82.200','https://usklleida.com/auth/login','POST','Failed login attempt for numabe7788@gmail.com',NULL,'2026-05-09 08:11:52'),(168,NULL,'auth.register','App\\Models\\User',34,'success','37.14.96.218','https://usklleida.com/auth/register','POST','New user registered: mariamerce5@hotmail.com',NULL,'2026-05-09 08:12:21'),(169,1,'auth.login',NULL,NULL,'success','146.66.241.64','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-09 08:17:00'),(170,1,'admin.user.update','App\\Models\\User',7,'success','146.66.241.64','https://usklleida.com/admin/users/update','POST','User updated: numabe7788@gmail.com',NULL,'2026-05-09 08:17:47'),(171,1,'admin.user.toggle_verified','App\\Models\\User',7,'success','146.66.241.64','https://usklleida.com/admin/users/toggle-verified','POST','Verification set to true',NULL,'2026-05-09 08:17:53'),(172,NULL,'auth.login',NULL,NULL,'failure','46.37.82.200','https://usklleida.com/auth/login','POST','Failed login attempt for numabe7788@gmail.com',NULL,'2026-05-09 08:18:50'),(173,7,'auth.login',NULL,NULL,'success','46.37.82.200','https://usklleida.com/auth/login','POST','User numabe7788@gmail.com logged in',NULL,'2026-05-09 08:19:21'),(174,12,'auth.login',NULL,NULL,'success','90.68.158.87','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-09 11:12:54'),(175,NULL,'auth.register','App\\Models\\User',35,'success','31.4.205.10','https://usklleida.com/auth/register','POST','New user registered: aliciaguilo@gmail.com',NULL,'2026-05-09 11:21:19'),(176,33,'auth.login',NULL,NULL,'success','151.237.210.197','https://usklleida.com/auth/login','POST','User josep.esquerda@udl.cat logged in',NULL,'2026-05-09 11:22:49'),(177,NULL,'auth.login',NULL,NULL,'failure','146.66.241.64','https://usklleida.com/auth/login','POST','Failed login attempt for neurotao@gmail.com',NULL,'2026-05-09 11:25:12'),(178,9,'auth.login',NULL,NULL,'success','146.66.241.64','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-09 11:25:22'),(179,NULL,'auth.register','App\\Models\\User',36,'success','88.28.30.166','https://usklleida.com/auth/register','POST','New user registered: travisotetheone@gmail.com',NULL,'2026-05-09 11:44:05'),(180,NULL,'auth.register','App\\Models\\User',37,'success','31.221.176.247','https://usklleida.com/auth/register','POST','New user registered: annaviach5@gmail.com',NULL,'2026-05-09 11:48:33'),(181,NULL,'auth.register','App\\Models\\User',38,'success','62.36.96.89','https://usklleida.com/auth/register','POST','New user registered: susanabesagonill@gmail.com',NULL,'2026-05-09 12:06:18'),(182,NULL,'auth.register','App\\Models\\User',39,'success','79.154.199.159','https://usklleida.com/auth/register','POST','New user registered: ricreigv@gmail.com',NULL,'2026-05-09 14:09:47'),(183,NULL,'auth.register','App\\Models\\User',40,'success','91.126.28.233','https://usklleida.com/auth/register','POST','New user registered: lectora_cris@yahoo.es',NULL,'2026-05-09 14:43:20'),(184,15,'auth.login',NULL,NULL,'success','176.83.114.239','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-09 15:04:17'),(185,15,'auth.login',NULL,NULL,'success','79.157.39.236','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-09 16:17:54'),(186,NULL,'auth.register','App\\Models\\User',41,'success','79.157.60.167','https://usklleida.com/auth/register','POST','New user registered: msorri25@gmail.com',NULL,'2026-05-09 16:20:31'),(187,NULL,'auth.register','App\\Models\\User',42,'success','176.87.106.43','https://usklleida.com/auth/register','POST','New user registered: rebecamoses11@gmail.com',NULL,'2026-05-09 16:42:16'),(188,36,'auth.login',NULL,NULL,'success','95.127.42.11','https://usklleida.com/auth/login','POST','User travisotetheone@gmail.com logged in',NULL,'2026-05-09 16:58:31'),(189,NULL,'auth.login',NULL,NULL,'failure','46.136.117.62','https://usklleida.com/auth/login','POST','Failed login attempt for nsanuy65@gmail.com',NULL,'2026-05-09 18:19:04'),(190,32,'auth.login',NULL,NULL,'success','46.136.117.62','https://usklleida.com/auth/login','POST','User nsanuy65@gmail.com logged in',NULL,'2026-05-09 18:19:29'),(191,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-09 20:20:12'),(192,7,'auth.login',NULL,NULL,'success','83.45.89.211','https://usklleida.com/auth/login','POST','User numabe7788@gmail.com logged in',NULL,'2026-05-09 21:06:04'),(193,7,'event.register','App\\Models\\Event',4,'success','83.45.89.211','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a CERVERA',NULL,'2026-05-09 21:29:49'),(194,17,'admin.product.update','App\\Models\\Product',6,'success','84.78.59.7','https://usklleida.com/admin/products/6','PUT','Product updated',NULL,'2026-05-10 04:40:41'),(195,17,'admin.product.update','App\\Models\\Product',3,'success','84.78.59.7','https://usklleida.com/admin/products/3','PUT','Product updated',NULL,'2026-05-10 04:40:53'),(196,17,'admin.product.update','App\\Models\\Product',1,'success','84.78.59.7','https://usklleida.com/admin/products/1','PUT','Product updated',NULL,'2026-05-10 04:41:08'),(197,17,'admin.product.update','App\\Models\\Product',4,'success','84.78.59.7','https://usklleida.com/admin/products/4','PUT','Product updated',NULL,'2026-05-10 04:41:27'),(198,17,'admin.product.update','App\\Models\\Product',2,'success','84.78.59.7','https://usklleida.com/admin/products/2','PUT','Product updated',NULL,'2026-05-10 04:42:48'),(199,39,'auth.login',NULL,NULL,'success','79.154.199.159','https://usklleida.com/auth/login','POST','User ricreigv@gmail.com logged in',NULL,'2026-05-10 05:07:44'),(200,35,'auth.login',NULL,NULL,'success','79.156.76.98','https://usklleida.com/auth/login','POST','User aliciaguilo@gmail.com logged in',NULL,'2026-05-10 05:45:14'),(201,35,'auth.login',NULL,NULL,'success','79.156.76.98','https://usklleida.com/auth/login','POST','User aliciaguilo@gmail.com logged in',NULL,'2026-05-10 09:31:50'),(202,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-10 14:43:24'),(203,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-10 14:45:05'),(204,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-10 14:46:24'),(205,17,'auth.login',NULL,NULL,'success','104.28.34.174','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-10 14:47:42'),(206,17,'admin.user.toggle_verified','App\\Models\\User',34,'success','104.28.34.174','https://usklleida.com/admin/users/toggle-verified','POST','Verification set to true',NULL,'2026-05-10 14:59:54'),(207,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-10 15:37:17'),(208,30,'auth.login',NULL,NULL,'success','79.157.40.221','https://usklleida.com/auth/login','POST','User pererosinach@gmail.com logged in',NULL,'2026-05-10 19:55:26'),(209,8,'auth.login',NULL,NULL,'success','185.208.223.123','https://usklleida.com/auth/login','POST','User bartolomenavarroruiz@gmail.com logged in',NULL,'2026-05-10 20:50:01'),(210,8,'event.register','App\\Models\\Event',5,'success','185.208.223.123','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-10 20:52:33'),(211,NULL,'auth.login',NULL,NULL,'failure','85.53.23.126','https://usklleida.com/auth/login','POST','Failed login attempt for susanabesagonill@gmail.com',NULL,'2026-05-10 22:19:07'),(212,38,'auth.login',NULL,NULL,'success','85.53.23.126','https://usklleida.com/auth/login','POST','User susanabesagonill@gmail.com logged in',NULL,'2026-05-10 22:20:47'),(213,38,'event.register','App\\Models\\Event',5,'success','85.53.23.126','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-10 22:23:14'),(214,NULL,'auth.register','App\\Models\\User',43,'success','79.117.14.200','https://usklleida.com/auth/register','POST','New user registered: cinto.lopez@gmail.com',NULL,'2026-05-11 07:18:37'),(215,1,'auth.login',NULL,NULL,'success','79.117.209.71','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-11 09:06:37'),(216,38,'auth.login',NULL,NULL,'success','85.53.23.126','https://usklleida.com/auth/login','POST','User susanabesagonill@gmail.com logged in',NULL,'2026-05-11 10:16:06'),(217,17,'auth.login',NULL,NULL,'success','84.78.59.7','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-11 14:55:56'),(218,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-11 14:57:18'),(219,17,'profile.update','App\\Models\\User',17,'success','84.78.59.7','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-11 14:57:31'),(220,NULL,'auth.login',NULL,NULL,'failure','91.126.28.233','https://usklleida.com/auth/login','POST','Failed login attempt for lectora_cris@yahoo.es',NULL,'2026-05-11 16:05:51'),(221,NULL,'auth.login',NULL,NULL,'failure','91.126.28.233','https://usklleida.com/auth/login','POST','Failed login attempt for lectora_cris@yahoo.es',NULL,'2026-05-11 16:06:19'),(222,40,'auth.login',NULL,NULL,'success','91.126.28.233','https://usklleida.com/auth/login','POST','User lectora_cris@yahoo.es logged in',NULL,'2026-05-11 16:07:30'),(223,15,'auth.login',NULL,NULL,'success','79.157.43.111','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-11 16:51:05'),(224,12,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User joan@maclleida.com logged in',NULL,'2026-05-11 17:05:55'),(225,12,'event.register','App\\Models\\Event',5,'success','85.53.18.10','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 17:06:11'),(226,7,'auth.login',NULL,NULL,'success','185.208.223.2','https://usklleida.com/auth/login','POST','User numabe7788@gmail.com logged in',NULL,'2026-05-11 17:10:14'),(227,NULL,'auth.register','App\\Models\\User',44,'success','185.133.202.242','https://usklleida.com/auth/register','POST','New user registered: maragda11@gmail.com',NULL,'2026-05-11 17:11:32'),(228,7,'event.register','App\\Models\\Event',5,'success','185.208.223.2','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 17:14:38'),(229,44,'event.register','App\\Models\\Event',5,'success','185.133.202.242','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 17:16:58'),(230,29,'auth.login',NULL,NULL,'success','79.156.78.29','https://usklleida.com/auth/login','POST','User joanportavicente@gmail.com logged in',NULL,'2026-05-11 17:18:54'),(231,29,'event.register','App\\Models\\Event',5,'success','79.156.78.29','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 17:21:11'),(232,NULL,'auth.login',NULL,NULL,'failure','139.47.124.145','https://usklleida.com/auth/login','POST','Failed login attempt for iolan.andres@gmail.com',NULL,'2026-05-11 17:33:48'),(233,NULL,'auth.register','App\\Models\\User',45,'success','139.47.124.145','https://usklleida.com/auth/register','POST','New user registered: iolan.andres@gmail.com',NULL,'2026-05-11 17:34:52'),(234,NULL,'auth.register','App\\Models\\User',46,'success','79.156.69.113','https://usklleida.com/auth/register','POST','New user registered: inmayalmafenix2023@gmail.com',NULL,'2026-05-11 17:37:39'),(235,NULL,'auth.login',NULL,NULL,'failure','185.208.223.140','https://usklleida.com/auth/login','POST','Failed login attempt for brisda8@gmail.com',NULL,'2026-05-11 17:40:22'),(236,19,'auth.login',NULL,NULL,'success','185.208.223.140','https://usklleida.com/auth/login','POST','User brisda8@gmail.com logged in',NULL,'2026-05-11 17:40:39'),(237,19,'event.register','App\\Models\\Event',5,'success','185.208.223.140','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 17:41:30'),(238,19,'auth.logout',NULL,NULL,'success','185.208.223.140','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-11 17:46:03'),(239,NULL,'auth.register','App\\Models\\User',47,'success','79.117.109.154','https://usklleida.com/auth/register','POST','New user registered: mikaelaadela@gmail.com',NULL,'2026-05-11 18:08:35'),(240,8,'auth.login',NULL,NULL,'success','185.208.223.123','https://usklleida.com/auth/login','POST','User bartolomenavarroruiz@gmail.com logged in',NULL,'2026-05-11 18:43:30'),(241,8,'auth.logout',NULL,NULL,'success','185.208.223.123','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-11 18:45:26'),(242,NULL,'auth.register','App\\Models\\User',48,'success','79.157.11.4','https://usklleida.com/auth/register','POST','New user registered: emiliamuset@gmail.com',NULL,'2026-05-11 19:18:32'),(243,NULL,'auth.login',NULL,NULL,'failure','88.2.250.65','https://usklleida.com/auth/login','POST','Failed login attempt for jflamarich1@gmail.com',NULL,'2026-05-11 19:27:38'),(244,NULL,'auth.login',NULL,NULL,'failure','88.2.250.65','https://usklleida.com/auth/login','POST','Failed login attempt for jflamarich1@gmail.com',NULL,'2026-05-11 19:27:53'),(245,NULL,'auth.login',NULL,NULL,'failure','88.2.250.65','https://usklleida.com/auth/login','POST','Failed login attempt for jflamarich@telefonica.net',NULL,'2026-05-11 19:28:41'),(246,NULL,'auth.login',NULL,NULL,'failure','88.2.250.65','https://usklleida.com/auth/login','POST','Failed login attempt for jflamarich1@gmail.com',NULL,'2026-05-11 19:28:46'),(247,NULL,'auth.login',NULL,NULL,'failure','88.2.250.65','https://usklleida.com/auth/login','POST','Failed login attempt for jflamarich1@gmail.com',NULL,'2026-05-11 19:28:57'),(248,1,'auth.login',NULL,NULL,'success','85.53.18.10','https://usklleida.com/auth/login','POST','User info@usklleida.com logged in',NULL,'2026-05-11 19:36:41'),(249,NULL,'auth.register','App\\Models\\User',49,'success','88.2.250.65','https://usklleida.com/auth/register','POST','New user registered: jflamarich1@gmail.com',NULL,'2026-05-11 19:40:12'),(250,49,'event.register','App\\Models\\Event',5,'success','88.2.250.65','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 19:42:41'),(251,1,'admin.user.update','App\\Models\\User',49,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: jflamarich1@gmail.com',NULL,'2026-05-11 20:07:37'),(252,NULL,'auth.register','App\\Models\\User',50,'success','79.117.209.6','https://usklleida.com/auth/register','POST','New user registered: mariamerce06@gmail.com',NULL,'2026-05-11 20:54:32'),(253,NULL,'auth.login',NULL,NULL,'failure','79.117.209.6','https://usklleida.com/auth/login','POST','Failed login attempt for mariamerce06@gmail.com',NULL,'2026-05-11 20:55:09'),(254,15,'auth.login',NULL,NULL,'success','79.157.43.111','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-11 21:30:16'),(255,NULL,'auth.login',NULL,NULL,'failure','37.135.38.92','https://usklleida.com/auth/login','POST','Failed login attempt for juanjusw@gmail.com',NULL,'2026-05-11 21:33:37'),(256,NULL,'auth.login',NULL,NULL,'failure','37.135.38.92','https://usklleida.com/auth/login','POST','Failed login attempt for juanjusw@gmail.com',NULL,'2026-05-11 21:35:42'),(257,NULL,'auth.login',NULL,NULL,'failure','37.135.38.92','https://usklleida.com/auth/login','POST','Failed login attempt for uskjuanjo@gmail.com',NULL,'2026-05-11 21:36:27'),(258,21,'auth.login',NULL,NULL,'success','37.135.38.92','https://usklleida.com/auth/login','POST','User uskjuanjo@gmail.com logged in',NULL,'2026-05-11 21:37:38'),(259,21,'event.register','App\\Models\\Event',5,'success','37.135.38.92','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 21:38:12'),(260,21,'profile.update','App\\Models\\User',21,'success','37.135.38.92','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-11 21:39:34'),(261,21,'profile.update','App\\Models\\User',21,'success','37.135.38.92','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-11 21:39:54'),(262,21,'profile.update','App\\Models\\User',21,'success','37.135.38.92','https://usklleida.com/auth/update-profile','POST','Profile updated',NULL,'2026-05-11 21:41:53'),(263,1,'admin.challenge.update','App\\Models\\Challenge',1,'success','85.53.18.10','https://usklleida.com/admin/challenges/update','POST','Challenge updated: Capta una sonrisa',NULL,'2026-05-11 21:44:22'),(264,21,'admin.user.update','App\\Models\\User',21,'success','37.135.38.92','https://usklleida.com/admin/users/update','POST','User updated: uskjuanjo@gmail.com',NULL,'2026-05-11 22:15:44'),(265,21,'auth.logout',NULL,NULL,'success','37.135.38.92','https://usklleida.com/auth/logout','POST','User logged out',NULL,'2026-05-11 22:29:09'),(266,32,'auth.login',NULL,NULL,'success','46.136.117.62','https://usklleida.com/auth/login','POST','User nsanuy65@gmail.com logged in',NULL,'2026-05-11 23:23:40'),(267,32,'event.register','App\\Models\\Event',5,'success','46.136.117.62','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-11 23:26:06'),(268,38,'auth.login',NULL,NULL,'success','90.160.115.89','https://usklleida.com/auth/login','POST','User susanabesagonill@gmail.com logged in',NULL,'2026-05-12 15:57:26'),(269,15,'auth.login',NULL,NULL,'success','83.45.204.31','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-12 16:03:42'),(270,15,'admin.event.save','App\\Models\\Event',9,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Estació d\'autobusos de Lleida',NULL,'2026-05-12 16:12:54'),(271,15,'admin.event.save','App\\Models\\Event',10,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Estació d\'autobusos de Lleida',NULL,'2026-05-12 16:12:55'),(272,15,'admin.event.delete',NULL,NULL,'success','83.45.204.31','https://usklleida.com/admin/events/delete','POST','Event deleted','{\"event_id\": \"9\"}','2026-05-12 16:13:08'),(273,15,'admin.event.save','App\\Models\\Event',5,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TORRELAMEU',NULL,'2026-05-12 16:16:39'),(274,15,'admin.event.save','App\\Models\\Event',3,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a TARRÉS',NULL,'2026-05-12 16:20:44'),(275,15,'admin.event.save','App\\Models\\Event',4,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Dibuixem a CERVERA',NULL,'2026-05-12 16:21:12'),(276,15,'admin.product.delete','App\\Models\\Product',4,'success','83.45.204.31','https://usklleida.com/admin/products/4','DELETE','Product deleted',NULL,'2026-05-12 16:40:25'),(277,15,'admin.event.save','App\\Models\\Event',10,'success','83.45.204.31','https://usklleida.com/admin/events/save','POST','Event saved: Estació d\'autobusos de Lleida',NULL,'2026-05-12 16:48:14'),(278,15,'admin.product.delete','App\\Models\\Product',6,'success','83.45.204.31','https://usklleida.com/admin/products/6','DELETE','Product deleted',NULL,'2026-05-12 16:48:36'),(279,29,'auth.login',NULL,NULL,'success','104.28.88.137','https://usklleida.com/auth/login','POST','User joanportavicente@gmail.com logged in',NULL,'2026-05-12 16:49:44'),(280,15,'admin.product.delete','App\\Models\\Product',1,'success','83.45.204.31','https://usklleida.com/admin/products/1','DELETE','Product deleted',NULL,'2026-05-12 16:56:09'),(281,15,'admin.product.update','App\\Models\\Product',3,'success','83.45.204.31','https://usklleida.com/admin/products/3','PUT','Product updated',NULL,'2026-05-12 16:56:42'),(282,32,'auth.login',NULL,NULL,'success','46.136.117.62','https://usklleida.com/auth/login','POST','User nsanuy65@gmail.com logged in',NULL,'2026-05-12 16:58:57'),(283,32,'event.register','App\\Models\\Event',10,'success','46.136.117.62','https://usklleida.com/event/register','POST','Registered for event: Estació d\'autobusos de Lleida',NULL,'2026-05-12 17:00:15'),(284,15,'admin.product.update','App\\Models\\Product',2,'success','83.45.204.31','https://usklleida.com/admin/products/2','PUT','Product updated',NULL,'2026-05-12 17:03:46'),(285,15,'admin.challenge.update','App\\Models\\Challenge',1,'success','83.45.204.31','https://usklleida.com/admin/challenges/update','POST','Challenge updated: El repte del mes: Florència (Itàlia)',NULL,'2026-05-12 17:15:22'),(286,15,'admin.challenge.update','App\\Models\\Challenge',1,'success','83.45.204.31','https://usklleida.com/admin/challenges/update','POST','Challenge updated: El repte del mes: Mont-Saint-Michel (França)',NULL,'2026-05-12 17:16:52'),(287,15,'admin.challenge.update','App\\Models\\Challenge',1,'success','83.45.204.31','https://usklleida.com/admin/challenges/update','POST','Challenge updated: El repte del mes: Mont-Saint-Michel (França)',NULL,'2026-05-12 17:17:40'),(288,15,'admin.challenge.update','App\\Models\\Challenge',1,'success','83.45.204.31','https://usklleida.com/admin/challenges/update','POST','Challenge updated: El repte del mes: Mont-Saint-Michel (França)',NULL,'2026-05-12 17:17:42'),(289,15,'admin.challenge.delete',NULL,NULL,'success','83.45.204.31','https://usklleida.com/admin/challenges/delete','POST','Challenge deleted','{\"challenge_id\": \"1\"}','2026-05-12 17:19:54'),(290,15,'admin.challenge.create','App\\Models\\Challenge',2,'success','83.45.204.31','https://usklleida.com/admin/challenges','POST','Challenge created: El repte del mes: Mont-Saint-Michel (França)',NULL,'2026-05-12 17:20:09'),(291,15,'admin.product.update','App\\Models\\Product',3,'success','83.45.204.31','https://usklleida.com/admin/products/3','PUT','Product updated',NULL,'2026-05-12 17:22:31'),(292,15,'admin.product.update','App\\Models\\Product',3,'success','83.45.204.31','https://usklleida.com/admin/products/3','PUT','Product updated',NULL,'2026-05-12 17:22:31'),(293,15,'admin.product.update','App\\Models\\Product',2,'success','83.45.204.31','https://usklleida.com/admin/products/2','PUT','Product updated',NULL,'2026-05-12 17:23:39'),(294,17,'auth.login',NULL,NULL,'success','104.28.34.175','https://usklleida.com/auth/login','POST','User joanmestremorell@gmail.com logged in',NULL,'2026-05-12 17:37:52'),(295,15,'admin.product.create','App\\Models\\Product',7,'success','83.45.204.31','https://usklleida.com/admin/products','POST','Product created: Xapa',NULL,'2026-05-12 17:43:59'),(296,15,'auth.login',NULL,NULL,'success','83.45.204.31','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-12 18:06:07'),(297,43,'auth.login',NULL,NULL,'success','79.117.14.200','https://usklleida.com/auth/login','POST','User cinto.lopez@gmail.com logged in',NULL,'2026-05-12 21:35:31'),(298,NULL,'auth.login',NULL,NULL,'failure','38.254.126.227','https://usklleida.com/auth/login','POST','Failed login attempt for maragda11@gmail.com',NULL,'2026-05-13 00:07:17'),(299,NULL,'auth.login',NULL,NULL,'failure','38.254.126.227','https://usklleida.com/auth/login','POST','Failed login attempt for maragda11@gmail.com',NULL,'2026-05-13 00:07:37'),(300,NULL,'auth.login',NULL,NULL,'failure','38.254.126.227','https://usklleida.com/auth/login','POST','Failed login attempt for maragda11@gmail.com',NULL,'2026-05-13 00:08:08'),(301,NULL,'auth.login',NULL,NULL,'failure','38.254.126.227','https://usklleida.com/auth/login','POST','Failed login attempt for maragda11@gmail.com',NULL,'2026-05-13 00:08:42'),(302,44,'auth.login',NULL,NULL,'success','38.254.126.227','https://usklleida.com/auth/login','POST','User maragda11@gmail.com logged in',NULL,'2026-05-13 00:10:43'),(303,44,'event.register','App\\Models\\Event',10,'success','38.254.126.227','https://usklleida.com/event/register','POST','Registered for event: Estació d\'autobusos de Lleida',NULL,'2026-05-13 00:11:49'),(304,45,'auth.login',NULL,NULL,'success','139.47.124.145','https://usklleida.com/auth/login','POST','User iolan.andres@gmail.com logged in',NULL,'2026-05-13 05:25:27'),(305,45,'event.register','App\\Models\\Event',5,'success','139.47.124.145','https://usklleida.com/event/register','POST','Registered for event: Dibuixem a TORRELAMEU',NULL,'2026-05-13 05:26:59'),(306,15,'auth.login',NULL,NULL,'success','83.45.204.31','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-13 07:21:12'),(307,15,'auth.login',NULL,NULL,'success','83.45.204.31','https://usklleida.com/auth/login','POST','User marsalabella@gmail.com logged in',NULL,'2026-05-13 07:33:45'),(308,1,'admin.user.toggle_verified','App\\Models\\User',15,'success','85.53.18.10','https://usklleida.com/admin/users/toggle-verified','POST','Verification set to false',NULL,'2026-05-13 07:34:02'),(309,1,'admin.user.update','App\\Models\\User',15,'success','85.53.18.10','https://usklleida.com/admin/users/update','POST','User updated: marsalabella@gmail.com',NULL,'2026-05-13 07:34:40'),(310,9,'auth.login',NULL,NULL,'success','92.178.204.227','https://usklleida.com/auth/login','POST','User neurotao@gmail.com logged in',NULL,'2026-05-13 08:32:12');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_categories`
--

DROP TABLE IF EXISTS `blog_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name_ca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_es` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_categories`
--

LOCK TABLES `blog_categories` WRITE;
/*!40000 ALTER TABLE `blog_categories` DISABLE KEYS */;
INSERT INTO `blog_categories` VALUES (1,'eines','herramientas','Tools','Outils','Ferramentas','eines','2026-05-01 18:27:26','2026-05-01 18:27:26');
/*!40000 ALTER TABLE `blog_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_posts`
--

DROP TABLE IF EXISTS `blog_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title_ca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_es` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug_ca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug_es` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_ca` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_es` longtext COLLATE utf8mb4_unicode_ci,
  `content_en` longtext COLLATE utf8mb4_unicode_ci,
  `content_fr` longtext COLLATE utf8mb4_unicode_ci,
  `content_pt` longtext COLLATE utf8mb4_unicode_ci,
  `excerpt_ca` text COLLATE utf8mb4_unicode_ci,
  `excerpt_es` text COLLATE utf8mb4_unicode_ci,
  `excerpt_en` text COLLATE utf8mb4_unicode_ci,
  `excerpt_fr` text COLLATE utf8mb4_unicode_ci,
  `excerpt_pt` text COLLATE utf8mb4_unicode_ci,
  `featured_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_file_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `published_at` timestamp NULL DEFAULT NULL,
  `input_lang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ca',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_posts_slug_ca_unique` (`slug_ca`),
  UNIQUE KEY `blog_posts_slug_es_unique` (`slug_es`),
  KEY `blog_posts_user_id_foreign` (`user_id`),
  KEY `blog_posts_status_published_at_index` (`status`,`published_at`),
  KEY `blog_posts_category_id_index` (`category_id`),
  CONSTRAINT `blog_posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `blog_posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_posts`
--

LOCK TABLES `blog_posts` WRITE;
/*!40000 ALTER TABLE `blog_posts` DISABLE KEYS */;
INSERT INTO `blog_posts` VALUES (1,'El kit perfecte de sketcher: com triar i portar els materials per a una sortida urbana','El kit perfecto de sketcher: cómo elegir y transportar tus materiales para una salida urbana','The perfect sketcher\'s kit: how to choose and carry materials for an urban outing','Le kit parfait du croqueur : comment choisir et transporter son matériel pour une sortie en ville','O kit perfeito do desenhista: como escolher e transportar materiais para um passeio urbano','el-kit-perfecte-de-sketcher-com-triar-i-portar-els-materials-per-a-una-sortida-urbana','el-kit-perfecto-de-sketcher-como-elegir-y-transportar-tus-materiales-para-una-salida-urbana','Les sortides de dibuix urbà tenen alguna cosa especial: capturen el pols de la ciutat en directe. Però perquè l’experiència sigui fluida i sense entrebancs, és clau portar un kit ben pensat. No es tracta de carregar amb tot l’estudi, sinó d’escollir amb criteri.\r\n\r\nEl primer element imprescindible és el quadern. Opta per un bloc de mida manejable (A5 o similar), amb paper resistent si vols utilitzar aquarel·la. L’enquadernació també és important: els quaderns cosits o amb espiral permeten treballar amb comoditat a l’exterior.\r\n\r\nPel que fa a les eines de dibuix, menys és més. Un parell de retoladors calibrats o una estilogràfica amb tinta resistent a l’aigua solen ser suficients. Si prefereixes llapis, porta’n un o dos de diferent duresa, juntament amb una goma petita.\r\n\r\nEl color és opcional, però molt recomanable. Una capsa compacta d’aquarel·les de viatge, acompanyada d’un pinzell amb dipòsit d’aigua, simplifica molt el procés. També pots optar per llapis aquarel·lables o retoladors de color si busques una opció encara més pràctica.\r\n\r\nUn altre aspecte clau és com transportar-ho tot. Un estoig organitzat o una petita motxilla t’ajudarà a tenir-ho tot a mà. Pensa en l’accessibilitat: com menys hagis de remenar, més temps tindràs per dibuixar. Alguns sketchers prefereixen bandoleres o ronyoneres per moure’s amb més llibertat.\r\n\r\nNo oblidis els petits detalls que marquen la diferència: pinces per subjectar el paper si fa vent, una ampolla d’aigua, protecció solar i, si hi estaràs molta estona, alguna cosa per seure com un tamboret plegable.\r\n\r\nFinalment, adapta el teu kit al teu estil i al tipus de sortida. No és el mateix dibuixar en ple centre urbà que en un entorn natural. Amb l’experiència, aniràs afinant què necessites realment i què pots deixar a casa.\r\n\r\nPreparar el teu kit no és només una qüestió pràctica, també forma part del ritual creatiu. Quan tot està a punt, només queda sortir, observar i deixar que la ciutat passi al paper.','Las salidas de dibujo urbano tienen algo especial: capturan el pulso de la ciudad en directo. Pero para que la experiencia sea fluida y sin contratiempos, es clave llevar un kit bien pensado. No se trata de cargar con todo el estudio, sino de elegir con criterio.\r\n\r\nEl primer elemento imprescindible es el cuaderno. Opta por un bloc de tamaño manejable (A5 o similar), con papel resistente si vas a usar acuarela. La encuadernación también importa: los cuadernos cosidos o con espiral permiten trabajar con comodidad en exteriores.\r\n\r\nEn cuanto a herramientas de dibujo, menos es más. Un par de rotuladores calibrados o una estilográfica con tinta resistente al agua suelen ser suficientes. Si prefieres lápiz, lleva uno o dos de distinta dureza, junto con una goma pequeña.\r\n\r\nEl color es opcional, pero muy recomendable. Una caja compacta de acuarelas de viaje, acompañada de un pincel con depósito de agua, simplifica mucho el proceso. También puedes optar por lápices acuarelables o rotuladores de color si buscas algo aún más práctico.\r\n\r\nOtro aspecto clave es cómo transportar todo esto. Un estuche organizado o una pequeña mochila te ayudará a tenerlo todo a mano. Piensa en la accesibilidad: cuanto menos tengas que rebuscar, más tiempo tendrás para dibujar. Algunos sketchers prefieren bandoleras o riñoneras para moverse con mayor libertad.\r\n\r\nNo olvides los pequeños detalles que marcan la diferencia: pinzas para sujetar el papel si hace viento, una botella de agua, protección solar y, si vas a estar mucho tiempo, algo para sentarte como un taburete plegable.\r\n\r\nPor último, adapta tu kit a tu estilo y al tipo de salida. No es lo mismo dibujar en pleno centro urbano que en un entorno natural. Con la experiencia, irás afinando qué necesitas realmente y qué puedes dejar en casa.\r\n\r\nPreparar tu kit no es solo una cuestión práctica, también forma parte del ritual creativo. Cuando todo está listo, solo queda salir, observar y dejar que la ciudad pase al papel.','Urban sketching outings have something special: they capture the pulse of the city live. But for the experience to be smooth and hassle-free, it\'s crucial to bring a well-thought-out kit. It\'s not about lugging your entire studio around, but about choosing wisely.\r\n\r\nThe first essential item is the sketchbook. Opt for a manageable size (A5 or similar), with sturdy paper if you plan to use watercolours. The binding is also important: sewn or spiral-bound notebooks allow you to work comfortably outdoors.\r\n\r\nWhen it comes to drawing tools, less is more. A couple of calibrated markers or a fountain pen with water-resistant ink are usually enough. If you prefer pencils, take one or two of different hardness, along with a small rubber.\r\n\r\nColour is optional, but highly recommended. A compact travel watercolour set, accompanied by a water-tank brush, greatly simplifies the process. You can also opt for watercolour pencils or coloured markers if you\'re looking for an even more practical option.\r\n\r\nAnother key aspect is how to carry it all. An organised pencil case or a small rucksack will help you keep everything to hand. Think about accessibility: the less you have to rummage, the more time you\'ll have to draw. Some sketchers prefer cross-body bags or bum bags for more freedom of movement.\r\n\r\nDon\'t forget the small details that make a difference: pegs to hold down your paper if it\'s windy, a water bottle, sun cream and, if you\'re going to be out for a while, something to sit on like a folding stool.\n\nFinally, adapt your kit to your style and the type of outing. Drawing in the heart of a city is very different from doing so in a natural setting. With experience, you\'ll get better at working out what you really need and what you can leave at home.\n\nPreparing your kit isn\'t just a practical matter; it\'s also part of the creative ritual. Once everything is ready, all that\'s left is to go out, observe, and let the city flow onto the page.','Les sorties de croquis urbains ont quelque chose de spécial : elles capturent le pouls de la ville en direct. Mais pour que l\'expérience se déroule sans accroc, il est essentiel d\'emporter un kit bien pensé. Il ne s\'agit pas de trimballer tout votre atelier, mais de faire des choix judicieux.\r\n\r\nLe premier élément indispensable est le carnet de croquis. Optez pour un format maniable (A5 ou similaire), avec du papier résistant si vous prévoyez d\'utiliser des aquarelles. La reliure est également importante : les carnets cousus ou à spirale vous permettent de travailler confortablement en plein air.\r\n\r\nEn matière d\'outils de dessin, moins on en a, mieux c\'est. Quelques marqueurs calibrés ou un stylo plume à encre résistante à l\'eau suffisent généralement. Si vous préférez les crayons, emportez-en un ou deux de dureté différente, ainsi qu\'une petite gomme.\r\n\r\nLa couleur est facultative, mais fortement recommandée. Un coffret d\'aquarelles de voyage compact, accompagné d\'un pinceau à réservoir d\'eau, simplifie grandement le processus. Vous pouvez également opter pour des crayons aquarellables ou des marqueurs de couleur si vous recherchez une option encore plus pratique.\r\n\r\nUn autre aspect essentiel est la manière de tout transporter. Une trousse bien organisée ou un petit sac à dos vous aidera à garder tout à portée de main. Pensez à l\'accessibilité : moins vous aurez à fouiller, plus vous aurez de temps pour dessiner. Certains dessinateurs préfèrent les sacs en bandoulière ou les sacs banane pour plus de liberté de mouvement.\r\n\r\nN\'oubliez pas les petits détails qui font la différence : des pinces pour maintenir votre papier en place s\'il y a du vent, une bouteille d\'eau, de la crème solaire et, si vous comptez rester dehors longtemps, de quoi vous asseoir, comme un tabouret pliant.\n\nEnfin, adaptez votre matériel à votre style et au type de sortie. Dessiner en plein centre-ville n’est pas la même chose que dans un cadre naturel. Avec l’expérience, vous saurez mieux déterminer ce dont vous avez vraiment besoin et ce que vous pouvez laisser à la maison.\n\nPréparer votre trousse n’est pas seulement une question pratique ; cela fait aussi partie du rituel créatif. Quand tout est prêt, il ne reste plus qu’à sortir, observer et laisser la ville s’écouler sur la page.','As saídas para desenho urbano têm algo de especial: elas capturam o ritmo da cidade ao vivo. Mas, para que a experiência seja tranquila e sem complicações, é fundamental levar um kit bem planejado. Não se trata de carregar todo o seu estúdio, mas de fazer escolhas inteligentes.\r\n\r\nO primeiro item essencial é o caderno de desenho. Opte por um tamanho prático (A5 ou similar), com papel resistente se você planeja usar aquarelas. A encadernação também é importante: cadernos costurados ou com espiral permitem que você trabalhe confortavelmente ao ar livre.\r\n\r\nQuando se trata de ferramentas de desenho, menos é mais. Alguns marcadores calibrados ou uma caneta-tinteiro com tinta resistente à água geralmente são suficientes. Se você preferir lápis, leve um ou dois de durezas diferentes, junto com uma pequena borracha.\r\n\r\nA cor é opcional, mas altamente recomendada. Um conjunto compacto de aquarelas para viagem, acompanhado de um pincel com reservatório de água, simplifica muito o processo. Você também pode optar por lápis aquareláveis ou marcadores coloridos se estiver procurando uma opção ainda mais prática.\r\n\r\nOutro aspecto fundamental é como transportar tudo. Um estojo organizado ou uma pequena mochila vão ajudar você a manter tudo à mão. Pense na acessibilidade: quanto menos você tiver que vasculhar, mais tempo terá para desenhar. Alguns desenhistas preferem bolsas transversais ou bolsas de cintura para ter mais liberdade de movimento.\r\n\r\nNão se esqueça dos pequenos detalhes que fazem a diferença: prendedores para segurar o papel se estiver ventando, uma garrafa de água, protetor solar e, se você for ficar fora por muito tempo, algo para sentar, como um banquinho dobrável.\n\nPor fim, adapte seu kit ao seu estilo e ao tipo de passeio. Desenhar no meio do centro da cidade não é a mesma coisa que em um ambiente natural. Com a experiência, você ficará mais hábil em decidir o que realmente precisa e o que pode deixar em casa.\n\nPreparar seu kit não é apenas uma questão prática; também faz parte do ritual criativo. Quando tudo estiver pronto, basta sair, observar e deixar a cidade fluir para o papel.','Sortir a dibuixar amb un grup com Urban Sketchers Lleida és una experiència creativa i social única. Preparar bé el teu kit de sketcher et permetrà centrar-te en el més important: observar, gaudir i dibuixar. En aquest article t’expliquem com escollir els materials adequats i portar-los de manera pràctica i lleugera.','Salir a dibujar con un grupo como Urban Sketchers Lleida es una experiencia creativa y social única. Preparar bien tu kit de sketcher te permitirá centrarte en lo importante: observar, disfrutar y dibujar. En este artículo te contamos cómo elegir los materiales adecuados y llevarlos de forma práctica y ligera.','Going out to draw with a group like Urban Sketchers Lleida is a unique creative and social experience. Preparing your sketcher kit properly will allow you to focus on what matters most: observing, enjoying and drawing. In this article we explain how to choose the right materials and carry them in a practical, lightweight way.','Sortir dessiner avec un groupe comme Urban Sketchers Lleida est une expérience créative et sociale unique. Bien préparer votre trousse de dessin vous permettra de vous concentrer sur l\'essentiel : observer, profiter et dessiner. Dans cet article, nous vous expliquons comment choisir le matériel adéquat et le transporter de manière pratique et légère.','Sair para desenhar com um grupo como o Urban Sketchers Lleida é uma experiência criativa e social única. Preparar seu kit de desenho adequadamente permitirá que você se concentre no que mais importa: observar, apreciar e desenhar. Neste artigo, explicamos como escolher os materiais certos e transportá-los de maneira prática e leve.','blog/kT2W7qnz4YdTjS2gp6xt61XAIMfiNRK1fTO8YnEq.png',NULL,1,12,'published','2026-05-01 20:27:00','ca','2026-05-01 18:42:40','2026-05-11 21:55:17');
/*!40000 ALTER TABLE `blog_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_passengers`
--

DROP TABLE IF EXISTS `car_passengers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_passengers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `car_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `seats_reserved` tinyint unsigned NOT NULL DEFAULT '1',
  `joined_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `car_passengers_car_id_user_id_unique` (`car_id`,`user_id`),
  KEY `car_passengers_user_id_foreign` (`user_id`),
  CONSTRAINT `car_passengers_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  CONSTRAINT `car_passengers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_passengers`
--

LOCK TABLES `car_passengers` WRITE;
/*!40000 ALTER TABLE `car_passengers` DISABLE KEYS */;
INSERT INTO `car_passengers` VALUES (1,2,18,1,'2026-05-03 09:06:36');
/*!40000 ALTER TABLE `car_passengers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `driver_id` bigint unsigned NOT NULL,
  `pickup_point` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seats_available` tinyint unsigned NOT NULL DEFAULT '4',
  `observations` text COLLATE utf8mb4_unicode_ci,
  `departure_time` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cars_event_id_foreign` (`event_id`),
  KEY `cars_driver_id_index` (`driver_id`),
  CONSTRAINT `cars_driver_id_foreign` FOREIGN KEY (`driver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cars_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (2,3,9,'balafia',2,'no fumo','2026-05-09 09:00:00','2026-05-02 11:19:51','2026-05-02 11:19:51'),(5,5,7,'Jardiland',3,'Sortiré d\'Aitona i aniré per la A2 parant al Jardiland si ve algú, tant d\'anada com de tornada.','2026-05-23 09:00:00','2026-05-11 17:19:35','2026-05-11 17:19:35');
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cart_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cart_items_cart_id_product_id_product_variant_id_unique` (`cart_id`,`product_id`,`product_variant_id`),
  KEY `cart_items_product_id_foreign` (`product_id`),
  KEY `cart_items_product_variant_id_foreign` (`product_variant_id`),
  CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (3,5,3,NULL,1,'2026-05-02 10:37:31','2026-05-02 10:37:31');
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `carts_user_id_unique` (`user_id`),
  CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (2,1,'2026-04-19 07:44:15','2026-04-19 07:44:15'),(4,13,'2026-04-29 11:59:08','2026-04-29 11:59:08'),(5,12,'2026-05-02 10:37:31','2026-05-02 10:37:31'),(6,9,'2026-05-02 12:48:24','2026-05-02 12:48:24'),(8,40,'2026-05-09 14:49:29','2026-05-09 14:49:29'),(9,15,'2026-05-09 17:37:39','2026-05-09 17:37:39'),(10,7,'2026-05-09 21:28:35','2026-05-09 21:28:35'),(11,21,'2026-05-11 22:12:28','2026-05-11 22:12:28'),(12,32,'2026-05-12 17:03:20','2026-05-12 17:03:20');
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenge_submissions`
--

DROP TABLE IF EXISTS `challenge_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `challenge_submissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `challenge_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_winner` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `challenge_submissions_challenge_id_user_id_unique` (`challenge_id`,`user_id`),
  KEY `challenge_submissions_challenge_id_index` (`challenge_id`),
  KEY `challenge_submissions_user_id_index` (`user_id`),
  CONSTRAINT `challenge_submissions_challenge_id_foreign` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenge_submissions`
--

LOCK TABLES `challenge_submissions` WRITE;
/*!40000 ALTER TABLE `challenge_submissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `challenge_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenges`
--

DROP TABLE IF EXISTS `challenges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `challenges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title_ca` text COLLATE utf8mb4_unicode_ci,
  `title_es` text COLLATE utf8mb4_unicode_ci,
  `title_en` text COLLATE utf8mb4_unicode_ci,
  `title_fr` text COLLATE utf8mb4_unicode_ci,
  `title_pt` text COLLATE utf8mb4_unicode_ci,
  `description_ca` text COLLATE utf8mb4_unicode_ci,
  `description_es` text COLLATE utf8mb4_unicode_ci,
  `description_en` text COLLATE utf8mb4_unicode_ci,
  `description_fr` text COLLATE utf8mb4_unicode_ci,
  `description_pt` text COLLATE utf8mb4_unicode_ci,
  `theme_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `publish_to_instagram` tinyint(1) NOT NULL DEFAULT '0',
  `instagram_media_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `winner_submission_id` bigint unsigned DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `challenges_status_index` (`status`),
  KEY `challenges_starts_at_index` (`starts_at`),
  KEY `challenges_ends_at_index` (`ends_at`),
  KEY `challenges_created_by_foreign` (`created_by`),
  CONSTRAINT `challenges_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenges`
--

LOCK TABLES `challenges` WRITE;
/*!40000 ALTER TABLE `challenges` DISABLE KEYS */;
INSERT INTO `challenges` VALUES (2,'El repte del mes: Mont-Saint-Michel (França)','El reto mensual: Mont-Saint-Michel (Francia)','The monthly challenge: Mont-Saint-Michel (France)','Le défi du mois : le Mont-Saint-Michel (France)','O desafio mensal: Mont-Saint-Michel (França)','Rememorem els Viatges Virtuals.\nDibuixa qualsevol vista o racó del Mont-Saint-Michel','Recordemos los viajes virtuales.\nDibuja cualquier vista o rincón del Mont-Saint-Michel','Let\'s remember the Virtual Trips.\nDraw any view or corner of Mont-Saint-Michel','Souvenons-nous des voyages virtuels.\nDessinez n\'importe quelle vue ou recoin du Mont-Saint-Michel','Vamos relembrar as Viagens Virtuais.\nDesenhe qualquer vista ou recanto do Mont-Saint-Michel','challenges/dDR0eFYKRxugxDQZcf1BkBBJHSSIUGuhJstO8Jbh.jpg','2026-05-01 00:00:00','2026-05-31 23:59:00','active',0,NULL,NULL,15,'2026-05-12 17:20:09','2026-05-12 17:20:09');
/*!40000 ALTER TABLE `challenges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` tinyint unsigned DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comments_event_id_index` (`event_id`),
  KEY `comments_user_id_index` (`user_id`),
  KEY `comments_status_index` (`status`),
  CONSTRAINT `comments_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,3,17,'no puc quedarme a dinar',NULL,'rejected','2026-05-02 17:23:19','2026-05-10 14:59:28'),(2,3,17,'soc joan mestre. abans he posat que no me quedo a dinar,  i surt anonimo.  ????',NULL,'rejected','2026-05-02 17:24:20','2026-05-10 14:59:26'),(3,5,38,'Nos vemos allí.',4,'approved','2026-05-10 22:22:23','2026-05-12 16:24:34'),(4,5,17,'Ho sentó no puc venir tinc una sortida amb Res Non Verba al CAstell d’Encús. Ja us explicare si Val la pena fer una sortida nostra.. Ultimament tinc mala Sort entre aniversaris i altres no puc venir.',NULL,'approved','2026-05-12 17:44:58','2026-05-12 17:47:58'),(5,5,17,'Hey Soc joan Mestre  el comentari anterior que no puc venir es meu. No es Anónimo.\r\nQ',NULL,'approved','2026-05-12 17:46:34','2026-05-12 17:48:06');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_logs`
--

DROP TABLE IF EXISTS `email_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sent` tinyint(1) NOT NULL DEFAULT '0',
  `error_message` text COLLATE utf8mb4_unicode_ci,
  `sent_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `email_logs_user_email_index` (`user_email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_verifications`
--

DROP TABLE IF EXISTS `email_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_verifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_verifications_token_unique` (`token`),
  KEY `email_verifications_user_id_index` (`user_id`),
  KEY `email_verifications_token_index` (`token`),
  CONSTRAINT `email_verifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_verifications`
--

LOCK TABLES `email_verifications` WRITE;
/*!40000 ALTER TABLE `email_verifications` DISABLE KEYS */;
INSERT INTO `email_verifications` VALUES (3,1,'5f958258479ce18ca0778d54c7d695b1d6f879aa68eb08bae08476999f067361','2026-04-19 21:29:50','2026-04-18 21:29:50'),(4,1,'f23d6557e05d200925c8015aa47cbcfcc35570ea42a9da3e798e358dbbf3dc23','2026-04-19 21:32:39','2026-04-18 21:32:39'),(7,7,'55b0d959b6d5781e0f001ecd9c4d70aaf08195908d8bd22bf19563a279e86d16','2026-04-22 07:54:14','2026-04-21 07:54:14'),(15,15,'8a91090e5c0f685c8c13b38d290d2d94cd470a148c5c2a78a8f4f0feed95b03d','2026-05-02 13:25:00','2026-05-01 13:25:00'),(21,21,'9dde346ae6da41e71d97f1c1223ae4ae58ba3fd487f6e8e5f867b48e2abb2311','2026-05-09 17:46:16','2026-05-08 15:46:16'),(34,34,'c3df2fe9ec3bd53391e0f9c1890a7f6889168797607d70fc4989bb9d6f9bdb79','2026-05-10 10:12:21','2026-05-09 08:12:21'),(50,50,'bc2629f2b438007142d6d075531cd84e563b826b9564626145a75e864edc45a3','2026-05-12 22:54:32','2026-05-11 20:54:32');
/*!40000 ALTER TABLE `email_verifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_pdfs`
--

DROP TABLE IF EXISTS `event_pdfs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_pdfs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` int unsigned DEFAULT NULL,
  `uploaded_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `event_pdfs_uploaded_by_foreign` (`uploaded_by`),
  KEY `event_pdfs_event_id_index` (`event_id`),
  CONSTRAINT `event_pdfs_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `event_pdfs_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_pdfs`
--

LOCK TABLES `event_pdfs` WRITE;
/*!40000 ALTER TABLE `event_pdfs` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_pdfs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_registrations`
--

DROP TABLE IF EXISTS `event_registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_registrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `offers_car` tinyint(1) NOT NULL DEFAULT '0',
  `joined_car_id` int unsigned DEFAULT NULL,
  `wants_bus` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('registered','attended','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'registered',
  `registered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_registrations_event_id_user_id_unique` (`event_id`,`user_id`),
  KEY `event_registrations_user_id_foreign` (`user_id`),
  KEY `event_registrations_status_index` (`status`),
  CONSTRAINT `event_registrations_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `event_registrations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_registrations`
--

LOCK TABLES `event_registrations` WRITE;
/*!40000 ALTER TABLE `event_registrations` DISABLE KEYS */;
INSERT INTO `event_registrations` VALUES (2,3,12,1,NULL,0,'registered','2026-05-02 10:37:14'),(3,3,9,0,NULL,0,'registered','2026-05-02 11:19:18'),(4,3,17,1,NULL,0,'registered','2026-05-02 17:22:50'),(5,3,15,0,NULL,0,'registered','2026-05-02 18:25:34'),(6,4,15,0,NULL,0,'registered','2026-05-02 18:27:57'),(7,3,18,0,NULL,0,'registered','2026-05-03 09:06:49'),(12,4,23,0,NULL,0,'registered','2026-05-09 06:10:10'),(13,4,26,0,NULL,0,'registered','2026-05-09 06:43:52'),(14,3,27,0,NULL,0,'registered','2026-05-09 06:44:26'),(15,5,26,0,NULL,0,'registered','2026-05-09 06:44:51'),(16,4,7,0,NULL,0,'registered','2026-05-09 21:29:49'),(17,5,8,0,NULL,0,'registered','2026-05-10 20:52:33'),(18,5,38,0,NULL,0,'registered','2026-05-10 22:23:14'),(19,5,12,0,NULL,0,'registered','2026-05-11 17:06:11'),(20,5,7,1,NULL,0,'registered','2026-05-11 17:14:38'),(21,5,44,0,NULL,0,'registered','2026-05-11 17:16:58'),(22,5,29,0,NULL,0,'registered','2026-05-11 17:21:11'),(23,5,19,0,NULL,0,'registered','2026-05-11 17:41:30'),(24,5,49,0,NULL,0,'registered','2026-05-11 19:42:41'),(25,5,21,0,NULL,0,'registered','2026-05-11 21:38:12'),(26,5,32,0,NULL,0,'registered','2026-05-11 23:26:06'),(27,10,32,0,NULL,0,'registered','2026-05-12 17:00:15'),(28,10,44,0,NULL,0,'registered','2026-05-13 00:11:49'),(29,5,45,0,NULL,0,'registered','2026-05-13 05:26:59');
/*!40000 ALTER TABLE `event_registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `description_ca` text COLLATE utf8mb4_unicode_ci,
  `description_es` text COLLATE utf8mb4_unicode_ci,
  `description_fr` text COLLATE utf8mb4_unicode_ci,
  `description_pt` text COLLATE utf8mb4_unicode_ci,
  `description_en` text COLLATE utf8mb4_unicode_ci,
  `event_date` datetime NOT NULL,
  `departure_location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `departure_location_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departure_location_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departure_location_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departure_location_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departure_location_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departure_coordinates` text COLLATE utf8mb4_unicode_ci,
  `event_location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_location_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_location_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_location_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_location_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_location_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_coordinates` text COLLATE utf8mb4_unicode_ci,
  `google_maps_url` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_participants` int unsigned DEFAULT NULL,
  `needs_cars` tinyint(1) NOT NULL DEFAULT '0',
  `has_food` tinyint(1) NOT NULL DEFAULT '0',
  `has_bus` tinyint(1) NOT NULL DEFAULT '0',
  `bus_seats` int unsigned NOT NULL DEFAULT '0',
  `bus_price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EUR',
  `status` enum('draft','published','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `publish_to_instagram` tinyint(1) NOT NULL DEFAULT '0',
  `instagram_media_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `input_lang` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'es',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `events_status_index` (`status`),
  KEY `events_event_date_index` (`event_date`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (3,'Dibuixem a TARRÉS','Dibuixem a TARRÉS','Dibujamos en TARRÉS','Nous dessinons à TARRÉS','Nós desenhamos em TARRÉS','We draw in TARRÉS','Amb motiu de l\'exposició de pintures del nostre company Pere Rosinach.\r\nTrobada: 10:00 h. al Sindicat de Tarrés. (Tot just a l\'entrar al poble)\r\nRestaurante y Apartamentos Rurales El Sindicat de Tarrés\r\nA l\'arribar visitarem l\'exposició guiada pel Pere\r\nTot seguit dibuixem pel poble, foto de grup a les 13:30 h.','Amb motiu de l\'exposició de pintures del nostre company Pere Rosinach.\r\nTrobada: 10:00 h. al Sindicat de Tarrés. (Tot just a l\'entrar al poble)\r\nRestaurante y Apartamentos Rurales El Sindicat de Tarrés\r\nA l\'arribar visitarem l\'exposició guiada pel Pere\r\nTot seguit dibuixem pel poble, foto de grup a les 13:30 h.','Con motivo de la exposición de pintura de nuestro compañero Pere Rosinach.\r\nQuedamos a las 10:00 h en el Sindicat de Tarrés. (Justo al entrar en el pueblo)\nRestaurante y Apartamentos Rurales El Sindicat de Tarrés\nAl llegar, visitaremos la exposición, guiados por Pere.\nDespués, dibujaremos por el pueblo y nos haremos una foto de grupo a las 13:30 h.','À l\'occasion de l\'exposition de peintures de notre collègue Pere Rosinach.\r\nRendez-vous : 10 h au Sindicat de Tarrés. (Juste à l\'entrée du village)\nRestaurant et gîtes ruraux El Sindicat de Tarrés\nÀ notre arrivée, nous visiterons l\'exposition, guidés par Pere.\nEnsuite, nous dessinerons dans les environs du village, avec une photo de groupe à 13 h 30.','Para marcar a exposição de pintura do nosso colega Pere Rosinach.\r\nEncontro: 10h no Sindicat de Tarrés. (Logo na entrada da vila)\nRestaurante e Apartamentos Rurais El Sindicat de Tarrés\nAo chegarmos, visitaremos a exposição, guiados pelo Pere.\nEm seguida, desenharemos pela vila, com uma foto de grupo às 13h30.','To mark the painting exhibition by our colleague Pere Rosinach.\r\nMeeting: 10:00 am at the Sindicat de Tarrés. (Just as you enter the village)\nRestaurant and Rural Apartments El Sindicat de Tarrés\nOn arrival, we will visit the exhibition, guided by Pere.\nAfterwards, we will draw around the village, with a group photo at 1:30 pm.','2026-05-09 10:00:00','',NULL,NULL,NULL,NULL,NULL,NULL,'C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','Rua Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida','41.4228470,1.0195198','https://www.google.com/maps/place/Restaurante+y+Apartamentos+Rurales+El+Sindicat+de+Tarr%C3%A9s/@41.4230607,1.0156649,709m/data=!3m1!1e3!4m9!3m8!1s0x12a6b08994c1b259:0x5477da0999fe654d!5m2!4m1!1i2!8m2!3d41.4230567!4d1.0182398!16s%2Fg%2F1td827ks?entry=ttu&g_ep=EgoyMDI2MDQyNi4wIKXMDSoASAFQAw%3D%3D','events/4mR7i4zIds1O74WUMlQmmac8hiSw91Wxp30sdbCQ.jpg','1c8GNpKI4J6UbObw9uBbO5qVMgr1HNxc6',NULL,1,0,0,0,0.00,0.00,'EUR','completed',0,NULL,'ca','2026-04-29 06:48:49','2026-05-12 16:20:44'),(4,'Dibuixem a CERVERA','Dibuixem a CERVERA','Dibujamos en CERVERA','Nous dessinons à CERVERA','Nós desenhamos em CERVERA','We draw in CERVERA','Trobada conjunta amb els companys d\'USk Anoia\r\nTrobada: 10:00 h. davant la Universitat\r\nFoto final: 13:00 h.','Trobada conjunta amb els companys d\'USk Anoia\r\nTrobada: 10:00 h. davant la Universitat\r\nFoto final: 13:00 h.','Quedada conjunta con los compañeros de USk Anoia\nQuedamos: a las 10:00 h frente a la Universidad\nFoto final: a las 13:00 h','Rencontre conjointe avec les collègues d\'USk Anoia\nRendez-vous : 10 h devant l\'université\nPhoto de fin : 13 h','Encontro conjunto com os colegas do USk Anoia\nEncontro: 10h em frente à Universidade\nFoto final: 13h','Joint meet-up with the USk Anoia colleagues\nMeet: 10:00 am in front of the University\nFinal photo: 1:00 pm','2026-05-10 10:10:00','',NULL,NULL,NULL,NULL,NULL,NULL,'Plaça de la Universitat, 25200 Cervera, Lleida','Plaça de la Universitat, 25200 Cervera, Lleida','Plaça de la Universitat, 25200 Cervera, Lleida','Plaça de la Universitat, 25200 Cervera, Lleida','Plaça de la Universitat, 25200 Cervera, Lleida','Plaça de la Universitat, 25200 Cervera, Lleida','41.6707893,1.2737011','https://www.google.com/maps/place/Universidad+de+Cervera/@41.6706271,1.2716339,830m/data=!3m1!1e3!4m15!1m8!3m7!1s0x12a4214b8fd4e777:0x8d2ebac3d94fdd64!2sUniversidad+de+Cervera!8m2!3d41.6706231!4d1.2742035!10e1!16s%2Fm%2F011x3h4j!3m5!1s0x12a4214b8fd4e777:0x8d2ebac3d94fdd64!8m2!3d41.6706231!4d1.2742035!16s%2Fm%2F011x3h4j?entry=ttu&g_ep=EgoyMDI2MDQyNi4wIKXMDSoASAFQAw%3D%3D','events/JRDpaMjHZ7ta4zd2kVCexS0A9waoA5S5vlYrQXMj.jpg','1a4bguARSEqxVkKuuK6eSASr6mAwxbf1g',NULL,1,0,0,0,0.00,0.00,'EUR','completed',0,NULL,'ca','2026-04-30 13:17:55','2026-05-12 16:21:12'),(5,'Dibuixem a TORRELAMEU','Dibuixem a TORRELAMEU','Dibujamos en TORRELAMEU','Nous dessinons à TORRELAMEU','Nós desenhamos em TORRELAMEU','We draw in TORRELAMEU','Dibuixem a TORRELAMEU\r\ndavant l\'Ajuntament\r\nL\'Ajuntament ens obsequiarà\r\namb una caixa de fruita','Dibuixem a TORRELAMEU\r\ndavant l\'Ajuntament\r\nL\'Ajuntament ens obsequiarà\r\namb una caixa de fruita','Dibujamos en TORRELAMEU\nfrente al Ayuntamiento\nEl Ayuntamiento nos invitará\na una caja de fruta','Nous dessinons à TORRELAMEU\ndevant la mairie\nLa mairie nous offrira\nune corbeille de fruits','Desenhamos em TORRELAMEU\nem frente à Prefeitura\nA Prefeitura nos oferecerá\numa cesta de frutas','We draw in TORRELAMEU\nin front of the Town Hall\nThe Town Hall will treat us\nto a box of fruit','2026-05-23 10:10:00','',NULL,NULL,NULL,NULL,NULL,NULL,'Trobada davant de l\'Ajuntament de TORRELAMEU','Trobada davant de l\'Ajuntament de TORRELAMEU','Quedamos delante del Ayuntamiento de Torrelameu','Rendez-vous devant la mairie de Torrelameu','Encontro em frente à Prefeitura de Torrelameu','Meeting in front of Torrelameu Town Hall','41.7043481,0.7028965','https://maps.app.goo.gl/kmKCaBbi2FoKDcvH7','events/8f1shjNpndq1BqBDYSx52tZStwVNuY4jhMaeVYlO.jpg','1EII7cLXA8fpZdK3xmGkws_K_QYGu9tmZ',NULL,1,0,0,0,0.00,0.00,'EUR','published',0,NULL,'ca','2026-04-30 13:20:51','2026-05-12 16:16:39'),(6,'Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Reafirmació agermanament USk Lleida i USk Castelló\r\nPrograma:\r\n10:00 h. Trobada i recepció dels USk Castelló\r\n10:15 h. Signatura de la reafirmació al Castell del Rei (La Suda)\r\n10:30 h. Parlaments i Joan Ramon González ens farà una breu introducció del vincle de la Suda amb la Corona d\'Aragó.\r\n11:00 h. Dibuix Iliure per la Seu Vella i el Turó. 13:45 h. Foto de grup.\r\n14:00 h. Dinar a la Casa de la Volta dins la Seu Vella.','Reafirmació agermanament USk Lleida i USk Castelló\r\nPrograma:\r\n10:00 h. Trobada i recepció dels USk Castelló\r\n10:15 h. Signatura de la reafirmació al Castell del Rei (La Suda)\r\n10:30 h. Parlaments i Joan Ramon González ens farà una breu introducció del vincle de la Suda amb la Corona d\'Aragó.\r\n11:00 h. Dibuix Iliure per la Seu Vella i el Turó. 13:45 h. Foto de grup.\r\n14:00 h. Dinar a la Casa de la Volta dins la Seu Vella.','Reafirmación del hermanamiento entre USk Lleida y USk Castelló\nPrograma:\n10:00 h. Reunión y recepción a cargo de USk Castelló\n10:15 h. Firma de la reafirmación en el Castillo del Rey (La Suda)\r\n10:30 h. Discursos, y Joan Ramon González ofrecerá una breve introducción sobre la relación de La Suda con la Corona de Aragón.\n11:00 h. Dibujo libre en la Seu Vella y en el Turó. 13:45 h. Foto de grupo.\n14:00 h. Almuerzo en la Casa de la Volta, dentro de la Seu Vella.','Réaffirmation du jumelage entre USk Lleida et USk Castelló\nProgramme :\n10 h : Rencontre et accueil par USk Castelló\n10 h 15 : Signature de la réaffirmation au Château du Roi (La Suda)\r\n10 h 30 Discours, et Joan Ramon González fera une brève présentation du lien entre La Suda et la Couronne d\'Aragon.\n11 h 00 Dessin libre dans l\'ancienne cathédrale et sur la colline. 13 h 45 Photo de groupe.\n14 h 00 Déjeuner à la Casa de la Volta, à l\'intérieur de l\'ancienne cathédrale.','Reafirmação da irmandade entre a USk Lleida e a USk Castelló\nPrograma:\n10h00 Encontro e recepção pela USk Castelló\n10h15 Assinatura da reafirmação no Castelo do Rei (La Suda)\r\n10h30 Discursos, e Joan Ramon González fará uma breve introdução sobre a ligação da Suda com a Coroa de Aragão.\n11h00 Desenho livre na Seu Vella e no Turó. 13h45 Foto de grupo.\n14h00 Almoço na Casa de la Volta, dentro da Seu Vella.','Reaffirmation of the sisterhood between USk Lleida and USk Castelló\nProgramme:\n10:00 a.m. Meeting and reception by USk Castelló\n10:15 a.m. Signing of the reaffirmation at the Castle of the King (La Suda)\r\n10:30 a.m. Speeches, and Joan Ramon González will give a brief introduction to the Suda\'s connection with the Crown of Aragon.\n11:00 a.m. Free drawing in the Seu Vella and on the Turó. 1:45 p.m. Group photo.\n2:00 p.m. Lunch at the Casa de la Volta inside the Seu Vella.','2026-04-25 10:00:00','',NULL,NULL,NULL,NULL,NULL,NULL,'Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','Turó de la Seu Vella','41.6179603,0.6242765','https://www.google.com/maps/place/Tur%C3%B3+de+la+Seu+Vella,+Calle+Tur%C3%B3+de+la+Seu+Vella,+25002+Lleida,+L%C3%A9rida/@41.6179603,0.6242765,830m/data=!3m2!1e3!4b1!4m6!3m5!1s0x12a6e069b99b5d1f:0x62eb30b7accf91c3!8m2!3d41.6179563!4d0.6268568!16s%2Fg%2F122tpgmm?entry=ttu&g_ep=EgoyMDI2MDQyNi4wIKXMDSoASAFQAw%3D%3D','events/4K7HuIxVu0yYd6JeHXArbyfcnh7Qa872tIUManDa.jpg','1XuRHYbVCfhnEIevXRO5iyWydirIZlayu',NULL,0,1,0,0,0.00,0.00,'EUR','completed',0,NULL,'ca','2026-05-01 17:01:54','2026-05-11 17:20:47'),(10,'Estació d\'autobusos de Lleida','Estació d\'autobusos de Lleida','Estación de autobuses de Lleida','Gare routière de Lleida','Terminal rodoviário de Lleida','Lleida bus station','Dibuixem a la nova Estació d\'Autobusos, al costat de l\'estació de tren.','Dibuixem a la nova Estació d\'Autobusos, al costat de l\'estació de tren.','Dibujamos en la nueva estación de autobuses, junto a la estación de tren.','Nous dessinons à la nouvelle gare routière, à côté de la gare ferroviaire.','Desenhamos na nova rodoviária, ao lado da estação ferroviária.','We draw at the new Bus Station, next to the train station.','2026-06-06 10:00:00','',NULL,NULL,NULL,NULL,NULL,NULL,'Plaça de Berenguer IV, s/n  Lleida','Plaça de Berenguer IV, s/n  Lleida','Plaza Berenguer IV, n.º 1, Lleida','Place Berenguer IV, n° 1, Lleida','Praça Berenguer IV, nº 1, Lleida','Berenguer IV Square, no. 1 Lleida',NULL,'https://maps.app.goo.gl/pDcbiY4qFTcko6j2A','events/dUg67dr4C3nuVeX7WRNmxasLW64xTcDKJasTCAKN.jpg',NULL,NULL,0,0,0,0,0.00,0.00,'EUR','published',0,NULL,'ca','2026-05-12 16:12:55','2026-05-12 16:48:14');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_menus`
--

DROP TABLE IF EXISTS `food_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `description_ca` text COLLATE utf8mb4_unicode_ci,
  `description_es` text COLLATE utf8mb4_unicode_ci,
  `description_fr` text COLLATE utf8mb4_unicode_ci,
  `description_pt` text COLLATE utf8mb4_unicode_ci,
  `description_en` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primero',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `max_orders` int unsigned DEFAULT NULL,
  `order_deadline` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `input_lang` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'es',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `food_menus_event_id_index` (`event_id`),
  KEY `food_menus_category_index` (`category`),
  CONSTRAINT `food_menus_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_menus`
--

LOCK TABLES `food_menus` WRITE;
/*!40000 ALTER TABLE `food_menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `food_menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_orders`
--

DROP TABLE IF EXISTS `food_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `quantity` tinyint unsigned NOT NULL DEFAULT '1',
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `order_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `food_orders_menu_id_foreign` (`menu_id`),
  KEY `food_orders_user_id_index` (`user_id`),
  KEY `food_orders_status_index` (`status`),
  CONSTRAINT `food_orders_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `food_menus` (`id`) ON DELETE CASCADE,
  CONSTRAINT `food_orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_orders`
--

LOCK TABLES `food_orders` WRITE;
/*!40000 ALTER TABLE `food_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `food_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hero_slides`
--

DROP TABLE IF EXISTS `hero_slides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hero_slides` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image_desktop` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_mobile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_file_id_desktop` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_file_id_mobile` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_text_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `input_lang` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'es',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `hero_slides_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hero_slides`
--

LOCK TABLES `hero_slides` WRITE;
/*!40000 ALTER TABLE `hero_slides` DISABLE KEYS */;
INSERT INTO `hero_slides` VALUES (1,'hero/3NHaBLFg4gyQFMEeFcRKMigH30ccrtbnTbRNjFDu.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,0,1,'','2026-04-18 21:47:15'),(2,'hero/7CqWo4mq8ksiJRHUOWjkJyKKvuE1RD1jPeYyI5cw.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,1,1,'','2026-04-18 21:47:23'),(3,'hero/gEzmPEVV68nzRXRp5in9TjTv6V4CCp9iWdrCJCDu.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,2,1,'','2026-04-18 21:47:30'),(4,'hero/rNPiJyYURpWtXMtKp6S7CfjIRmkg1dxcRHq47Jta.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,3,1,'','2026-04-18 21:47:49'),(5,'hero/vSJvJEFw7VV0zkkVeS40DpeoQlJdZcgFvf9m0ZLg.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,4,1,'','2026-04-18 21:48:07'),(6,'hero/va8M8jBvan6p82dAaULlxcjnSf463ey73QifPFjM.jpg',NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,5,1,'','2026-04-18 21:48:18'),(7,'hero/KKeOmvw3sccV03abVPNuaBveea4pBKJfYMKvCOk5.jpg',NULL,NULL,NULL,'Tarrés by Pere Rocinach','Tarrés by Pere Rocinach','Tarrés, de Pere Rocinach','Tarrés par Pere Rocinach','Tarrés, de Pere Rocinach','Tarrés by Pere Rocinach',6,0,'ca','2026-05-10 06:47:46'),(8,'hero/11BnlhCNZKbv3Iwks7lXKlU2MtrsmgPYTbVOSB6X.jpg',NULL,NULL,NULL,'Family a Tarrès','Family a Tarrès','Familia en Tarrès','Une famille à Tarrès','Família em Tarrès','Family at Tarrès',7,1,'ca','2026-05-10 06:49:44');
/*!40000 ALTER TABLE `hero_slides` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instagram_posts`
--

DROP TABLE IF EXISTS `instagram_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instagram_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `embed_html` text COLLATE utf8mb4_unicode_ci,
  `thumbnail_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caption` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `instagram_posts_post_url_unique` (`post_url`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instagram_posts`
--

LOCK TABLES `instagram_posts` WRITE;
/*!40000 ALTER TABLE `instagram_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `instagram_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_04_16_150545_add_legacy_columns_to_users_table',1),(5,'2026_04_16_150601_create_events_table',1),(6,'2026_04_16_150602_create_event_registrations_table',1),(7,'2026_04_16_150603_create_cars_table',1),(8,'2026_04_16_150604_create_car_passengers_table',1),(9,'2026_04_16_150605_create_food_menus_table',1),(10,'2026_04_16_150606_create_food_orders_table',1),(11,'2026_04_16_150607_create_payments_table',1),(12,'2026_04_16_150608_create_comments_table',1),(13,'2026_04_16_150609_create_photos_table',1),(14,'2026_04_16_150610_create_event_pdfs_table',1),(15,'2026_04_16_150611_create_email_verifications_table',1),(16,'2026_04_16_150612_create_password_resets_table',1),(17,'2026_04_16_150613_create_email_logs_table',1),(18,'2026_04_16_150614_create_notifications_table',1),(19,'2026_04_16_150615_create_settings_table',1),(20,'2026_04_16_150616_create_user_access_logs_table',1),(21,'2026_04_16_150617_create_hero_slides_table',1),(22,'2026_04_17_183153_add_i18n_fields',1),(23,'2026_04_17_183747_change_user_locale_default_to_ca',1),(24,'2026_04_18_110008_add_avatar_to_users_table',1),(25,'2026_04_18_112702_add_avatar_style_to_users_table',1),(26,'2026_04_18_141225_create_products_table',1),(27,'2026_04_18_141238_create_carts_table',1),(28,'2026_04_18_141238_create_orders_table',1),(29,'2026_04_18_141238_create_product_variants_table',1),(30,'2026_04_18_141239_create_cart_items_table',1),(31,'2026_04_18_141239_create_order_items_table',1),(32,'2026_04_18_181940_make_product_translations_nullable',1),(33,'2026_04_18_193327_create_videos_table',1),(34,'2026_04_18_223132_add_manager_to_users_role_enum',2),(35,'2026_04_28_142221_create_sketcher_posts_table',3),(36,'2026_04_28_142221_create_sketcher_profiles_table',3),(37,'2026_04_28_151254_create_activity_logs_table',3),(38,'2026_04_28_211934_add_cover_image_and_instagram_to_sketcher_profiles',4),(39,'2026_04_28_214551_add_is_approved_to_photos',5),(40,'2026_04_28_220427_create_instagram_posts_table',6),(41,'2026_04_28_220427_create_sketch_of_months_table',6),(42,'2026_04_28_220453_create_challenges_table',7),(43,'2026_04_28_220454_create_challenge_submissions_table',1),(44,'2026_04_28_222848_create_user_streaks_table',8),(45,'2026_04_28_222855_add_onboarding_fields_to_users',8),(46,'2026_04_29_212601_add_drive_avatar_file_id_to_users_table',9),(47,'2026_04_29_212601_add_drive_file_id_to_events_table',9),(48,'2026_04_29_212601_add_drive_file_id_to_products_table',9),(49,'2026_04_29_212601_add_drive_file_ids_to_hero_slides_table',9),(50,'2026_04_29_213802_add_drive_file_id_to_sketcher_posts_table',9),(51,'2026_04_29_213802_add_drive_file_ids_to_sketcher_profiles_table',9),(52,'2026_04_29_213856_create_sketcher_equipment_table',9),(53,'2026_04_29_223548_create_site_settings_table',10),(54,'2026_04_29_225751_make_tools_description_nullable_on_sketcher_profiles_table',11),(55,'2026_04_30_182322_make_event_id_nullable_on_photos_table',12),(56,'2026_04_30_220640_create_pwa_installs_table',13),(57,'2026_05_01_141244_create_blog_categories_table',14),(58,'2026_05_01_141244_create_blog_posts_table',14),(59,'2026_05_02_132949_add_payment_status_to_orders_table',15),(60,'2026_05_02_153855_add_publish_to_instagram_to_events_table',16),(61,'2026_05_02_153902_add_publish_to_instagram_to_challenges_table',16),(62,'2026_05_02_153908_add_publish_to_instagram_to_photos_table',16);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci,
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `notifications_user_id_index` (`user_id`),
  KEY `notifications_read_index` (`read`),
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,'event_reminder','Recordatori: Girona','Recorda que l\'activitat \"Girona\" és el 30/04/2026 a girona. Fins aviat!','\"{\\\"event_id\\\":1}\"',0,'2026-04-28 10:59:00'),(2,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 06:48:49'),(3,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 06:48:49'),(4,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 06:48:50'),(6,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 21:45:28'),(7,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 21:45:28'),(8,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 21:45:28'),(10,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-04-29 21:45:28'),(11,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',0,'2026-04-30 13:17:56'),(14,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',0,'2026-04-30 13:17:56'),(15,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-04-30 13:20:51'),(16,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-04-30 13:20:51'),(18,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-04-30 13:20:51'),(20,9,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-05-02 11:19:18'),(22,1,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(23,5,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(24,8,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(25,9,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(27,13,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(28,14,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(29,15,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-02 17:41:59'),(30,17,'new_event','¡Nuevo evento!','Nuevo evento: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',1,'2026-05-02 17:41:59'),(31,15,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-05-02 18:25:34'),(32,15,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',0,'2026-05-02 18:27:58'),(33,18,'registration_confirmation','Inscripción confirmada','Te has inscrito a Dibujamos en TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-05-03 09:06:49'),(34,9,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-08 07:00:02'),(35,12,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-08 07:00:03'),(36,15,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-08 07:00:03'),(37,17,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',1,'2026-05-08 07:00:03'),(38,18,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-08 07:00:03'),(39,1,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(40,5,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(41,8,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(42,9,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(43,12,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(44,13,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(45,14,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(46,15,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(48,18,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(49,19,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(50,20,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:51:18'),(52,1,'registration_confirmation','Inscripción confirmada','Te has inscrito a autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:52:43'),(53,15,'registration_confirmation','Inscripció confirmada','T\'has inscrit a autobusos','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:53:22'),(55,1,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(56,5,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(57,8,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(58,9,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(59,12,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(60,13,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(61,14,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(62,15,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(64,18,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(65,19,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(66,20,'new_event','¡Nuevo evento!','Nuevo evento: autobuses','\"{\\\"event_id\\\":7}\"',0,'2026-05-08 16:55:14'),(69,1,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(70,5,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(71,8,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(72,9,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(73,12,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(74,13,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(75,14,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(76,15,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(78,18,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(79,19,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(80,20,'new_event','¡Nuevo evento!','Nuevo evento: Estacion de autobuses de Lleida','\"{\\\"event_id\\\":8}\"',0,'2026-05-08 17:14:26'),(82,23,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',0,'2026-05-09 06:10:10'),(83,26,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',0,'2026-05-09 06:43:53'),(84,27,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TARRÉS','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 06:44:26'),(85,26,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-09 06:44:51'),(86,27,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 07:00:03'),(87,15,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-09 07:00:03'),(88,23,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-09 07:00:03'),(89,26,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-09 07:00:03'),(90,9,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 07:30:03'),(91,12,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 07:30:03'),(92,15,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 07:30:03'),(93,17,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',1,'2026-05-09 07:30:03'),(94,18,'event_reminder','Recordatori: Dibuixem a TARRÉS','Recorda que l\'activitat \"Dibuixem a TARRÉS\" és el 09/05/2026 a C/ Montserrat, s/n, 25480 Tarrés Les Garrigues, Lleida, Lleida. Fins aviat!','\"{\\\"event_id\\\":3}\"',0,'2026-05-09 07:30:03'),(95,7,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a CERVERA','\"{\\\"event_id\\\":4}\"',1,'2026-05-09 21:29:50'),(96,7,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',1,'2026-05-10 07:00:03'),(97,15,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-10 07:30:03'),(98,23,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-10 07:30:03'),(99,26,'event_reminder','Recordatori: Dibuixem a CERVERA','Recorda que l\'activitat \"Dibuixem a CERVERA\" és el 10/05/2026 a Plaça de la Universitat, 25200 Cervera, Lleida. Fins aviat!','\"{\\\"event_id\\\":4}\"',0,'2026-05-10 07:30:03'),(100,8,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-10 20:52:34'),(101,38,'registration_confirmation','Inscripción confirmada','Te has inscrito a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-10 22:23:14'),(102,12,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-11 17:06:12'),(103,7,'registration_confirmation','Inscripción confirmada','Te has inscrito a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',1,'2026-05-11 17:14:38'),(104,44,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-11 17:16:58'),(105,29,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-11 17:21:11'),(106,19,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',1,'2026-05-11 17:41:30'),(107,49,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-11 19:42:41'),(109,32,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',1,'2026-05-11 23:26:06'),(110,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:54'),(111,5,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:54'),(112,7,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(113,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(114,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(115,12,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(116,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(117,14,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(118,15,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(119,17,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(120,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(121,18,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(122,19,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(123,5,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(124,20,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(125,7,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(126,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(127,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(128,12,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(129,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:55'),(130,21,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:55'),(131,14,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(132,22,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(133,15,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(134,23,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(135,17,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(136,24,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(137,18,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(138,25,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(139,19,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(140,26,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(141,20,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(142,27,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(143,21,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(144,22,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(145,23,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(146,24,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(147,28,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(148,25,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(149,29,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(150,26,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(151,30,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(152,27,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(153,31,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(154,28,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(155,32,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(156,29,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(157,33,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:56'),(158,30,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:56'),(159,34,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(160,31,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(161,35,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(162,32,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(163,36,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(164,33,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(165,37,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(166,34,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(167,38,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(168,35,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(169,39,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(170,36,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(171,40,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(172,37,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(173,41,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(174,38,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(175,42,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(176,39,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(177,43,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(178,40,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(179,44,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(180,41,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(181,45,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(182,42,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(183,43,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(184,46,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(185,47,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(186,44,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(187,48,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:57'),(188,45,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:57'),(189,49,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":9}\"',0,'2026-05-12 16:12:58'),(190,46,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:58'),(191,47,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:58'),(192,48,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:58'),(193,49,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:12:58'),(194,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(195,5,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(196,7,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(197,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(198,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(199,12,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(200,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(201,14,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(202,15,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(203,17,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(204,18,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:39'),(205,19,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(206,20,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(207,21,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(208,22,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(209,23,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(210,24,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(211,25,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(212,26,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(213,27,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(214,28,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(215,29,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(216,30,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(217,31,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(218,32,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(219,33,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:40'),(220,34,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(221,35,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(222,36,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(223,37,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(224,38,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(225,39,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(226,40,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(227,41,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(228,42,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(229,43,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(230,44,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(231,45,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(232,46,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(233,47,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(234,48,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(235,49,'new_event','Nou esdeveniment!','Nou esdeveniment: Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-12 16:16:41'),(236,1,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:14'),(237,5,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:14'),(238,7,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:14'),(239,8,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:14'),(240,9,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:14'),(241,12,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(242,13,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(243,14,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(244,15,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(245,17,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(246,18,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(247,19,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(248,20,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(249,21,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(250,22,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(251,23,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(252,24,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(253,25,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(254,26,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(255,27,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(256,28,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:15'),(257,29,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(258,30,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(259,31,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(260,32,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(261,33,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(262,34,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(263,35,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(264,36,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(265,37,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(266,38,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(267,39,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(268,40,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:16'),(269,41,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(270,42,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(271,43,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(272,44,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(273,45,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(274,46,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(275,47,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(276,48,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(277,49,'new_event','Nou esdeveniment!','Nou esdeveniment: Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 16:48:17'),(278,32,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-12 17:00:15'),(279,44,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Estació d\'autobusos de Lleida','\"{\\\"event_id\\\":10}\"',0,'2026-05-13 00:11:49'),(280,45,'registration_confirmation','Inscripció confirmada','T\'has inscrit a Dibuixem a TORRELAMEU','\"{\\\"event_id\\\":5}\"',0,'2026-05-13 05:26:59');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(8,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  KEY `order_items_product_variant_id_foreign` (`product_variant_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,3,NULL,'Cadira',NULL,1,45.00,45.00,'2026-04-18 20:16:12','2026-04-18 20:16:12'),(2,2,3,NULL,'Cadira',NULL,1,45.00,45.00,'2026-05-02 12:47:35','2026-05-02 12:47:35');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `shipping_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_postal_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'USK-2026-0001',45.00,'paid','bizum','pending','2026-04-18 20:45:12',NULL,'juan ruiz martin','reus 4','lleida','25001','645756993','2026-04-18 20:16:12','2026-04-18 20:45:12'),(2,9,'USK-2026-0002',70.00,'paid','bizum','pending','2026-05-02 12:49:01',NULL,NULL,NULL,NULL,NULL,NULL,'2026-05-02 12:47:35','2026-05-02 12:49:01'),(3,18,'USK-2026-0003',15.00,'cancelled','bizum','pending',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-05-03 09:07:52','2026-05-11 21:59:21');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `password_resets_token_unique` (`token`),
  KEY `password_resets_user_id_index` (`user_id`),
  KEY `password_resets_token_index` (`token`),
  CONSTRAINT `password_resets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
INSERT INTO `password_resets` VALUES (2,15,'5743ba5330a74dbd4268d3f81f9aa6b19102427b63264315efc3c45010870a0e','2026-05-01 14:31:27','2026-05-01 13:31:27'),(4,20,'0db315f81db3761928b98bd7aa01c16fdebd07850a7ac90d5d7c709799f5b7bf','2026-05-08 19:16:47','2026-05-08 16:16:47'),(9,46,'800409e46aea241cc70064baaa916bc2b2878af6d7ef312735c72f087bd4d357','2026-05-11 20:40:17','2026-05-11 17:40:17');
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `event_id` bigint unsigned DEFAULT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_type` enum('registration','food','car','bus','other','event_registration') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'other',
  `payment_method` enum('cash','bank_transfer','card','paypal','bizum') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','user_confirmed','completed','cancelled','refunded','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `user_confirmed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_user_id_index` (`user_id`),
  KEY `payments_event_id_index` (`event_id`),
  KEY `payments_order_id_index` (`order_id`),
  KEY `payments_status_index` (`status`),
  CONSTRAINT `payments_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE SET NULL,
  CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `food_orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `payments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photos`
--

DROP TABLE IF EXISTS `photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned DEFAULT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `drive_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_size` int unsigned DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `file_type` enum('photo','pdf','map','sketch') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'photo',
  `sort_order` int NOT NULL DEFAULT '0',
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uploaded_by` bigint unsigned NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_approved` tinyint(1) NOT NULL DEFAULT '1',
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by` bigint unsigned DEFAULT NULL,
  `publish_to_instagram` tinyint(1) NOT NULL DEFAULT '0',
  `instagram_media_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `photos_uploaded_by_foreign` (`uploaded_by`),
  KEY `photos_event_id_index` (`event_id`),
  KEY `photos_file_type_index` (`file_type`),
  KEY `photos_approved_by_foreign` (`approved_by`),
  CONSTRAINT `photos_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `photos_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `photos_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photos`
--

LOCK TABLES `photos` WRITE;
/*!40000 ALTER TABLE `photos` DISABLE KEYS */;
INSERT INTO `photos` VALUES (9,NULL,'event_files/sCj7U290ntQNPnf5wASYoUIsJrpHs48v26NuTAyx.jpg','1qpAPSNesI8tilHOIS_7MKCP53jeYrFN6','https://lh3.googleusercontent.com/d/1qpAPSNesI8tilHOIS_7MKCP53jeYrFN6=w1000','image/jpeg',426939,NULL,'photo',1,NULL,NULL,1,'2026-04-30 19:38:05',1,'2026-05-11 21:10:40',NULL,0,NULL),(10,NULL,'event_files/l6BX9nmgpd4ruiYyyhsSx9G7ckuRgGh1SiGDvN0g.jpg','1ypfdaEt0nkQMsjzDfTtoYjrX5Wr54UwB','https://lh3.googleusercontent.com/d/1ypfdaEt0nkQMsjzDfTtoYjrX5Wr54UwB=w1000','image/jpeg',523987,NULL,'photo',2,NULL,NULL,1,'2026-04-30 19:38:50',1,'2026-05-11 21:10:40',NULL,0,NULL),(11,NULL,'event_files/nmgN744EX0E2kv1rqPqDGWj2eaaUIsfghdJ3OBx1.jpg','1pzx9TJV05REg3yLiv9iWbVvaKyzLs_ID','https://lh3.googleusercontent.com/d/1pzx9TJV05REg3yLiv9iWbVvaKyzLs_ID=w1000','image/jpeg',489990,NULL,'photo',3,NULL,NULL,1,'2026-04-30 19:38:55',1,'2026-05-11 21:10:40',NULL,0,NULL),(12,NULL,'event_files/O9FuKJq96jvw6RHNb95qnWqFRJr6jQpre8E5ySxm.jpg','1bAsWJMrBnTPXRLf8U_AFXdsBBhLMtMde','https://lh3.googleusercontent.com/d/1bAsWJMrBnTPXRLf8U_AFXdsBBhLMtMde=w1000','image/jpeg',524903,NULL,'photo',4,NULL,NULL,1,'2026-04-30 19:39:00',1,'2026-05-11 21:10:40',NULL,0,NULL),(13,NULL,'event_files/jTCfUjsdjWK6K1LTpUao1i6QN7sGg5d6QHjaOQc1.jpg','1swzLuphw3jcrqjxdCJ0fX0UMA-egf6fQ','https://lh3.googleusercontent.com/d/1swzLuphw3jcrqjxdCJ0fX0UMA-egf6fQ=w1000','image/jpeg',373287,NULL,'photo',5,NULL,NULL,1,'2026-04-30 19:39:04',1,'2026-05-11 21:10:40',NULL,0,NULL),(14,NULL,'event_files/hroj313629kcSQQKDbfundeojFLK4IiWczKKgmzU.jpg','1sVfJU8pll93lAUP5eDPaw6Hr0u0OGiTl','https://lh3.googleusercontent.com/d/1sVfJU8pll93lAUP5eDPaw6Hr0u0OGiTl=w1000','image/jpeg',302020,NULL,'photo',6,NULL,NULL,1,'2026-04-30 19:39:11',1,'2026-05-11 21:10:40',NULL,0,NULL),(15,NULL,'event_files/Z763Z21lLkHA1GinpMioHv0975UnNLr8h2vOH0RP.jpg','13xk1hY4c5cqAL4HgwEJgK1RdaMYfyPn6','https://lh3.googleusercontent.com/d/13xk1hY4c5cqAL4HgwEJgK1RdaMYfyPn6=w1000','image/jpeg',280495,NULL,'photo',7,NULL,NULL,1,'2026-04-30 19:39:16',1,'2026-05-11 21:10:40',NULL,0,NULL),(16,NULL,'event_files/bA9o4TNbS2TYVCfFXg2SXPThCYFXcQMNPabhCunN.jpg','1-v4sUoSz-hb52c9wMwXELQ35urewkzNo','https://lh3.googleusercontent.com/d/1-v4sUoSz-hb52c9wMwXELQ35urewkzNo=w1000','image/jpeg',510665,NULL,'photo',8,NULL,NULL,1,'2026-04-30 19:39:20',1,'2026-05-11 21:10:40',NULL,0,NULL),(17,NULL,'event_files/3qn4PEuSd1b2sWRXueK9eGjPq871FRw9sO8Em5jD.jpg','1qWkmf1jq_9epznhmMzc-sAv3bWIzfbsY','https://lh3.googleusercontent.com/d/1qWkmf1jq_9epznhmMzc-sAv3bWIzfbsY=w1000','image/jpeg',317469,NULL,'photo',9,NULL,NULL,1,'2026-04-30 19:39:26',1,'2026-05-11 21:10:40',NULL,0,NULL),(18,NULL,'event_files/pOhak0Cs4LIzXnPzZurkGIsfEbkXQRAnKwN071BB.jpg','1pSplqzkrnWw80il2CIN9kptLiql2qIe3','https://lh3.googleusercontent.com/d/1pSplqzkrnWw80il2CIN9kptLiql2qIe3=w1000','image/jpeg',322831,NULL,'photo',10,NULL,NULL,1,'2026-04-30 19:39:31',1,'2026-05-11 21:10:40',NULL,0,NULL),(19,NULL,'event_files/wCESlN7yA7uQWcsYHjFfOG6JHVjH6McfFV5uHl7P.jpg','18DvT_tbYyFfBD1Ilf4lEPP-DHPXTxYAu','https://lh3.googleusercontent.com/d/18DvT_tbYyFfBD1Ilf4lEPP-DHPXTxYAu=w1000','image/jpeg',616126,NULL,'photo',11,NULL,NULL,1,'2026-04-30 19:39:37',1,'2026-05-11 21:10:40',NULL,0,NULL),(20,NULL,'event_files/CSHxrHJWmqQ5hFrsn8saaN8CvJbI5sv4B53m47Py.jpg','1EMkkEvHlP3x-tWb0djCwa14Cly2Qmrb_','https://lh3.googleusercontent.com/d/1EMkkEvHlP3x-tWb0djCwa14Cly2Qmrb_=w1000','image/jpeg',334453,NULL,'photo',12,NULL,NULL,1,'2026-04-30 19:39:41',1,'2026-05-11 21:10:40',NULL,0,NULL),(21,NULL,'event_files/yf1tBkTwAFOcybnIpq7E4Aom4XkaiaZfIVwBxsnB.jpg','1Swlz0aOGoScYNUjyRcLYBfFxAYbN9LfM','https://lh3.googleusercontent.com/d/1Swlz0aOGoScYNUjyRcLYBfFxAYbN9LfM=w1000','image/jpeg',30179,NULL,'photo',13,NULL,NULL,1,'2026-04-30 19:39:46',1,'2026-05-11 21:10:40',NULL,0,NULL),(22,6,'event_files/TCJas8dFzYOQUWzIHvnrQzQQL27P1vf5dT7w3i9X.jpg','16XHP7edefWwku_s1no--WmI5TRK4J_bO','https://lh3.googleusercontent.com/d/16XHP7edefWwku_s1no--WmI5TRK4J_bO=w1000','image/jpeg',927917,NULL,'photo',1,NULL,NULL,12,'2026-05-01 19:09:05',1,'2026-05-11 21:10:40',NULL,0,NULL),(23,6,'event_files/wgmeug4dYiWh8sZljerYViVwiRTaAJgfNZqCbaqZ.jpg','1gykvJI20peIOaFzPBhIehmBadwqzE9_1','https://lh3.googleusercontent.com/d/1gykvJI20peIOaFzPBhIehmBadwqzE9_1=w1000','image/jpeg',905041,NULL,'photo',2,NULL,NULL,12,'2026-05-01 19:09:09',1,'2026-05-11 21:10:40',NULL,0,NULL),(24,6,'event_files/FshadGvSfE1nNHzloHUbCaZd4SkpbKbcN0iAvtnx.jpg','1KJjC9QZ3l0tg2LrNT-2gefi3D_akleZt','https://lh3.googleusercontent.com/d/1KJjC9QZ3l0tg2LrNT-2gefi3D_akleZt=w1000','image/jpeg',847310,NULL,'photo',3,NULL,NULL,12,'2026-05-01 19:09:14',1,'2026-05-11 21:10:40',NULL,0,NULL),(25,6,'event_files/vfax9Y7tkheFPNhYfBwyJXAmXPjsDVElOO4onGSe.jpg','1yivTGcDHVAndc4D5zTtSrC8ictnUvysP','https://lh3.googleusercontent.com/d/1yivTGcDHVAndc4D5zTtSrC8ictnUvysP=w1000','image/jpeg',660466,NULL,'photo',4,NULL,NULL,12,'2026-05-01 19:09:19',1,'2026-05-11 21:10:40',NULL,0,NULL),(26,6,'event_files/eWbRnVAmpQVse8oZ9ZD2dfCK6jIX2jDOLAh1HmVn.jpg','1OCXbo95ThzhaflIvJVCRyhtVa7QPCNHi','https://lh3.googleusercontent.com/d/1OCXbo95ThzhaflIvJVCRyhtVa7QPCNHi=w1000','image/jpeg',603947,NULL,'photo',5,NULL,NULL,12,'2026-05-01 19:09:23',1,'2026-05-11 21:10:40',NULL,0,NULL),(27,6,'event_files/K8VDgHdvP5ktyHt2FbBNX9g2kRMtTCAGOuSDX11z.jpg','1XlS4oK9hSYpNj3Kd4xh74p4or_Fpxkdh','https://lh3.googleusercontent.com/d/1XlS4oK9hSYpNj3Kd4xh74p4or_Fpxkdh=w1000','image/jpeg',1121362,NULL,'photo',6,NULL,NULL,12,'2026-05-01 19:09:28',1,'2026-05-11 21:10:40',NULL,0,NULL),(28,6,'event_files/I1yid13k3kJzZ3a6GYmFtuPYtXRHF7mHe4AsS1KG.jpg','1I9W3wID7O7LJn89ou_6R2kV1JJRP2aUd','https://lh3.googleusercontent.com/d/1I9W3wID7O7LJn89ou_6R2kV1JJRP2aUd=w1000','image/jpeg',397350,NULL,'photo',7,NULL,NULL,12,'2026-05-01 19:09:33',1,'2026-05-11 21:10:40',NULL,0,NULL),(29,6,'event_files/R1Pn4GjQzri1dIMwC2Aeau9YLePFSGTUiiPjbzKG.jpg',NULL,'event_files/R1Pn4GjQzri1dIMwC2Aeau9YLePFSGTUiiPjbzKG.jpg','image/jpeg',409711,NULL,'photo',8,NULL,NULL,12,'2026-05-01 19:09:38',1,'2026-05-11 21:10:40',NULL,0,NULL),(30,6,'event_files/g5LSNWf5gnqpAgpk794eNMAhqdFINmtmXglvNfaW.jpg','1chl7mWXvRdMuOoxEjStzuILQVqxKuLFS','https://lh3.googleusercontent.com/d/1chl7mWXvRdMuOoxEjStzuILQVqxKuLFS=w1000','image/jpeg',442194,NULL,'photo',9,NULL,NULL,12,'2026-05-01 19:09:43',1,'2026-05-11 21:10:40',NULL,0,NULL),(31,6,'event_files/9pwGJ0VqcyQjVy7x2VA1OElztNeoe94ZC60GQQ9A.jpg','1YPXM63bPZNnExSDrVltFhn1j7P2eW0L2','https://lh3.googleusercontent.com/d/1YPXM63bPZNnExSDrVltFhn1j7P2eW0L2=w1000','image/jpeg',487254,NULL,'photo',10,NULL,NULL,12,'2026-05-01 19:09:47',1,'2026-05-11 21:10:40',NULL,0,NULL),(32,6,'event_files/54asqo02yShCFstUbU3XQjWREo8sphlIZ41oOaBS.jpg','1N-o2LK7lgUyRHFf7RTPPcocJ31y-52DO','https://lh3.googleusercontent.com/d/1N-o2LK7lgUyRHFf7RTPPcocJ31y-52DO=w1000','image/jpeg',505376,NULL,'photo',11,NULL,NULL,12,'2026-05-01 19:09:52',1,'2026-05-11 21:10:40',NULL,0,NULL),(33,6,'event_files/nKO8PlmPNo7RC677vraKd6CV1uY3kmv2E2wD2wl4.jpg','1c9BcHO0VR1-0OfZChjwbZUqw-nsRdFYI','https://lh3.googleusercontent.com/d/1c9BcHO0VR1-0OfZChjwbZUqw-nsRdFYI=w1000','image/jpeg',465374,NULL,'photo',12,NULL,NULL,12,'2026-05-01 19:09:56',1,'2026-05-11 21:10:40',NULL,0,NULL),(34,6,'event_files/ASD2XfQmxxmts2EiHWIr5lLksTHxeOffZultzHU2.jpg','14LJZ1Dyom2BczhE7xPtFtNjCB38QXUno','https://lh3.googleusercontent.com/d/14LJZ1Dyom2BczhE7xPtFtNjCB38QXUno=w1000','image/jpeg',486348,NULL,'photo',13,NULL,NULL,12,'2026-05-01 19:10:02',1,'2026-05-11 21:10:40',NULL,0,NULL),(35,6,'event_files/DzOThFnJjfQHlMh2NJMlhX7tfQAFvMhuIMjM67N6.jpg','1_YI9N9w8ZBlgF51n8yJLJJ2uFY95IRWn','https://lh3.googleusercontent.com/d/1_YI9N9w8ZBlgF51n8yJLJJ2uFY95IRWn=w1000','image/jpeg',1103968,NULL,'photo',14,NULL,NULL,12,'2026-05-01 19:10:08',1,'2026-05-11 21:10:40',NULL,0,NULL),(36,6,'event_files/KKUt4720ouWjHShTlPAZoBoUHq8gsvY5XpegKpZV.jpg','1z03LvsNgcT3vG_XAMnDYG00qYYjFNXgC','https://lh3.googleusercontent.com/d/1z03LvsNgcT3vG_XAMnDYG00qYYjFNXgC=w1000','image/jpeg',999828,NULL,'photo',15,NULL,NULL,12,'2026-05-01 19:10:12',1,'2026-05-11 21:10:40',NULL,0,NULL),(37,6,'event_files/EmvSMYj0HGbHUxXiCiycMinZXkk5tT8rQlBJerIg.jpg','1NPps2CFgP1AEWnnbxmlZWMca21tQTx6X','https://lh3.googleusercontent.com/d/1NPps2CFgP1AEWnnbxmlZWMca21tQTx6X=w1000','image/jpeg',1070273,NULL,'photo',16,NULL,NULL,12,'2026-05-01 19:10:22',1,'2026-05-11 21:10:40',NULL,0,NULL),(38,6,'event_files/29K2qxSlGOEaB7tMQHFAK92uy8EuvSsWrX47aAd1.jpg','1ywQ9HboEteKZUnPYcnD7iAGX1yI-7_ih','https://lh3.googleusercontent.com/d/1ywQ9HboEteKZUnPYcnD7iAGX1yI-7_ih=w1000','image/jpeg',1266423,NULL,'photo',17,NULL,NULL,12,'2026-05-01 19:10:26',1,'2026-05-11 21:10:40',NULL,0,NULL),(39,6,'event_files/h77wEcnivSFs22dzGBgBWKSZjTTJzPAOzUSVw4s7.jpg','1l0cExoArN9m5P8nl_CuTCZR2JsI3Jk77','https://lh3.googleusercontent.com/d/1l0cExoArN9m5P8nl_CuTCZR2JsI3Jk77=w1000','image/jpeg',809492,NULL,'photo',18,NULL,NULL,12,'2026-05-01 19:10:31',1,'2026-05-11 21:10:40',NULL,0,NULL),(40,6,'event_files/qzsxcRTBlyZVgMLS4Cyk5GSQMEXUDgLPFKCwxt17.jpg','1Z7Afr5lk2VRht11VLNuvyQajAMiT5OZW','https://lh3.googleusercontent.com/d/1Z7Afr5lk2VRht11VLNuvyQajAMiT5OZW=w1000','image/jpeg',627792,NULL,'photo',19,NULL,NULL,12,'2026-05-01 19:10:35',1,'2026-05-11 21:10:40',NULL,0,NULL),(41,6,'event_files/B2kIt5fMhla6QKEFR6XfvCvo1iDbNyzRxB9PZWzr.jpg','1jw7HIOOCc1gGrC6FMyh4kHuEEmqI6HMD','https://lh3.googleusercontent.com/d/1jw7HIOOCc1gGrC6FMyh4kHuEEmqI6HMD=w1000','image/jpeg',1034822,NULL,'photo',20,NULL,NULL,12,'2026-05-01 19:10:39',1,'2026-05-11 21:10:40',NULL,0,NULL),(42,6,'event_files/B8ySNh1L9jq9KBgRBgl2G704okwB4c39lTkrcpCA.jpg','1pzz2pyS1A7_9AR-4wHr89uRI_MHRcYft','https://lh3.googleusercontent.com/d/1pzz2pyS1A7_9AR-4wHr89uRI_MHRcYft=w1000','image/jpeg',731465,NULL,'photo',21,NULL,NULL,12,'2026-05-01 19:10:43',1,'2026-05-11 21:10:40',NULL,0,NULL),(43,6,'event_files/VehiEGWZRyfR2CZ9WiqRQA87OUCZvEwNfkavma0c.jpg','1hmyd1rAeeqcie5BHlalW3ileFhzpmol-','https://lh3.googleusercontent.com/d/1hmyd1rAeeqcie5BHlalW3ileFhzpmol-=w1000','image/jpeg',730686,NULL,'photo',22,NULL,NULL,12,'2026-05-01 19:10:47',1,'2026-05-11 21:10:40',NULL,0,NULL),(44,6,'event_files/DjQZ28QC7BSNLjxOxnRk4Rz5iQOpK5lRY0KQ23ML.jpg','1Pn1DfPiBvbJOonMGmGL8b0TcT6Zb4ViG','https://lh3.googleusercontent.com/d/1Pn1DfPiBvbJOonMGmGL8b0TcT6Zb4ViG=w1000','image/jpeg',639800,NULL,'photo',23,NULL,NULL,12,'2026-05-01 19:10:52',1,'2026-05-11 21:10:40',NULL,0,NULL),(45,6,'event_files/Zjgk7j9YUntOOFH2oph3T6CyOjq5deIYhjCYVVPj.jpg','11kuIKPrlEGlDfBNvuhwPrEPMYflfyYke','https://lh3.googleusercontent.com/d/11kuIKPrlEGlDfBNvuhwPrEPMYflfyYke=w1000','image/jpeg',651361,NULL,'photo',24,NULL,NULL,12,'2026-05-01 19:10:56',1,'2026-05-11 21:10:40',NULL,0,NULL),(46,6,'event_files/v6JPWnVS1zGxWwAwy717K4DeHriNr9nSK7CTiU5q.jpg','1u40Eo7GMBmc01lHWmgeaIRIfLDaOis4o','https://lh3.googleusercontent.com/d/1u40Eo7GMBmc01lHWmgeaIRIfLDaOis4o=w1000','image/jpeg',879326,NULL,'photo',25,NULL,NULL,12,'2026-05-01 19:11:01',1,'2026-05-11 21:10:40',NULL,0,NULL),(47,6,'event_files/rNLQkPqPqGxK4OFMMUwcQAC4QYt8kJLNUFIUAaZY.jpg','17TWZmS7e-WMcmvXrnTKfWQ0Q078RMFUd','https://lh3.googleusercontent.com/d/17TWZmS7e-WMcmvXrnTKfWQ0Q078RMFUd=w1000','image/jpeg',616885,NULL,'photo',26,NULL,NULL,12,'2026-05-01 19:11:06',1,'2026-05-11 21:10:40',NULL,0,NULL),(48,6,'event_files/nSIaAvXKF0JJFoBMqUGGuTSd4qYOg5aj1Q67ElJC.jpg','1iFcQOAW1vki9y0PdHkJdyCZybe4qAJGA','https://lh3.googleusercontent.com/d/1iFcQOAW1vki9y0PdHkJdyCZybe4qAJGA=w1000','image/jpeg',775885,NULL,'photo',27,NULL,NULL,12,'2026-05-01 19:11:10',1,'2026-05-11 21:10:40',NULL,0,NULL),(49,6,'event_files/zT6UEKcVwdVGuxtAveyL3oVRvBGE1K5kkr6jmo8i.jpg','1W8lvbKYBxphag-dfcRuDGk62fglMY8Pg','https://lh3.googleusercontent.com/d/1W8lvbKYBxphag-dfcRuDGk62fglMY8Pg=w1000','image/jpeg',862272,NULL,'photo',28,NULL,NULL,12,'2026-05-01 19:11:14',1,'2026-05-11 21:10:40',NULL,0,NULL),(50,6,'event_files/0SUlOyoJrpZqlFXIyrO49M4rl1cPi2cWtnfS01JQ.jpg','1xnBlZ5Ev3c-bSJOnUn-kFXInEEr38Lbj','https://lh3.googleusercontent.com/d/1xnBlZ5Ev3c-bSJOnUn-kFXInEEr38Lbj=w1000','image/jpeg',695767,NULL,'photo',29,NULL,NULL,12,'2026-05-01 19:11:22',1,'2026-05-11 21:10:40',NULL,0,NULL),(51,6,'event_files/4XocnjgEvtUy7Q785MtBUv5wYkvZ7dgFMcTc0UXh.jpg','1nsaSJpvxgT7IF4AE-e12BIqMc5iO4lno','https://lh3.googleusercontent.com/d/1nsaSJpvxgT7IF4AE-e12BIqMc5iO4lno=w1000','image/jpeg',645984,NULL,'photo',30,NULL,NULL,12,'2026-05-01 19:11:27',1,'2026-05-11 21:10:40',NULL,0,NULL),(52,6,'event_files/KqGCqWydIwOISrq9QLepVyH77A7vwRL1ixE4VjvF.jpg','10fSWYhTG-HMEc5tjDRoeGTzT302_G1ui','https://lh3.googleusercontent.com/d/10fSWYhTG-HMEc5tjDRoeGTzT302_G1ui=w1000','image/jpeg',822516,NULL,'photo',31,NULL,NULL,12,'2026-05-01 19:11:31',1,'2026-05-11 21:10:40',NULL,0,NULL),(53,6,'event_files/dBzavH2uW6eguhdxx9io2xBxaLNlQNN8CJhZFFcR.jpg','1zqtwfBbg1eBGl_qy0KP6LFbFdIt61AVz','https://lh3.googleusercontent.com/d/1zqtwfBbg1eBGl_qy0KP6LFbFdIt61AVz=w1000','image/jpeg',703150,NULL,'photo',32,NULL,NULL,12,'2026-05-01 19:11:36',1,'2026-05-11 21:10:40',NULL,0,NULL),(54,6,'event_files/C0stDLSWhdTSqlYx72sDo81Vk7W8FF0L2WxDVkOG.jpg','1xxfDUNhwUcZBdcf66LWNpk8b7oWQjEqw','https://lh3.googleusercontent.com/d/1xxfDUNhwUcZBdcf66LWNpk8b7oWQjEqw=w1000','image/jpeg',764926,NULL,'photo',33,NULL,NULL,12,'2026-05-01 19:11:40',1,'2026-05-11 21:10:40',NULL,0,NULL),(61,NULL,'event_files/hEfXh1Mpr37Hy7JuWt7yJHF7UJLAbwetiXLYcxRG.jpg',NULL,'event_files/hEfXh1Mpr37Hy7JuWt7yJHF7UJLAbwetiXLYcxRG.jpg','image/jpeg',297606,NULL,'photo',34,NULL,NULL,1,'2026-05-11 21:19:25',1,NULL,NULL,0,NULL),(62,NULL,'event_files/a1nSIe6mrXHVcRVuFmYrEm6BkqGdCYpdGYlUWH63.jpg',NULL,'event_files/a1nSIe6mrXHVcRVuFmYrEm6BkqGdCYpdGYlUWH63.jpg','image/jpeg',359363,NULL,'photo',35,NULL,NULL,1,'2026-05-11 21:19:26',1,NULL,NULL,0,NULL),(63,NULL,'event_files/SJOUfSvVQSdZ5VEdKABVXq10nYTcqlilTIemvBqL.jpg',NULL,'event_files/SJOUfSvVQSdZ5VEdKABVXq10nYTcqlilTIemvBqL.jpg','image/jpeg',221494,NULL,'photo',36,NULL,NULL,1,'2026-05-11 21:20:41',1,NULL,NULL,0,NULL),(64,NULL,'event_files/DmLlb0oWB9toGAQKkX3OX2cCYp2cxphMuRDUykfr.jpg',NULL,'event_files/DmLlb0oWB9toGAQKkX3OX2cCYp2cxphMuRDUykfr.jpg','image/jpeg',77569,NULL,'photo',37,NULL,NULL,1,'2026-05-11 21:20:41',1,NULL,NULL,0,NULL),(65,NULL,'event_files/JIiN3D8XtNkD98ktQTXYzhOzECTtOKl3qSdiAd78.jpg',NULL,'event_files/JIiN3D8XtNkD98ktQTXYzhOzECTtOKl3qSdiAd78.jpg','image/jpeg',463806,NULL,'photo',38,NULL,NULL,1,'2026-05-11 21:20:42',1,NULL,NULL,0,NULL),(66,NULL,'event_files/64okiE8FQtCEWIqYV1C5ZSbHAWdu8v0FcPljGmap.jpg',NULL,'event_files/64okiE8FQtCEWIqYV1C5ZSbHAWdu8v0FcPljGmap.jpg','image/jpeg',348899,NULL,'photo',39,NULL,NULL,1,'2026-05-11 21:21:22',1,NULL,NULL,0,NULL),(67,NULL,'event_files/j1HHnYR0fZ9AjWEHhTLrHIH6TxNksi7paRds2WyQ.jpg',NULL,'event_files/j1HHnYR0fZ9AjWEHhTLrHIH6TxNksi7paRds2WyQ.jpg','image/jpeg',481126,NULL,'photo',40,NULL,NULL,1,'2026-05-11 21:21:22',1,NULL,NULL,0,NULL),(68,NULL,'event_files/mH1BSH1gHku2P2RQ1mAOjmmGoJKXnrvrQV05LsHZ.jpg',NULL,'event_files/mH1BSH1gHku2P2RQ1mAOjmmGoJKXnrvrQV05LsHZ.jpg','image/jpeg',239471,NULL,'photo',41,NULL,NULL,1,'2026-05-11 21:21:22',1,NULL,NULL,0,NULL),(69,NULL,'event_files/8Ki3X3iycCxBRkOlBJwltfTc0QyJpVegSiWmSm1R.jpg',NULL,'event_files/8Ki3X3iycCxBRkOlBJwltfTc0QyJpVegSiWmSm1R.jpg','image/jpeg',4129583,NULL,'photo',42,NULL,NULL,15,'2026-05-12 16:26:29',1,NULL,NULL,0,NULL);
/*!40000 ALTER TABLE `photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_variants_product_id_foreign` (`product_id`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (19,2,'size','M',0,1,'2026-05-12 17:23:39','2026-05-12 17:23:39'),(20,2,'size','XL',0,1,'2026-05-12 17:23:39','2026-05-12 17:23:39'),(21,2,'size','XXL',0,1,'2026-05-12 17:23:39','2026-05-12 17:23:39'),(22,2,'size','XXXL',0,1,'2026-05-12 17:23:39','2026-05-12 17:23:39');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_ca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_es` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description_ca` text COLLATE utf8mb4_unicode_ci,
  `description_es` text COLLATE utf8mb4_unicode_ci,
  `description_en` text COLLATE utf8mb4_unicode_ci,
  `description_fr` text COLLATE utf8mb4_unicode_ci,
  `description_pt` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(8,2) NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `allow_shipping` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (2,'samarreta','Samarreta','Camiseta','t-shirt','Maillot','Camiseta','camiseta','camiseta','camiseta','camiseta','camiseta',0.00,'products/MOAtMZDCZXsbu4zWvU9QJzkdICaTc3dmvOS1W7cT.png',NULL,1,0,20,'2026-04-18 19:57:04','2026-05-12 17:03:46'),(3,'gorra','Gorra','Gorra','Cap','Casquette','Boné',NULL,NULL,NULL,NULL,NULL,0.00,'products/vXMi9Y4rTQywvfhxsWvLju64low7Hl0eYhD4CcKn.png',NULL,1,0,0,'2026-04-18 19:57:34','2026-05-12 17:22:31'),(7,'xapa','Xapa','Chapa','Xapa','Xapa','Xapa',NULL,NULL,NULL,NULL,NULL,0.00,'products/iVQKU6p8ZNborPiNCPrQLdiknrJZUrtLEWR0WtoX.jpg',NULL,1,0,0,'2026-05-12 17:43:59','2026-05-12 17:43:59');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pwa_installs`
--

DROP TABLE IF EXISTS `pwa_installs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pwa_installs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `platform` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_seen_at` timestamp NOT NULL,
  `last_seen_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pwa_installs_user_id_platform_unique` (`user_id`,`platform`),
  CONSTRAINT `pwa_installs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pwa_installs`
--

LOCK TABLES `pwa_installs` WRITE;
/*!40000 ALTER TABLE `pwa_installs` DISABLE KEYS */;
/*!40000 ALTER TABLE `pwa_installs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('05iH0pkg5Nwp34krk1MNJTh295mtnIw8QcCN9zYh',NULL,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJwdE81RzJqbExOVXBvRkFwMmlZUVNmbVVYYll5TDQxZFdZbjdUZTExIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9ub3RpZmljYXRpb25zXC91bnJlYWQtY291bnQiLCJyb3V0ZSI6Im5vdGlmaWNhdGlvbnMudW5yZWFkLWNvdW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778660838),('2Zy2LQl5KmHkt2zFwIkLca4WqOloYyuCzLXjFnOc',NULL,'72.60.213.196','curl/8.5.0','eyJfdG9rZW4iOiI0T1NOSHZIS1o5b0ROWUlPaGdiOHlGR2txeHhKNTFHaTY5NXIwQ1dxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778657007),('4i9aDUklqJ7dYfZEC2rB9V9BiLaF5svHsU6uQxcM',NULL,'74.7.243.227','Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; GPTBot/1.3; +https://openai.com/gptbot)','eyJfdG9rZW4iOiJIalR2WXpkbDJvUmhpQmZVdVBxT0JaOTN0Y1lBWGZveWJnbTlGRU9lIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC8/Y2FsX21vbnRoPTQmY2FsX3llYXI9LTIwNzYiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1778663658),('51KaxajeMdIQ44efK6dK9rIpRSZVfb33Wf71OZ8T',NULL,'77.26.255.5','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ5UWxXRWlNUWhZNnlSTGZhQkxkVE9hVGVpd3VlejNrUU1FMkhwc0V4IiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL3Vza2xsZWlkYS5jb21cL2FkbWluXC9zZXR0aW5ncyJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3Vza2xsZWlkYS5jb21cL2F1dGhcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778657777),('5F76jMG6dnk16Z5hMXGG66Pk6fwZ48OBwzNEzhkF',NULL,'66.249.93.130','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)','eyJfdG9rZW4iOiJ2a2tLcDhZZGpuOUNDdnk5dW1VMnFZcG5SMUtmaVlLS2h5b3ZiRll1IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9hdXRoXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1778657634),('9NosJwriuhzZYA7mcozlhYMUF8gpSFdJmHZyIlcZ',NULL,'72.60.213.196','curl/8.5.0','eyJfdG9rZW4iOiJiQW9sdXRQelFpRTdsNXlDTDVpNGJQMnU1WG9QMjdBakVyYURiRHVyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778657007),('acCaU8lA5gfNtH4RTRJ1uUuRYlK33XxjfuvpPAGH',NULL,'35.208.46.159','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36','eyJfdG9rZW4iOiI1UkdZb2FjaHdyUkNNb1lXMGdKMGFvamdmRnRnNHdXV0ZPdGhUVnJ4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC93d3cudXNrbGxlaWRhLmNvbSIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778658789),('aIrHGDe20lDYd07tqr2wfKw8cgV94eZRkpEb81VB',NULL,'35.165.215.140','Go-http-client/2.0','eyJfdG9rZW4iOiI0Tkw0U0ZBTXlJdWM5OE1BMTdSNVhSZ0VxODk3cmp6RXlUaFR2OWVGIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC93d3cudXNrbGxlaWRhLmNvbSIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778660964),('iBqh20VpyiBDYHjkyg8ZFzGPh3JDwmwk77GUlvq9',NULL,'66.249.93.130','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)','eyJfdG9rZW4iOiIyQTNZMjJ2TWZTSmNLbEt3eGxnajlpZEllM2dHN1ZMMTJ4SnlHMUFQIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL3Vza2xsZWlkYS5jb21cL2FkbWluIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwczpcL1wvdXNrbGxlaWRhLmNvbVwvYWRtaW4iLCJyb3V0ZSI6ImFkbWluLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1778657634),('IwdIzSTafKSAPyB3dPldTxmK2qgKWLo74q4sgGEq',NULL,'35.165.215.140','Go-http-client/2.0','eyJfdG9rZW4iOiJmbUxKU0NTYjRCd1JpM0lwQ3ZxdjZ4MVMxTVRwR0FlU3pUcDhPYU5jIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778660964),('JGMV4R3tumJnfChQ5XN5gJvtCJs4l0DJCkYlAbgn',15,'83.45.204.31','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ6cTdKRjJPTzBVRTZ0eTJaOHJhYWg2UWZzTXpMM2VMd3VsZ0x0cEkxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9ub3RpZmljYXRpb25zXC91bnJlYWQtY291bnQiLCJyb3V0ZSI6Im5vdGlmaWNhdGlvbnMudW5yZWFkLWNvdW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjE1fQ==',1778663610),('JPGJlV0a4ugk9coqCMhP9VsXiEE9UWnyEKnDiq5d',1,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJOZ0Q0WkNsbWlsdXo4azhwandiaEtMUGxqWTRuc2l2UUkyVEZpZGh4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9ub3RpZmljYXRpb25zXC91bnJlYWQtY291bnQiLCJyb3V0ZSI6Im5vdGlmaWNhdGlvbnMudW5yZWFkLWNvdW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsImxvY2FsZSI6ImNhIn0=',1778663641),('mDJ8vgexW9NDNf5L6XoUN4b2kSgXestk1MdibJDC',9,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJVUVg0UmxkM2ltTUF1alJVSlU5c0hDNU9kWXdRTEdWS3V2a24xNE5aIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9ub3RpZmljYXRpb25zXC91bnJlYWQtY291bnQiLCJyb3V0ZSI6Im5vdGlmaWNhdGlvbnMudW5yZWFkLWNvdW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjl9',1778663637),('MiIH49zgR1BrRpb0Sdcq5AHM9aOIpWMHeAO8dhp8',15,'83.45.204.31','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','eyJfdG9rZW4iOiJaUE5mV0w3NW5zTlhUdFRzcHVScE9zYVptTzlSY2NvNHpXN2pJdWVUIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tXC9ub3RpZmljYXRpb25zXC91bnJlYWQtY291bnQiLCJyb3V0ZSI6Im5vdGlmaWNhdGlvbnMudW5yZWFkLWNvdW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjE1fQ==',1778657874),('oUtMKm9BczeIIW4U3R8xvTN86lpl6eEaB2FEx5FO',NULL,'79.117.255.132','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJDM2p3THlBek5jcDZQREVPeGg2OVJCT1B6ZndwV2YxZHRTYXRiMDliIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL3Vza2xsZWlkYS5jb21cL2FkbWluXC9sb2dzIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwczpcL1wvdXNrbGxlaWRhLmNvbVwvYXV0aFwvbG9naW4iLCJyb3V0ZSI6ImxvZ2luIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778657837),('r8eqGgn2xw5vaarx4TAZlZccpzftREU58Jbwvn83',NULL,'35.165.215.140','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/142.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJMd1NFWWI0V0FOaG1ZY1phaE1LUXAxTkF6Q2pUdmgwOWhjMVRXamZ1IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC91c2tsbGVpZGEuY29tIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1778660969);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_setting_key_unique` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (2,'site_name','USK Lleida',NULL,'2026-04-18 22:13:49'),(3,'site_description','Organitzant experiències inoblidables per a la comunitat de Urban Sketchers de Lleida.',NULL,'2026-04-18 22:13:49'),(4,'contact_email','info@usklleida.com',NULL,'2026-04-18 22:13:49'),(5,'instagram_url','',NULL,'2026-04-18 22:13:49'),(6,'facebook_url','',NULL,'2026-04-18 22:13:49'),(7,'twitter_url','',NULL,'2026-04-18 22:13:49'),(8,'youtube_url','',NULL,'2026-04-18 22:13:49'),(9,'color_primary','#2563eb',NULL,'2026-04-18 22:13:49'),(10,'color_secondary','#7c3aed',NULL,'2026-04-18 22:13:49'),(11,'color_navbar','#ffffff',NULL,'2026-04-18 22:13:49'),(12,'color_footer','#1f2937',NULL,'2026-04-18 22:13:49'),(13,'notify_new_registration','1',NULL,'2026-04-18 22:13:49'),(14,'notify_new_comment','1',NULL,'2026-04-18 22:13:49'),(15,'notify_food_order','1',NULL,'2026-04-18 22:13:49'),(16,'payment_bizum_enabled','1',NULL,'2026-04-18 22:13:49'),(17,'bizum_phone','+34 691 77 66 40',NULL,'2026-04-18 22:13:49'),(18,'bizum_concept','USK Lleida',NULL,'2026-04-18 22:13:49'),(19,'payment_card_enabled','0',NULL,'2026-04-18 22:13:49'),(20,'payment_iban','',NULL,'2026-04-18 22:13:49'),(21,'payment_card_holder','',NULL,'2026-04-18 22:13:49'),(22,'payment_card_bank','',NULL,'2026-04-18 22:13:49'),(23,'daily_email_admin_address','cerclebellesarts@gmail.com',NULL,'2026-04-28 10:53:12'),(24,'banner_active','1',NULL,'2026-05-02 18:38:02'),(25,'banner_text_ca','Només falten 3 subscriptors al canal de YouTube d’USk Lleida per poder fer vídeos en directe. Ajuda’ns!',NULL,'2026-05-02 18:38:02'),(26,'banner_text_es','¡Solo faltan 3 suscriptores en el canal de YouTube de USK Lleida, para poder hacer directos! ¡Ayúdanos!',NULL,'2026-05-02 18:38:02'),(27,'banner_text_en','Only 3 more subscribers are needed on the USK Lleida YouTube channel to unlock live streaming! Help us!',NULL,'2026-05-02 18:38:02'),(28,'banner_text_fr','Il ne manque plus que 3 abonnés à la chaîne YouTube d’USK Lleida pour pouvoir faire des directs ! Aidez-nous !',NULL,'2026-05-02 18:38:02'),(29,'banner_text_pt','Faltam apenas 3 inscritos no canal do YouTube da USK Lleida para podermos fazer transmissões ao vivo! Ajuda-nos!',NULL,'2026-05-02 18:38:02'),(30,'banner_link','https://www.youtube.com/@UskLleida',NULL,'2026-05-02 18:38:02'),(31,'banner_link_text','Subscriu-te!',NULL,'2026-05-02 18:38:02'),(32,'banner_type','info',NULL,'2026-05-02 18:38:02');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_settings_key_unique` (`key`),
  KEY `site_settings_key_index` (`key`),
  KEY `site_settings_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES (1,'seo_home_title','{\"ca\":\"Urban Sketchers Lleida — Comunitat de dibuix urbà i sketching a Lleida\",\"es\":\"Urban Sketchers Lleida — Comunidad de dibujo urbano y urban sketching en Lleida\",\"en\":\"Urban Sketchers Lleida — Urban sketching community in Lleida (Catalonia)\",\"fr\":\"Urban Sketchers Lleida — Communauté de croquis urbain à Lleida (Catalogne)\",\"pt\":\"Urban Sketchers Lleida — Comunidade de desenho urbano em Lleida (Catalunha)\"}','json','seo','2026-04-29 20:51:15','2026-04-29 22:54:58'),(2,'seo_home_description','{\"ca\":\"Comunitat d’urban sketching a Lleida. Sortides de dibuix urbà, trobades, reptes setmanals, galeria d’esbossos i esdeveniments oberts a tothom. Descobreix la ciutat dibuixant-la.\",\"es\":\"Comunidad de urban sketching en Lleida. Salidas de dibujo urbano, encuentros, retos semanales, galería de sketches y eventos abiertos a todos. Descubre la ciudad dibujándola.\",\"en\":\"Urban sketching community in Lleida. Urban drawing meetups, sketch outings, weekly challenges, drawing gallery and open events. Discover the city through sketching.\",\"fr\":\"Communauté d’urban sketching à Lleida. Sorties de dessin urbain, rencontres, défis hebdomadaires, galerie de croquis et événements ouverts à tous. Découvrez la ville en la dessinant.\",\"pt\":\"Comunidade de urban sketching em Lleida. Saídas de desenho urbano, encontros, desafios semanais, galeria de esboços e eventos abertos. Descubra a cidade desenhando-a.\"}','json','seo','2026-04-29 20:51:15','2026-04-29 22:54:58'),(3,'seo_default_description','{\"ca\":\"Urban Sketchers Lleida — Comunitat de dibuix urbà a Lleida. Sortides de sketching, retos setmanals, esdeveniments i galeria de dibuixos.\",\"es\":\"Urban Sketchers Lleida — Comunidad de urban sketching y dibujo urbano en Lleida. Salidas, encuentros, retos semanales, eventos y galería de sketches.\",\"en\":\"Urban Sketchers Lleida — Urban sketching community in Lleida. Sketching outings, weekly challenges, events and drawing gallery.\",\"fr\":\"Urban Sketchers Lleida — Communauté de croquis urbain à Lleida. Sorties sketching, défis hebdomadaires, événements et galerie.\",\"pt\":\"Urban Sketchers Lleida — Comunidade de desenho urbano em Lleida. Saídas de sketching, desafios semanais, eventos e galeria.\"}','json','seo','2026-04-29 20:51:15','2026-04-29 22:54:58'),(4,'seo_org_description','{\"ca\":\"Comunitat d’urban sketching i dibuix urbà a Lleida, Catalunya. Trobades, sortides i activitats obertes.\",\"es\":\"Comunidad de urban sketching y dibujo urbano en Lleida, Cataluña. Encuentros, salidas y actividades abiertas.\",\"en\":\"Urban sketching and urban drawing community in Lleida, Catalonia. Meetups, outings and open activities.\",\"fr\":\"Communauté d’urban sketching et dessin urbain à Lleida, Catalogne. Rencontres, sorties et activités ouvertes.\",\"pt\":\"Comunidade de urban sketching e desenho urbano em Lleida, Catalunha. Encontros, saídas e atividades abertas.\"}','json','seo','2026-04-29 20:51:15','2026-04-29 22:54:58'),(5,'seo_og_image','https://usklleida.com/assets/images/usk-logo.png','text','seo','2026-04-29 20:51:15','2026-04-29 20:51:15'),(6,'google_analytics_id','G-L8BXF86JE4','text','analytics','2026-04-29 20:51:15','2026-04-29 22:34:58'),(7,'google_site_verification','','text','analytics','2026-04-29 20:51:15','2026-04-29 20:51:15'),(8,'social_instagram_url','https://instagram.com/usklleida','text','social','2026-04-29 20:51:15','2026-04-29 20:51:15'),(9,'social_facebook_url','https://facebook.com/usklleida','text','social','2026-04-29 20:51:15','2026-04-29 20:51:15'),(10,'social_youtube_url','https://youtube.com/@USkLleida','text','social','2026-04-29 20:51:15','2026-04-29 20:51:15'),(11,'social_twitter_handle','usklleida','text','social','2026-04-29 20:51:15','2026-04-29 20:51:15'),(12,'schema_org_name','Urban Sketchers Lleida','text','schema','2026-04-29 20:51:15','2026-04-29 20:51:15'),(13,'schema_org_url','https://usklleida.com','text','schema','2026-04-29 20:51:15','2026-04-29 20:51:15'),(14,'schema_org_logo','https://usklleida.com/assets/images/usk-logo.png','text','schema','2026-04-29 20:51:15','2026-04-29 20:51:15');
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sketch_of_months`
--

DROP TABLE IF EXISTS `sketch_of_months`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sketch_of_months` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sketcher_post_id` bigint unsigned NOT NULL,
  `month` int NOT NULL,
  `year` int NOT NULL,
  `title_ca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_es` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_fr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_pt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description_ca` text COLLATE utf8mb4_unicode_ci,
  `description_es` text COLLATE utf8mb4_unicode_ci,
  `description_en` text COLLATE utf8mb4_unicode_ci,
  `description_fr` text COLLATE utf8mb4_unicode_ci,
  `description_pt` text COLLATE utf8mb4_unicode_ci,
  `selected_by` bigint unsigned NOT NULL,
  `selected_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sketch_of_months_month_year_unique` (`month`,`year`),
  KEY `sketch_of_months_sketcher_post_id_foreign` (`sketcher_post_id`),
  KEY `sketch_of_months_selected_by_foreign` (`selected_by`),
  CONSTRAINT `sketch_of_months_selected_by_foreign` FOREIGN KEY (`selected_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sketch_of_months_sketcher_post_id_foreign` FOREIGN KEY (`sketcher_post_id`) REFERENCES `sketcher_posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sketch_of_months`
--

LOCK TABLES `sketch_of_months` WRITE;
/*!40000 ALTER TABLE `sketch_of_months` DISABLE KEYS */;
/*!40000 ALTER TABLE `sketch_of_months` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sketcher_equipment`
--

DROP TABLE IF EXISTS `sketcher_equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sketcher_equipment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_preferred` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sketcher_equipment_user_id_sort_order_index` (`user_id`,`sort_order`),
  CONSTRAINT `sketcher_equipment_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sketcher_equipment`
--

LOCK TABLES `sketcher_equipment` WRITE;
/*!40000 ALTER TABLE `sketcher_equipment` DISABLE KEYS */;
/*!40000 ALTER TABLE `sketcher_equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sketcher_posts`
--

DROP TABLE IF EXISTS `sketcher_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sketcher_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `media_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_media_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sketcher_posts_user_id_sort_order_index` (`user_id`,`sort_order`),
  CONSTRAINT `sketcher_posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sketcher_posts`
--

LOCK TABLES `sketcher_posts` WRITE;
/*!40000 ALTER TABLE `sketcher_posts` DISABLE KEYS */;
INSERT INTO `sketcher_posts` VALUES (1,7,'Tarrés','9/5/2026','photo','sketchers/posts/SN9lYTWytX9VXnYXu6VkJFD2zIHuYXKx2GQ5GjKh.jpg',NULL,NULL,0,1,'2026-05-09 21:25:11','2026-05-09 21:25:11');
/*!40000 ALTER TABLE `sketcher_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sketcher_profiles`
--

DROP TABLE IF EXISTS `sketcher_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sketcher_profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `favorite_tools` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tools_description` text COLLATE utf8mb4_unicode_ci,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_photo_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_cover_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sketcher_profiles_user_id_unique` (`user_id`),
  CONSTRAINT `sketcher_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sketcher_profiles`
--

LOCK TABLES `sketcher_profiles` WRITE;
/*!40000 ALTER TABLE `sketcher_profiles` DISABLE KEYS */;
INSERT INTO `sketcher_profiles` VALUES (1,9,'Soy Olga, tengo 23 años y trabajo como médica en un hospital, donde cada día aprendo a observar, escuchar y comprender a las personas más allá de lo evidente. Esa sensibilidad también forma parte de mi faceta artística.\r\n\r\nEn mi tiempo libre encuentro en la acuarela una forma de desconectar y, al mismo tiempo, de conectar con lo esencial. Me encanta capturar momentos cotidianos, paisajes urbanos y pequeños detalles que muchas veces pasan desapercibidos.\r\n\r\nPara mí, pintar no es solo crear imágenes, es una manera de interpretar emociones, de contar historias sin palabras y de encontrar equilibrio entre la precisión de mi profesión y la libertad del arte.','Mi herramienta favorita es la acuarela. Me fascina su capacidad de fluir de forma impredecible, creando transparencias y mezclas únicas en cada pincelada.\r\n\r\nTrabajo siempre con un buen cuaderno de papel de algodón y pinceles suaves que me permitan jugar con el agua y el color sin restricciones. Me gusta cómo la acuarela me obliga a soltar el control y aceptar el resultado, algo muy diferente a mi día a día en el hospital, donde todo requiere precisión.\r\n\r\nCada mancha, cada degradado y cada error se convierten en parte de la obra, y eso es precisamente lo que la hace tan especial para mí.','','sketchers/vAswXEFqpJdIr58TxH3nVGCDSg3QSIs5br3Z7Hc0.png',NULL,'sketcher-profiles/358x7PRPNvHfExGdd8HNz7MenLGuJYvVL3GjLvpu.png',NULL,NULL,1,'2026-04-28 22:41:23','2026-04-30 18:28:04'),(2,12,'Soy Joan, urban sketcher por pasión y explorador de lo cotidiano.\r\n\r\nMe dedico al mundo Apple, reparando y dando vida a dispositivos, pero cuando salgo con mi cuaderno cambio herramientas por pinceles y dejo que la ciudad me hable. Dibujo para observar, para parar el tiempo y para conectar con el momento presente.\r\n\r\nMe interesa tanto la técnica como lo que hay detrás: la calma, la mirada, la intención. Creo en el dibujo como una forma de bienestar, casi meditativa, donde no importa tanto el resultado como el proceso.\r\n\r\nUn espacio donde transformar lo que vemos… y también cómo nos sentimos.\r\n\r\nEn Urban Sketchers Lleida comparto este camino con otros que, como yo, sienten que dibujar no es solo mirar hacia fuera, sino también hacia dentro.\r\n\r\nNo dibujo ciudades. Dibujo momentos.','Mi herramienta favorita no es el pincel ni la acuarela.\r\n\r\nEs la mirada.\r\n\r\nEl cuaderno solo recoge lo que la atención descubre.\r\nEl pincel sigue el ritmo de lo que ya ha sido sentido.\r\n\r\nCuando estoy presente, cualquier herramienta funciona.\r\nCuando no, ninguna basta.\r\n\r\nPor eso pinto con lo que tengo…\r\npero dibujo, sobre todo, con cómo estoy.',NULL,'sketchers/SFblYa0I2BVIVdsvQflVjJQ9AbHDLMbMvbYDNaEn.png',NULL,'sketcher-profiles/ZO3L4QqYGtIIS8jevOCmDv4g0aKQ78pvMPll9lAI.jpg',NULL,'https://www.instagram.com/maclleida/',1,'2026-05-01 07:17:53','2026-05-01 10:16:09'),(3,17,'Soc un dels principals propulsors d\'Urban Sketchers Lleida, el moviment d\'artistes que surten al carrer a dibuixar \"in situ\" la vida i l\'arquitectura de la ciutat, el grup ha crescut molt, organitzant trobades periòdiques (les \"sketchcrawl\") que posen en valor el patrimoni de Lleida a través del dibuix. i Trobades en altres localitats.','Una llibreta, una pluma estilografica, uns retoladors , unes aquarel·les petites, un tamboret plegable per no dibuixar dret!  Ah! i una gorra per parar el sol.',NULL,'sketchers/Ec3FH20uVrNJrAGueYVIPyb0GFNMMSZnGcnXnipL.jpg',NULL,'sketcher-profiles/MG441cBaw6BSYuT97on6NHr15FR5hYGNcxjZgfBF.jpg',NULL,'https://www.instagram.com/joan_mestre_morell/',1,'2026-05-03 13:36:30','2026-05-11 07:19:32'),(4,15,'Dibuixant i il·lustrador. Membre dels USk Lleida des de la fundació del grup l\'any 2017','Llàpis, ploma, retoladors calibrats i aquarel·les',NULL,'sketchers/6scFZP7MW02mX2rwgoNcKDIBngi5w65wcJEHLb0U.jpg',NULL,'sketcher-profiles/lxAQyiZEiisfzHoRcBY94oUPDvnWUIuq3upCLZ60.jpg',NULL,'https://www.instagram.com/marsalabella/',1,'2026-05-09 16:48:22','2026-05-09 16:51:16'),(5,7,'Caminant d\'una vida apassionant, plena i brutal','Amics, riure, una taula, paper, pinçells, aquarel·les i molta imaginació',NULL,'sketchers/gQiXD0FoIFUJ98DeYRDRSEPAGQpSZP5pcVdCDaly.jpg',NULL,'sketcher-profiles/pIQ8q3pP2kRJzhsV7As2nQqGKXLpq7Zex7T9fQNR.png',NULL,NULL,1,'2026-05-09 21:24:12','2026-05-09 21:24:12'),(6,35,'Persona afortunada en actitut contemplativa','Per fer dibuixos fora de casa, el que cap en una bossa i no pesa.\r\nA casa qualsevol. M\'agrada canviar',NULL,'sketchers/LFPAk1PxlSttKnQCtApsVfBZluEEkfGZF3cxNWU9.jpg',NULL,NULL,NULL,NULL,1,'2026-05-10 06:19:48','2026-05-10 06:19:48'),(7,21,'A tu t\'ho diré, ha ha ha!','Les meves eines artístiques favorites són el retolador calibrat, el pinzell i la forquilla',NULL,'sketchers/Uv5swpeHC8CcoHeDEp9DpXRhtW0kak3aUMdnwrbZ.jpg',NULL,'sketcher-profiles/LxyxUJUQnBIiUOWEM3HS4rr9ZLCrKXka4prhsyPH.jpg',NULL,'https://www.instagram.com/uskjuanjo/',1,'2026-05-11 22:04:44','2026-05-11 22:05:44');
/*!40000 ALTER TABLE `sketcher_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_access_logs`
--

DROP TABLE IF EXISTS `user_access_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_access_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` enum('login','logout','login_fail') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'login',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_access_logs_user_id_index` (`user_id`),
  KEY `user_access_logs_action_index` (`action`),
  CONSTRAINT `user_access_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_access_logs`
--

LOCK TABLES `user_access_logs` WRITE;
/*!40000 ALTER TABLE `user_access_logs` DISABLE KEYS */;
INSERT INTO `user_access_logs` VALUES (1,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-18 21:17:09'),(3,5,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login_fail','2026-04-18 22:37:04'),(4,5,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login_fail','2026-04-18 22:37:11'),(5,5,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-18 22:37:26'),(6,1,'79.117.209.71','Mozilla/5.0 (iPhone; CPU iPhone OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/147.0.7727.99 Mobile/15E148 Safari/604.1','login','2026-04-19 09:42:20'),(7,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-28 16:28:57'),(8,1,'85.53.18.10','Mozilla/5.0 (X11; Linux x86_64; Quest 3) AppleWebKit/537.36 (KHTML, like Gecko) OculusBrowser/146.0.0.19.27.942135376 Chrome/146.0.7680.177 VR Safari/537.36','login_fail','2026-04-28 16:29:54'),(9,1,'85.53.18.10','Mozilla/5.0 (X11; Linux x86_64; Quest 3) AppleWebKit/537.36 (KHTML, like Gecko) OculusBrowser/146.0.0.19.27.942135376 Chrome/146.0.7680.177 VR Safari/537.36','login_fail','2026-04-28 16:30:14'),(10,1,'85.53.18.10','Mozilla/5.0 (X11; Linux x86_64; Quest 3) AppleWebKit/537.36 (KHTML, like Gecko) OculusBrowser/146.0.0.19.27.942135376 Chrome/146.0.7680.177 VR Safari/537.36','login_fail','2026-04-28 16:30:33'),(11,1,'85.53.18.10','Mozilla/5.0 (X11; Linux x86_64; Quest 3) AppleWebKit/537.36 (KHTML, like Gecko) OculusBrowser/146.0.0.19.27.942135376 Chrome/146.0.7680.177 VR Safari/537.36','login','2026-04-28 16:33:39'),(12,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','logout','2026-04-28 23:35:33'),(13,5,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login_fail','2026-04-28 23:36:25'),(14,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-28 23:36:45'),(15,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','logout','2026-04-28 23:39:32'),(16,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-28 23:39:35'),(17,13,'88.29.183.199','Mozilla/5.0 (iPhone; CPU iPhone OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/147.0.7727.99 Mobile/15E148 Safari/604.1','login','2026-04-29 13:58:25'),(18,12,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-29 21:57:10'),(19,12,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','logout','2026-04-29 22:57:48'),(20,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-29 22:58:01'),(21,1,'79.157.39.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-30 11:33:28'),(22,1,'46.6.43.216','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-30 15:12:22'),(23,9,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-04-30 20:08:16'),(24,12,'85.53.18.10','Mozilla/5.0 (iPhone; CPU iPhone OS 26_4_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/147.0.7727.99 Mobile/15E148 Safari/604.1','login','2026-04-30 22:24:28'),(25,12,'79.117.209.71','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-01 09:04:04'),(26,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-01 12:57:42'),(27,15,'176.83.89.61','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-01 18:42:11'),(28,15,'176.83.89.61','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-01 18:43:04'),(29,15,'176.83.89.61','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-01 18:43:36'),(30,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-01 20:12:58'),(31,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 10:21:40'),(32,12,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 10:23:53'),(33,9,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 11:19:04'),(34,9,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 12:47:10'),(35,17,'84.78.59.7','Mozilla/5.0 (iPad; CPU OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/147.0.7727.99 Mobile/15E148 Safari/604.1','login','2026-05-02 13:10:16'),(36,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 15:19:19'),(37,9,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','logout','2026-05-02 15:35:27'),(38,9,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 15:35:35'),(39,15,'176.83.85.198','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-02 17:50:15'),(40,15,'176.83.85.198','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 18:24:27'),(41,12,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-02 18:40:09'),(42,12,'85.53.18.10','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Mobile/15E148 Safari/604.1','login','2026-05-02 19:17:43'),(43,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-03 07:00:16'),(44,17,'84.78.59.7','Mozilla/5.0 (iPad; CPU OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) GSA/418.3.902016201 Mobile/15E148 Safari/604.1','login_fail','2026-05-03 13:28:29'),(45,17,'84.78.59.7','Mozilla/5.0 (iPad; CPU OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) GSA/418.3.902016201 Mobile/15E148 Safari/604.1','login','2026-05-03 13:28:38'),(46,17,'104.28.34.175','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Safari/605.1.15','login','2026-05-03 13:33:47'),(47,17,'104.28.34.175','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Safari/605.1.15','logout','2026-05-03 13:37:37'),(48,17,'104.28.34.175','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Safari/605.1.15','login','2026-05-03 13:37:45'),(49,1,'79.117.209.71','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-04 09:02:08'),(50,19,'185.208.223.136','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-04 09:17:24'),(51,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-04 15:07:44'),(52,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-04 17:35:39'),(53,20,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/147.0.0.0 Safari/537.36','login','2026-05-04 17:51:50'),(54,20,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/147.0.0.0 Safari/537.36','logout','2026-05-04 17:55:01'),(55,20,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/147.0.0.0 Safari/537.36','login','2026-05-04 17:55:54'),(56,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-06 13:30:14'),(57,15,'176.80.66.141','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-08 15:31:12'),(58,1,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-08 15:45:00'),(59,9,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-08 15:45:37'),(60,17,'172.225.243.145','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Mobile/15E148 Safari/604.1','login','2026-05-08 15:48:05'),(61,20,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login_fail','2026-05-08 16:15:39'),(62,21,'31.221.169.216','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login_fail','2026-05-08 16:53:37'),(63,21,'31.221.169.216','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login','2026-05-08 16:54:46'),(64,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-09 06:02:30'),(65,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','logout','2026-05-09 06:04:21'),(66,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-09 06:04:24'),(67,25,'46.6.125.90','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-09 06:32:39'),(68,25,'46.6.125.90','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-09 06:32:44'),(69,15,'176.80.71.178','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-09 06:58:04'),(70,31,'79.116.106.99','Mozilla/5.0 (iPhone; CPU iPhone OS 16_1_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.1 Mobile/15E148 Safari/604.1','login','2026-05-09 08:05:44'),(71,33,'151.237.222.251','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36 EdgA/147.0.0.0','login','2026-05-09 08:07:47'),(72,7,'46.37.82.200','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-09 08:11:52'),(73,1,'146.66.241.64','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-09 08:17:00'),(74,7,'46.37.82.200','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-09 08:18:50'),(75,7,'46.37.82.200','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-09 08:19:21'),(76,12,'90.68.158.87','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Mobile/15E148 Safari/604.1','login','2026-05-09 11:12:54'),(77,33,'151.237.210.197','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36 EdgA/147.0.0.0','login','2026-05-09 11:22:49'),(78,9,'146.66.241.64','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Safari/605.1.15','login_fail','2026-05-09 11:25:12'),(79,9,'146.66.241.64','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Safari/605.1.15','login','2026-05-09 11:25:22'),(80,15,'176.83.114.239','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-09 15:04:17'),(81,15,'79.157.39.236','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-09 16:17:54'),(82,36,'95.127.42.11','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login','2026-05-09 16:58:31'),(83,32,'46.136.117.62','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login_fail','2026-05-09 18:19:04'),(84,32,'46.136.117.62','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-09 18:19:29'),(85,12,'85.53.18.10','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Mobile/15E148 Safari/604.1','login','2026-05-09 20:20:12'),(86,7,'83.45.89.211','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-09 21:06:04'),(87,39,'79.154.199.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-10 05:07:44'),(88,35,'79.156.76.98','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-10 05:45:14'),(89,35,'79.156.76.98','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-10 09:31:50'),(90,17,'84.78.59.7','Mozilla/5.0 (iPad; CPU OS 26_3_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/148.0.7778.100 Mobile/15E148 Safari/604.1','login','2026-05-10 14:43:24'),(91,17,'104.28.34.174','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Safari/605.1.15','login','2026-05-10 14:47:42'),(92,30,'79.157.40.221','Mozilla/5.0 (Linux; Android 10; POCOPHONE F1 Build/QKQ1.190828.002) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.6312.118 Mobile Safari/537.36 XiaoMi/MiuiBrowser/14.47.1-gn','login','2026-05-10 19:55:26'),(93,8,'185.208.223.123','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-10 20:50:01'),(94,38,'85.53.23.126','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login_fail','2026-05-10 22:19:07'),(95,38,'85.53.23.126','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-10 22:20:47'),(96,1,'79.117.209.71','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-11 09:06:37'),(97,38,'85.53.23.126','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-11 10:16:06'),(98,17,'84.78.59.7','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-11 14:55:56'),(99,40,'91.126.28.233','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-11 16:05:51'),(100,40,'91.126.28.233','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login_fail','2026-05-11 16:06:19'),(101,40,'91.126.28.233','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-11 16:07:30'),(102,15,'79.157.43.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36','login','2026-05-11 16:51:05'),(103,12,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-11 17:05:55'),(104,7,'185.208.223.2','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-11 17:10:14'),(105,29,'79.156.78.29','Mozilla/5.0 (iPhone; CPU iPhone OS 26_4_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/148.0.7778.100 Mobile/15E148 Safari/604.1','login','2026-05-11 17:18:54'),(106,19,'185.208.223.140','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login_fail','2026-05-11 17:40:22'),(107,19,'185.208.223.140','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login','2026-05-11 17:40:39'),(108,19,'185.208.223.140','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','logout','2026-05-11 17:46:03'),(109,8,'185.208.223.123','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-11 18:43:30'),(110,8,'185.208.223.123','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','logout','2026-05-11 18:45:26'),(111,1,'85.53.18.10','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-11 19:36:41'),(112,50,'79.117.209.6','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36','login_fail','2026-05-11 20:55:09'),(113,15,'79.157.43.111','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Mobile Safari/537.36','login','2026-05-11 21:30:16'),(114,21,'37.135.38.92','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:150.0) Gecko/20100101 Firefox/150.0','login_fail','2026-05-11 21:36:27'),(115,21,'37.135.38.92','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:150.0) Gecko/20100101 Firefox/150.0','login','2026-05-11 21:37:38'),(116,21,'37.135.38.92','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:150.0) Gecko/20100101 Firefox/150.0','logout','2026-05-11 22:29:08'),(117,32,'46.136.117.62','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-11 23:23:40'),(118,38,'90.160.115.89','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-12 15:57:26'),(119,15,'83.45.204.31','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-12 16:03:42'),(120,29,'104.28.88.137','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Safari/605.1.15','login','2026-05-12 16:49:44'),(121,32,'46.136.117.62','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','login','2026-05-12 16:58:57'),(122,17,'104.28.34.175','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Safari/605.1.15','login','2026-05-12 17:37:52'),(123,15,'83.45.204.31','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login','2026-05-12 18:06:07'),(124,43,'79.117.14.200','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.4 Mobile/15E148 Safari/604.1','login','2026-05-12 21:35:31'),(125,44,'38.254.126.227','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Safari/537.36','login_fail','2026-05-13 00:07:17'),(126,44,'38.254.126.227','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Safari/537.36','login_fail','2026-05-13 00:07:37'),(127,44,'38.254.126.227','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Safari/537.36','login_fail','2026-05-13 00:08:08'),(128,44,'38.254.126.227','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Safari/537.36','login_fail','2026-05-13 00:08:42'),(129,44,'38.254.126.227','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Safari/537.36','login','2026-05-13 00:10:43'),(130,45,'139.47.124.145','Mozilla/5.0 (iPhone; CPU iPhone OS 26_4_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) GSA/419.4.905781065 Mobile/15E148 Safari/604.1','login','2026-05-13 05:25:27'),(131,15,'83.45.204.31','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-13 07:21:12'),(132,15,'83.45.204.31','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36','login','2026-05-13 07:33:45'),(133,9,'92.178.204.227','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','login','2026-05-13 08:32:12');
/*!40000 ALTER TABLE `user_access_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_streaks`
--

DROP TABLE IF EXISTS `user_streaks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_streaks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `events_attended_streak` int NOT NULL DEFAULT '0',
  `events_attended_longest` int NOT NULL DEFAULT '0',
  `events_attended_last_date` date DEFAULT NULL,
  `sketching_streak` int NOT NULL DEFAULT '0',
  `sketching_longest` int NOT NULL DEFAULT '0',
  `sketching_last_date` date DEFAULT NULL,
  `login_streak` int NOT NULL DEFAULT '0',
  `login_longest` int NOT NULL DEFAULT '0',
  `login_last_date` date DEFAULT NULL,
  `total_events_attended` int NOT NULL DEFAULT '0',
  `total_sketches` int NOT NULL DEFAULT '0',
  `total_comments` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_streaks_user_id_unique` (`user_id`),
  CONSTRAINT `user_streaks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_streaks`
--

LOCK TABLES `user_streaks` WRITE;
/*!40000 ALTER TABLE `user_streaks` DISABLE KEYS */;
INSERT INTO `user_streaks` VALUES (1,1,1,1,'2026-06-06',0,0,NULL,1,1,'2026-05-11',1,0,0,'2026-04-28 21:36:45','2026-05-11 09:06:37'),(2,13,0,0,NULL,0,0,NULL,1,1,'2026-04-29',0,0,0,'2026-04-29 11:58:25','2026-04-29 11:58:25'),(3,12,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-11',2,0,0,'2026-04-29 19:57:10','2026-05-11 17:06:11'),(4,9,1,1,'2026-05-09',0,0,NULL,1,1,'2026-05-13',1,0,0,'2026-04-30 18:08:16','2026-05-13 08:32:12'),(5,17,1,1,'2026-06-06',0,0,NULL,1,1,'2026-05-12',2,0,0,'2026-05-02 10:21:40','2026-05-12 17:37:52'),(6,15,1,2,'2026-06-06',0,0,NULL,1,1,'2026-05-13',3,0,0,'2026-05-02 17:50:15','2026-05-13 07:21:12'),(7,18,1,1,'2026-05-09',0,0,NULL,0,0,NULL,1,0,0,'2026-05-03 09:06:49','2026-05-03 09:06:49'),(8,20,0,0,NULL,0,0,NULL,1,1,'2026-05-04',0,0,0,'2026-05-04 17:51:50','2026-05-04 17:51:50'),(9,21,2,2,'2026-05-23',0,0,NULL,1,1,'2026-05-11',2,0,0,'2026-05-08 16:54:46','2026-05-11 21:38:12'),(10,23,1,1,'2026-05-10',0,0,NULL,0,0,NULL,1,0,0,'2026-05-09 06:10:10','2026-05-09 06:10:10'),(11,26,2,2,'2026-05-23',0,0,NULL,0,0,NULL,2,0,0,'2026-05-09 06:43:52','2026-05-09 06:44:51'),(12,27,1,1,'2026-05-09',0,0,NULL,0,0,NULL,1,0,0,'2026-05-09 06:44:26','2026-05-09 06:44:26'),(13,31,0,0,NULL,0,0,NULL,1,1,'2026-05-09',0,0,0,'2026-05-09 08:05:44','2026-05-09 08:05:44'),(14,33,0,0,NULL,0,0,NULL,1,1,'2026-05-09',0,0,0,'2026-05-09 08:07:47','2026-05-09 08:07:47'),(15,7,2,2,'2026-05-23',1,1,'2026-05-09',1,1,'2026-05-11',2,1,0,'2026-05-09 08:19:21','2026-05-11 17:14:38'),(16,36,0,0,NULL,0,0,NULL,1,1,'2026-05-09',0,0,0,'2026-05-09 16:58:31','2026-05-09 16:58:31'),(17,32,1,1,'2026-06-06',0,0,NULL,1,1,'2026-05-12',2,0,0,'2026-05-09 18:19:29','2026-05-12 17:00:15'),(18,39,0,0,NULL,0,0,NULL,1,1,'2026-05-10',0,0,0,'2026-05-10 05:07:44','2026-05-10 05:07:44'),(19,35,0,0,NULL,0,0,NULL,1,1,'2026-05-10',0,0,0,'2026-05-10 05:45:14','2026-05-10 05:45:14'),(20,30,0,0,NULL,0,0,NULL,1,1,'2026-05-10',0,0,0,'2026-05-10 19:55:26','2026-05-10 19:55:26'),(21,8,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-11',1,0,0,'2026-05-10 20:50:01','2026-05-11 18:43:30'),(22,38,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-12',1,0,0,'2026-05-10 22:20:47','2026-05-12 15:57:26'),(23,40,0,0,NULL,0,0,NULL,1,1,'2026-05-11',0,0,0,'2026-05-11 16:07:30','2026-05-11 16:07:30'),(24,44,1,1,'2026-06-06',0,0,NULL,1,1,'2026-05-13',2,0,0,'2026-05-11 17:16:58','2026-05-13 00:11:49'),(25,29,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-12',1,0,0,'2026-05-11 17:18:54','2026-05-12 16:49:44'),(26,19,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-11',1,0,0,'2026-05-11 17:40:39','2026-05-11 17:41:30'),(27,49,1,1,'2026-05-23',0,0,NULL,0,0,NULL,1,0,0,'2026-05-11 19:42:41','2026-05-11 19:42:41'),(28,43,0,0,NULL,0,0,NULL,1,1,'2026-05-12',0,0,0,'2026-05-12 21:35:31','2026-05-12 21:35:31'),(29,45,1,1,'2026-05-23',0,0,NULL,1,1,'2026-05-13',1,0,0,'2026-05-13 05:25:27','2026-05-13 05:26:59');
/*!40000 ALTER TABLE `user_streaks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drive_avatar_file_id` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_style` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'adventurer',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_car` tinyint(1) NOT NULL DEFAULT '0',
  `locale` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ca',
  `role` enum('user','manager','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `email_verified` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `onboarding_completed` tinyint(1) NOT NULL DEFAULT '0',
  `onboarding_step` int NOT NULL DEFAULT '0',
  `onboarding_completed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'maclleida','info@usklleida.com','sprite:12',NULL,'notionists-neutral','+34 645 756 993',NULL,'$2y$12$CUdtfFcr67vxAVzh1KDyGuylGSKfuJy2vCpbdqKarZgcIw2yyK0D6',0,'ca','admin',1,NULL,'2026-04-18 19:10:13','2026-05-13 07:13:45',1,4,'2026-04-28 21:13:05'),(5,'admin','admin@usklleida.com','sprite:17',NULL,'croodles-neutral',NULL,NULL,'$2y$12$01dUuY4KL20QuetfiV06..YMZ6fGBe1kIktxVIdFHFX2k3pUlydEa',0,'ca','admin',1,NULL,'2026-04-18 20:34:20','2026-04-30 18:07:48',0,0,NULL),(7,'Nuria Mazo','numabe7788@gmail.com','sprite:22',NULL,'adventurer',NULL,NULL,'$2y$12$DaZJda8zdbvkfCU/2gRHBezBmZjFptYmoNAKExmYyeFUY19qNMVZS',1,'es','user',1,NULL,'2026-04-21 05:54:14','2026-05-09 22:05:26',1,4,'2026-05-09 21:08:39'),(8,'bartolome navarro','bartolomenavarroruiz@gmail.com','sprite:14',NULL,'adventurer',NULL,'2026-04-21 15:54:57','$2y$12$5jiwqP0HYWXcscHUeQl.6.23yTm8.CL4nUAht5m3HqH0yjL9UUQ4C',0,'ca','user',1,NULL,'2026-04-21 15:54:19','2026-04-21 15:54:57',0,0,NULL),(9,'Olga','neurotao@gmail.com','avatars/WmO9VnDVBOad4iyU2OyIEzt94w2he99scvOKVt8f.png','1UboTwWuZGaaVxX-facr5MPKsa4afNqR1','adventurer',NULL,'2026-04-28 22:18:18','$2y$12$XqRG.ZChiVfnCQL5r9SMFu1Fpfq7rzbNqecxB58rhYug6/mNWboNy',1,'ca','manager',1,NULL,'2026-04-28 22:08:01','2026-04-30 18:07:38',1,4,'2026-04-28 22:19:42'),(12,'Joan Mac','joan@maclleida.com','avatars/TYCHFlENShfg1cksDkD0HFTPozfCyrBwVHARwxPg.png','1nvUw5ZVDk3a4hu__rDFEEX43nT5z-E5n','notionists-neutral','645756993','2026-04-29 06:30:29','$2y$12$QlHYYGSdJTHXBZFmREvTu.O.j6oj9dF3uILKgdHd0SBI.JtCLIXHi',0,'ca','admin',1,NULL,'2026-04-29 06:30:00','2026-05-01 10:58:42',1,4,'2026-04-29 06:34:20'),(13,'Cristina cabeza','puntocriss@gmail.com','sprite:10',NULL,'croodles-neutral',NULL,'2026-04-29 09:23:03','$2y$12$y7DXxOkZppnQhfZjQy.kOeUV4GfSKvwXRYbsIyYow63IczIJmSHou',0,'ca','user',1,NULL,'2026-04-29 09:22:28','2026-04-29 09:24:32',1,4,'2026-04-29 09:24:32'),(14,'Ibra','ibrabinmoha@gmail.com','sprite:12',NULL,'adventurer',NULL,'2026-05-01 07:16:03','$2y$12$mYV1P9pPzqDxy5qTx1QJF.xBK8bkvH8ymx76ftD.jbJifAyQeo4O2',0,'ca','user',1,NULL,'2026-05-01 07:15:40','2026-05-01 07:16:03',0,0,NULL),(15,'Marçal Abella','marsalabella@gmail.com','avatars/6H0YCR9kV07wLlekffFmPeqP3seATU3JH0cWY2X9.jpg','1mTHJLfjZLJV251BvT5-px78gl7ts4B48','adventurer','647823443',NULL,'$2y$12$kTlNS0kefc4t3NyYV57D5eJtgSXDV.usM6CobGBeuZH3pdcAmujF2',0,'ca','admin',1,NULL,'2026-05-01 11:25:00','2026-05-13 07:34:40',1,2,'2026-05-02 17:54:30'),(17,'Joan Mestre','joanmestremorell@gmail.com','avatars/DgW9gXwr1iI5opqxtfuC0qQTrYrGYoIyLlHR3TgA.jpg',NULL,'adventurer',NULL,'2026-05-02 10:21:20','$2y$12$Js2kyghM9izNB6UzWMbJjebmx1z4ShRD2pfVaHb52eapSWWqeyTIK',1,'ca','admin',1,NULL,'2026-05-02 10:20:53','2026-05-11 14:57:31',1,4,'2026-05-02 10:42:16'),(18,'Jose-Goku','josegokuruiz@gmail.com','sprite:14',NULL,'fun-emoji',NULL,'2026-05-03 09:03:39','$2y$12$DEQrh62RiZQnfPl2dUZnl.E7Xu4qx0TXLxx2yNxX9fIvZOtlqaVgy',0,'es','user',1,NULL,'2026-05-03 09:03:04','2026-05-03 09:05:27',1,4,'2026-05-03 09:05:27'),(19,'Marina','brisda8@gmail.com','sprite:23',NULL,'lorelei-neutral','+34 667 57 00 83','2026-05-04 09:19:37','$2y$12$RvtRW4Wr61JMlt4/YL5jmO3/N1QO95S588YHZ9IbXxj//puCEzaJm',1,'ca','user',1,NULL,'2026-05-04 09:16:43','2026-05-04 09:29:10',1,4,'2026-05-04 09:29:10'),(20,'Lienzo Test','lienzovital@gmail.com','sprite:0',NULL,'adventurer',NULL,'2026-05-04 17:50:40','$2y$12$.TkAWOzGSDJmk0W6h4qRS.QvEvCtx5Gg6vCvxMm163Akfth5Y7mQe',0,'ca','user',1,NULL,'2026-05-04 17:47:54','2026-05-04 17:56:41',0,2,NULL),(21,'Juanjo Vilaseca','uskjuanjo@gmail.com','avatars/1s79WDYByRthh9510ZnRb44w92Rce4Ie81lIbFln.jpg',NULL,'bottts-neutral',NULL,NULL,'$2y$12$SNfwgl1NTeFeTe/SaSL2y.WNRYlGwiLmFlpiieItYEwDbvMaUQPpy',0,'ca','admin',1,NULL,'2026-05-08 15:46:16','2026-05-11 22:15:44',0,3,NULL),(22,'Ricard Batlle Solé','ribatlle@gmail.com','sprite:6',NULL,'croodles','+34619084602','2026-05-09 06:03:51','$2y$12$B9XvAF7KXfpJwyh9Lg5ps.2DwAn6g1v0MPMwRfddVhxUpm/AIOoT.',1,'ca','user',1,NULL,'2026-05-09 06:03:21','2026-05-09 06:04:50',1,4,'2026-05-09 06:04:50'),(23,'Angi Farré','punsi.angi@gmail.com','sprite:10',NULL,'croodles-neutral','646146773','2026-05-09 06:05:55','$2y$12$MorzSVqcl8RJo9nVcmko8eF8I7EU9P9gI4K8XsWCyY7xSq4FrI3dq',1,'ca','user',1,NULL,'2026-05-09 06:05:18','2026-05-09 06:08:38',1,4,'2026-05-09 06:08:38'),(24,'Alexandra Ceausu','7.1.99.alex@gmail.com','sprite:2',NULL,'adventurer','+34722340032','2026-05-09 06:19:24','$2y$12$m3CLb2BcmajSAlNgjnqw6.Ri6mhcUZe/7osvKVyHuQwJugestlktG',1,'ca','user',1,NULL,'2026-05-09 06:17:22','2026-05-09 06:21:50',0,3,NULL),(25,'Paquita Sanchez Ponce','paquitasanchezp@gmail.com','sprite:10',NULL,'adventurer','626439698','2026-05-09 06:33:27','$2y$12$23.hitirC9CRXy1clGk7jexTtTMakevQjDLs66IETDjx8eeFUK3ZK',0,'ca','user',1,NULL,'2026-05-09 06:32:18','2026-05-09 06:43:04',1,4,'2026-05-09 06:43:04'),(26,'Cristina Sánchez Moralejo','csmoralejo@hotmail.com','avatars/zMsDxqQc57ndpyLEGvcqsFR7H1dTOMVOPdA9bTmZ.jpg',NULL,'adventurer','+34625850802','2026-05-09 06:39:13','$2y$12$yrq4r85g8mpJ6ivDxrSoAOlKTdjBLgubCyJRhrrtKvZpByMt2NwX.',0,'','user',1,NULL,'2026-05-09 06:37:59','2026-05-09 06:49:03',0,3,NULL),(27,'Fernando Grigelmo','fernando.grigelmo@gmail.com','sprite:1',NULL,'big-smile','+34657933398','2026-05-09 06:40:43','$2y$12$EDmockcD6qZG/B2xCNI09OOGnlI7nWHA4rXbo9HLftPGjVK0hEHFe',1,'ca','user',1,NULL,'2026-05-09 06:40:12','2026-05-09 06:42:01',0,3,NULL),(28,'Eduard Pallà Segura','edupaso@hotmail.com','sprite:6',NULL,'adventurer','+34610433670','2026-05-09 07:29:00','$2y$12$gtUoumKJALifwA67WLcqBOEezk/Ly81wKUlUgJJ627btmBp2PWEta',1,'ca','user',1,NULL,'2026-05-09 07:27:13','2026-05-09 07:30:24',1,4,'2026-05-09 07:30:24'),(29,'Joan Porta Vicente','joanportavicente@gmail.com','sprite:9',NULL,'avataaars',NULL,'2026-05-09 07:29:40','$2y$12$A9h9s/BGGcr3nYyTRNGeXeAzRYwvTA2G1iSYp1CURljnbZmUS8VD2',1,'ca','user',1,NULL,'2026-05-09 07:28:07','2026-05-11 17:20:06',1,4,'2026-05-11 17:20:06'),(30,'Pere Rosinach Palau','pererosinach@gmail.com','sprite:15',NULL,'croodles-neutral',NULL,'2026-05-09 07:34:34','$2y$12$W63EMy.JpWe/V3bQye4YFOpAImzr75FEgg0uzCtL6Abnclj50.lXe',0,'ca','user',1,NULL,'2026-05-09 07:34:18','2026-05-09 07:36:31',1,4,'2026-05-09 07:36:31'),(31,'Rosa Maria Isaac','rosamariysac@hotmail.com','sprite:2',NULL,'adventurer',NULL,'2026-05-09 08:04:42','$2y$12$17DabzHFP8qOfxWHW7Ny9eJFJY./0E9aCOukQQhwxrtXdYmblbmvK',0,'ca','user',1,NULL,'2026-05-09 07:58:49','2026-05-09 08:06:24',1,4,'2026-05-09 08:06:24'),(32,'Nuria Sanuy Diez','nsanuy65@gmail.com','sprite:2',NULL,'adventurer',NULL,'2026-05-09 08:00:20','$2y$12$PUedAYoSE.QLSrzyL1SBhuV1JxDKBn8Auv8q0rvJNeOJ35i2Fj7qu',0,'ca','user',1,NULL,'2026-05-09 07:59:19','2026-05-09 08:03:15',1,4,'2026-05-09 08:03:15'),(33,'Josep Enric Esquerda Colell','josep.esquerda@udl.cat','sprite:0',NULL,'avataaars',NULL,'2026-05-09 08:01:49','$2y$12$mTAyuOeY3xPoiK6bTb62y.buJcxOrz/uR1rNjhbR5AIp.4k.9UpzG',1,'ca','user',1,NULL,'2026-05-09 08:01:23','2026-05-09 08:09:18',1,4,'2026-05-09 08:09:18'),(34,'M.Mercè Jornet Traguany','mariamerce5@hotmail.com','sprite:1',NULL,'adventurer',NULL,NULL,'$2y$12$ZTwiDSShKmkToGa2MrKih.0H7yjuYm3VrjaV9XZe9QSfwfXY8qshG',0,'ca','user',1,NULL,'2026-05-09 08:12:21','2026-05-10 14:59:54',0,0,NULL),(35,'Alicia Aguilo Regla','aliciaguilo@gmail.com','sprite:4',NULL,'adventurer',NULL,'2026-05-09 11:21:58','$2y$12$IuDDP.vHboR40gGJ0DMlC.zhMleWmFWXkZTKR7kHvQ4Nt6TVqRaEW',1,'ca','user',1,NULL,'2026-05-09 11:21:19','2026-05-09 11:23:29',0,3,NULL),(36,'Carmen','travisotetheone@gmail.com','sprite:2',NULL,'adventurer',NULL,'2026-05-09 11:44:22','$2y$12$ebvGqaZvSSRRci/uwwK61ujFYDiscW942T8sF/CPCY0rgvWbr21/G',1,'ca','user',1,NULL,'2026-05-09 11:44:05','2026-05-09 11:45:28',1,4,'2026-05-09 11:45:28'),(37,'Anna Viaña','annaviach5@gmail.com','sprite:23',NULL,'pixel-art','+34679516898','2026-05-09 11:49:13','$2y$12$V8lY6N.If2dYq./ka7MQquW1d50XxKIvpJESlrbXAk445W6DlQlbG',1,'ca','user',1,NULL,'2026-05-09 11:48:32','2026-05-09 11:52:12',0,3,NULL),(38,'Susana Besagonill','susanabesagonill@gmail.com','sprite:23',NULL,'adventurer',NULL,'2026-05-09 12:06:44','$2y$12$DusiP1L26wGlSd1cwuqbkOCwhd1xxCWFWd0Hrvcv9pUbUtXkpvSUG',0,'es','user',1,NULL,'2026-05-09 12:06:18','2026-05-09 12:08:06',1,4,'2026-05-09 12:08:06'),(39,'Ricard Reig','ricreigv@gmail.com','sprite:21',NULL,'adventurer','669518901','2026-05-09 14:10:35','$2y$12$/Fg7KgsiTfJ/neGbJjE8AeI8BelArQnHe57c3IHKlleAoRQ9nkg9u',1,'ca','user',1,NULL,'2026-05-09 14:09:47','2026-05-09 14:16:20',1,4,'2026-05-09 14:16:20'),(40,'Cris','lectora_cris@yahoo.es','sprite:2',NULL,'adventurer','618982918','2026-05-09 14:44:02','$2y$12$E6z9Dx3hP8YbTIfm1DUk9eLvjMGJDX/WgmaSiv0OKJIZZTLu10B4C',1,'ca','user',1,NULL,'2026-05-09 14:43:20','2026-05-11 16:07:09',1,4,'2026-05-09 14:49:38'),(41,'Marga Sorribes','msorri25@gmail.com','sprite:1',NULL,'adventurer',NULL,'2026-05-09 16:20:53','$2y$12$WYcjKg/uzYXm40gZPn2nz.7iQ/tvoAFBppvUESClKGQJmpqayBVYy',0,'ca','user',1,NULL,'2026-05-09 16:20:31','2026-05-09 16:22:28',1,4,'2026-05-09 16:22:28'),(42,'Rebeca Manceñido Oses','rebecamoses11@gmail.com','sprite:19',NULL,'adventurer',NULL,'2026-05-09 16:42:31','$2y$12$viSWXQVKzuFAFVGK8C1OxuT712ZwO39ASfMeUqxeK7IV3jF/j7h7i',0,'ca','user',1,NULL,'2026-05-09 16:42:16','2026-05-09 16:43:40',1,4,'2026-05-09 16:43:40'),(43,'Cinto Lopez','cinto.lopez@gmail.com','sprite:16',NULL,'bottts-neutral',NULL,'2026-05-11 07:19:08','$2y$12$L8dIGWfVjLdzrxuMBd1JHezzrpK38Kv/DajXDJ4ago0Ndw0r1L23K',0,'ca','user',1,NULL,'2026-05-11 07:18:37','2026-05-11 07:19:08',0,0,NULL),(44,'Anna Maria','maragda11@gmail.com','sprite:17',NULL,'adventurer',NULL,'2026-05-11 17:14:55','$2y$12$fdYleHP5Pm0NvrtHDm7QD.VbnYFy6kBLYBwdWfwtC2n9/2n1Qbcaq',0,'ca','user',1,NULL,'2026-05-11 17:11:32','2026-05-11 17:15:31',1,4,'2026-05-11 17:15:31'),(45,'Iolanda','iolan.andres@gmail.com','sprite:10',NULL,'adventurer',NULL,'2026-05-11 17:35:06','$2y$12$AIgUg3l95VcSIuW.Ri0iYuVoPVIunQUf95D0HEwZB5YAZ4/VF9Bm2',0,'ca','user',1,NULL,'2026-05-11 17:34:51','2026-05-11 17:35:23',1,4,'2026-05-11 17:35:23'),(46,'Maria Fenix','inmayalmafenix2023@gmail.com','sprite:12',NULL,'adventurer',NULL,'2026-05-11 17:40:47','$2y$12$g3PIushXCRP0mcr40B94Ue3oNYRzOQ.UyDQ0ERxG10egoaHZDgaEi',0,'ca','user',1,NULL,'2026-05-11 17:37:39','2026-05-11 17:42:45',1,4,'2026-05-11 17:42:45'),(47,'MIRELA ADELA SELESAN','mikaelaadela@gmail.com','sprite:10',NULL,'pixel-art','657945343','2026-05-11 18:09:13','$2y$12$wZ8AaXJHlmyg.z6CEXiDFenbiBdmHyIPYmF7DJMkYwtNgTRiRoec6',0,'ca','user',1,NULL,'2026-05-11 18:08:34','2026-05-11 18:14:35',1,4,'2026-05-11 18:14:35'),(48,'Emilia Muset Pedrosa','emiliamuset@gmail.com','sprite:5',NULL,'croodles-neutral',NULL,'2026-05-11 19:19:18','$2y$12$RhZF3loJBGuaqgO.GWN1G.VLc7SctbpTVf5p/Q0OYpnKQo3ATS5Lm',0,'ca','user',1,NULL,'2026-05-11 19:18:31','2026-05-11 19:19:18',0,0,NULL),(49,'Joan Miquel Flamarich','jflamarich1@gmail.com','sprite:19',NULL,'adventurer',NULL,'2026-05-11 19:40:45','$2y$12$jAsVrMBi8FgMsVYw1SpE3uPsj5A5/A4I6J6bGvzKwoPtCVug8wlb2',1,'ca','user',1,NULL,'2026-05-11 19:40:11','2026-05-11 19:42:08',1,4,'2026-05-11 19:42:08'),(50,'Maria','mariamerce06@gmail.com','sprite:7',NULL,'adventurer',NULL,NULL,'$2y$12$9wn8rd19DuKt4hoXNgSvd.px3emNOlfSFIQ2hvF70JgHlCWWy6f3u',0,'ca','user',0,NULL,'2026-05-11 20:54:32','2026-05-11 20:54:32',0,0,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `videos`
--

DROP TABLE IF EXISTS `videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `videos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `youtube_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `videos`
--

LOCK TABLES `videos` WRITE;
/*!40000 ALTER TABLE `videos` DISABLE KEYS */;
INSERT INTO `videos` VALUES (1,'trobada BCN','https://www.youtube.com/watch?v=Qsv_RzWAUqY',1,5,'2026-04-19 06:37:33','2026-05-10 07:04:55'),(2,'Bibliioteca IEI','https://www.youtube.com/watch?v=deDHREZ7vaM',0,0,'2026-04-19 09:29:01','2026-05-09 14:59:13'),(3,'RESUM 2025','https://www.youtube.com/watch?v=AGvbN7gtnv4',1,8,'2026-04-19 09:29:30','2026-05-09 15:00:18'),(4,'les pallargues. març 26','https://www.youtube.com/watch?v=5wvnutJ-uEY',1,2,'2026-04-19 09:29:59','2026-04-19 09:29:59'),(5,'febrer 2026 Centre Civic Balafia','https://www.youtube.com/watch?v=tl-7muXasXg',0,0,'2026-04-19 09:30:26','2026-05-10 07:02:31'),(6,'PENELLES. 18 gener 2026','https://www.youtube.com/watch?v=jdK3Cuc1AR0',1,4,'2026-04-19 09:30:48','2026-05-10 07:04:05'),(7,'25 abril 2026 agermanament Lleida & Castelló al castell del rei','https://www.youtube.com/watch?v=a8blkLLiThk',1,3,'2026-05-09 14:51:25','2026-05-10 07:04:24'),(8,'22 Novembre 25.  agermanament a Castelló','https://www.youtube.com/watch?v=MR82HxSU5Qc',0,7,'2026-05-09 14:55:01','2026-05-09 15:03:58'),(9,'9 Maig a Tarrés','https://youtu.be/ilhDEgHSN6E?si=17sINsQLQYEzSlGl',1,1,'2026-05-10 06:59:03','2026-05-10 06:59:51'),(10,'10 maig Cervera','https://youtu.be/TmqL3svthpU',1,1,'2026-05-11 07:11:38','2026-05-11 07:11:38');
/*!40000 ALTER TABLE `videos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-13 11:14:19
