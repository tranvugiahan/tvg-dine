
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
DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `address_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `address_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postcode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `admin_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_user_groups` (
  `user_group_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_group_name` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `auto_assign` tinyint(1) DEFAULT '0',
  `auto_assign_mode` tinyint DEFAULT '1',
  `auto_assign_limit` int DEFAULT '20',
  `auto_assign_availability` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin_user_groups` WRITE;
/*!40000 ALTER TABLE `admin_user_groups` DISABLE KEYS */;
INSERT INTO `admin_user_groups` VALUES (1,'Owners','Default group for owners',0,1,20,1,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Managers','Default group for managers',0,1,20,1,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Waiters','Default group for waiters.',0,1,20,1,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Delivery','Default group for delivery drivers.',0,1,20,1,'2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `admin_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `admin_user_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_user_preferences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `item` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin_user_preferences` WRITE;
/*!40000 ALTER TABLE `admin_user_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_user_preferences` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `admin_user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_user_roles` (
  `user_role_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin_user_roles` WRITE;
/*!40000 ALTER TABLE `admin_user_roles` DISABLE KEYS */;
INSERT INTO `admin_user_roles` VALUES (1,'Owner','owner','Default role for restaurant owners',NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Manager','manager','Default role for restaurant managers.','a:16:{s:15:\"Admin.Dashboard\";s:1:\"1\";s:16:\"Admin.Categories\";s:1:\"1\";s:14:\"Admin.Statuses\";s:1:\"1\";s:12:\"Admin.Staffs\";s:1:\"1\";s:17:\"Admin.StaffGroups\";s:1:\"1\";s:15:\"Admin.Customers\";s:1:\"1\";s:20:\"Admin.CustomerGroups\";s:1:\"1\";s:14:\"Admin.Payments\";s:1:\"1\";s:18:\"Admin.Reservations\";s:1:\"1\";s:12:\"Admin.Orders\";s:1:\"1\";s:12:\"Admin.Tables\";s:1:\"1\";s:15:\"Admin.Locations\";s:1:\"1\";s:15:\"Admin.Mealtimes\";s:1:\"1\";s:11:\"Admin.Menus\";s:1:\"1\";s:11:\"Site.Themes\";s:1:\"1\";s:18:\"Admin.MediaManager\";s:1:\"1\";}','2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Waiter','waiter','Default role for restaurant waiters.','a:4:{s:16:\"Admin.Categories\";s:1:\"1\";s:18:\"Admin.Reservations\";s:1:\"1\";s:12:\"Admin.Orders\";s:1:\"1\";s:11:\"Admin.Menus\";s:1:\"1\";}','2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Delivery','delivery','Default role for restaurant delivery.','a:3:{s:14:\"Admin.Statuses\";s:1:\"1\";s:18:\"Admin.Reservations\";s:1:\"1\";s:12:\"Admin.Orders\";s:1:\"1\";}','2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `admin_user_roles` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `admin_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_users` (
  `user_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_role_id` bigint unsigned DEFAULT NULL,
  `language_id` bigint unsigned DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `sale_permission` tinyint NOT NULL DEFAULT '0',
  `username` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `super_user` tinyint(1) DEFAULT NULL,
  `reset_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reset_time` datetime DEFAULT NULL,
  `activation_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_activated` tinyint(1) DEFAULT NULL,
  `activated_at` datetime DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_seen` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `invited_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `admin_users_username_unique` (`username`),
  UNIQUE KEY `admin_users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `admin_users_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_users_groups` (
  `user_id` int unsigned NOT NULL,
  `user_group_id` int unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`user_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin_users_groups` WRITE;
/*!40000 ALTER TABLE `admin_users_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_users_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `assignable_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignable_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `assignable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assignable_id` bigint unsigned NOT NULL,
  `assignee_id` int unsigned DEFAULT NULL,
  `assignee_group_id` int unsigned DEFAULT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `status_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `assignable_logs_assignable` (`assignable_type`,`assignable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `assignable_logs` WRITE;
/*!40000 ALTER TABLE `assignable_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `assignable_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `parent_id` int DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `nest_left` int DEFAULT NULL,
  `nest_right` int DEFAULT NULL,
  `permalink_slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  KEY `idx_categories_status` (`status`),
  KEY `idx_categories_status_priority` (`status`,`priority`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Appetizer','Sed consequat, sapien in scelerisque egestas, neque nisi dapibus magna, non malesuada lectus ligula vel justo. Vestibulum felis nisi, tincidunt eu est quis, faucibus tincidunt ante.',NULL,1,1,NULL,NULL,'appetizer','2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Main Course','',NULL,6,1,NULL,NULL,'main-course','2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Salads','Etiam tristique pretium enim, vel convallis sem fermentum eget. Donec porta risus vestibulum elit gravida ornare. Quisque neque mi, tincidunt quis leo eget, ornare aliquam nulla. Morbi at lacinia lorem. Aenean at accumsan turpis.',NULL,3,1,NULL,NULL,'salads','2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Seafoods','Morbi blandit massa et massa ornare, sed aliquam risus suscipit. Suspendisse et felis vitae ex pulvinar dictum et non dui. Suspendisse ullamcorper diam ac aliquet malesuada. Duis auctor nisi turpis, a ornare nisi auctor sit amet. Suspendisse imperdiet magna accumsan libero laoreet, consectetur sollicitudin sem maximus.',NULL,4,1,NULL,NULL,'seafoods','2026-08-03 09:09:52','2026-08-03 09:09:52'),(5,'Traditional','Vivamus interdum erat ac aliquam porttitor. Morbi malesuada ligula non elit sagittis, et facilisis dolor porta. Aenean aliquet leo eu massa tempor varius. Donec a erat massa. Praesent vitae libero a ligula auctor laoreet.',NULL,5,1,NULL,NULL,'traditional','2026-08-03 09:09:52','2026-08-03 09:09:52'),(6,'Desserts','',NULL,8,1,NULL,NULL,'desserts','2026-08-03 09:09:52','2026-08-03 09:09:52'),(7,'Drinks','',NULL,9,1,NULL,NULL,'drinks','2026-08-03 09:09:52','2026-08-03 09:09:52'),(8,'Specials','Praesent nec velit faucibus, consequat justo eu, malesuada est. Aenean leo ipsum, venenatis nec dapibus ullamcorper, volutpat eget leo. Phasellus nec ipsum lorem. Etiam nec ullamcorper augue. Phasellus mauris turpis, consequat et rutrum at, bibendum eu mi.',NULL,2,1,NULL,NULL,'specials','2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `country_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `country_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso_code_2` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iso_code_3` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `format` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `priority` int NOT NULL DEFAULT '999',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`country_id`),
  KEY `idx_countries_status_default` (`status`,`is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=240 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'Afghanistan','AF','AFG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(2,'Albania','AL','ALB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(3,'Algeria','DZ','DZA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(4,'American Samoa','AS','ASM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(5,'Andorra','AD','AND',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(6,'Angola','AO','AGO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(7,'Anguilla','AI','AIA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(8,'Antarctica','AQ','ATA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(9,'Antigua and Barbuda','AG','ATG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(10,'Argentina','AR','ARG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(11,'Armenia','AM','ARM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(12,'Aruba','AW','ABW',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(13,'Australia','AU','AUS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(14,'Austria','AT','AUT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(15,'Azerbaijan','AZ','AZE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(16,'Bahamas','BS','BHS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(17,'Bahrain','BH','BHR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(18,'Bangladesh','BD','BGD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(19,'Barbados','BB','BRB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(20,'Belarus','BY','BLR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(21,'Belgium','BE','BEL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(22,'Belize','BZ','BLZ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(23,'Benin','BJ','BEN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(24,'Bermuda','BM','BMU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(25,'Bhutan','BT','BTN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(26,'Bolivia','BO','BOL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(27,'Bosnia and Herzegowina','BA','BIH',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(28,'Botswana','BW','BWA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(29,'Bouvet Island','BV','BVT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(30,'Brazil','BR','BRA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(31,'British Indian Ocean Territory','IO','IOT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(32,'Brunei Darussalam','BN','BRN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(33,'Bulgaria','BG','BGR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(34,'Burkina Faso','BF','BFA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(35,'Burundi','BI','BDI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(36,'Cambodia','KH','KHM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(37,'Cameroon','CM','CMR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(38,'Canada','CA','CAN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(39,'Cape Verde','CV','CPV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(40,'Cayman Islands','KY','CYM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(41,'Central African Republic','CF','CAF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(42,'Chad','TD','TCD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(43,'Chile','CL','CHL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(44,'China','CN','CHN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(45,'Christmas Island','CX','CXR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(46,'Cocos (Keeling) Islands','CC','CCK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(47,'Colombia','CO','COL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(48,'Comoros','KM','COM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(49,'Congo','CG','COG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(50,'Cook Islands','CK','COK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(51,'Costa Rica','CR','CRI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(52,'Cote D\'Ivoire','CI','CIV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(53,'Croatia','HR','HRV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(54,'Cuba','CU','CUB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(55,'Cyprus','CY','CYP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(56,'Czech Republic','CZ','CZE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(57,'Denmark','DK','DNK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(58,'Djibouti','DJ','DJI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(59,'Dominica','DM','DMA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(60,'Dominican Republic','DO','DOM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(61,'East Timor','TP','TMP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(62,'Ecuador','EC','ECU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(63,'Egypt','EG','EGY',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(64,'El Salvador','SV','SLV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(65,'Equatorial Guinea','GQ','GNQ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(66,'Eritrea','ER','ERI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(67,'Estonia','EE','EST',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(68,'Ethiopia','ET','ETH',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(69,'Falkland Islands (Malvinas)','FK','FLK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(70,'Faroe Islands','FO','FRO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(71,'Fiji','FJ','FJI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(72,'Finland','FI','FIN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(73,'France','FR','FRA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(74,'France, Metropolitan','FX','FXX',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(75,'French Guiana','GF','GUF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(76,'French Polynesia','PF','PYF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(77,'French Southern Territories','TF','ATF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(78,'Gabon','GA','GAB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(79,'Gambia','GM','GMB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(80,'Georgia','GE','GEO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(81,'Germany','DE','DEU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(82,'Ghana','GH','GHA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(83,'Gibraltar','GI','GIB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(84,'Greece','GR','GRC',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(85,'Greenland','GL','GRL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(86,'Grenada','GD','GRD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(87,'Guadeloupe','GP','GLP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(88,'Guam','GU','GUM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(89,'Guatemala','GT','GTM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(90,'Guinea','GN','GIN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(91,'Guinea-bissau','GW','GNB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(92,'Guyana','GY','GUY',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(93,'Haiti','HT','HTI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(94,'Heard and Mc Donald Islands','HM','HMD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(95,'Honduras','HN','HND',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(96,'Hong Kong','HK','HKG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(97,'Hungary','HU','HUN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(98,'Iceland','IS','ISL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(99,'India','IN','IND',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(100,'Indonesia','ID','IDN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(101,'Iran (Islamic Republic of)','IR','IRN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(102,'Iraq','IQ','IRQ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(103,'Ireland','IE','IRL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(104,'Israel','IL','ISR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(105,'Italy','IT','ITA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(106,'Jamaica','JM','JAM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(107,'Japan','JP','JPN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(108,'Jordan','JO','JOR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(109,'Kazakhstan','KZ','KAZ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(110,'Kenya','KE','KEN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(111,'Kiribati','KI','KIR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(112,'North Korea','KP','PRK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(113,'Korea, Republic of','KR','KOR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(114,'Kuwait','KW','KWT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(115,'Kyrgyzstan','KG','KGZ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(116,'Lao People\'s Democratic Republic','LA','LAO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(117,'Latvia','LV','LVA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(118,'Lebanon','LB','LBN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(119,'Lesotho','LS','LSO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(120,'Liberia','LR','LBR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(121,'Libyan Arab Jamahiriya','LY','LBY',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(122,'Liechtenstein','LI','LIE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(123,'Lithuania','LT','LTU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(124,'Luxembourg','LU','LUX',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(125,'Macau','MO','MAC',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(126,'FYROM','MK','MKD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(127,'Madagascar','MG','MDG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(128,'Malawi','MW','MWI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(129,'Malaysia','MY','MYS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(130,'Maldives','MV','MDV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(131,'Mali','ML','MLI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(132,'Malta','MT','MLT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(133,'Marshall Islands','MH','MHL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(134,'Martinique','MQ','MTQ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(135,'Mauritania','MR','MRT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(136,'Mauritius','MU','MUS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(137,'Mayotte','YT','MYT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(138,'Mexico','MX','MEX',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(139,'Micronesia, Federated States of','FM','FSM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(140,'Moldova, Republic of','MD','MDA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(141,'Monaco','MC','MCO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(142,'Mongolia','MN','MNG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(143,'Montserrat','MS','MSR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(144,'Morocco','MA','MAR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(145,'Mozambique','MZ','MOZ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(146,'Myanmar','MM','MMR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(147,'Namibia','NA','NAM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(148,'Nauru','NR','NRU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(149,'Nepal','NP','NPL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(150,'Netherlands','NL','NLD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(151,'Netherlands Antilles','AN','ANT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(152,'New Caledonia','NC','NCL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(153,'New Zealand','NZ','NZL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(154,'Nicaragua','NI','NIC',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(155,'Niger','NE','NER',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(156,'Nigeria','NG','NGA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(157,'Niue','NU','NIU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(158,'Norfolk Island','NF','NFK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(159,'Northern Mariana Islands','MP','MNP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(160,'Norway','NO','NOR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(161,'Oman','OM','OMN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(162,'Pakistan','PK','PAK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(163,'Palau','PW','PLW',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(164,'Panama','PA','PAN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(165,'Papua New Guinea','PG','PNG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(166,'Paraguay','PY','PRY',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(167,'Peru','PE','PER',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(168,'Philippines','PH','PHL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(169,'Pitcairn','PN','PCN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(170,'Poland','PL','POL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(171,'Portugal','PT','PRT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(172,'Puerto Rico','PR','PRI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(173,'Qatar','QA','QAT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(174,'Reunion','RE','REU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(175,'Romania','RO','ROM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(176,'Russian Federation','RU','RUS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(177,'Rwanda','RW','RWA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(178,'Saint Kitts and Nevis','KN','KNA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(179,'Saint Lucia','LC','LCA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(180,'Saint Vincent and the Grenadines','VC','VCT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(181,'Samoa','WS','WSM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(182,'San Marino','SM','SMR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(183,'Sao Tome and Principe','ST','STP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(184,'Saudi Arabia','SA','SAU',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(185,'Senegal','SN','SEN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(186,'Seychelles','SC','SYC',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(187,'Sierra Leone','SL','SLE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(188,'Singapore','SG','SGP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(189,'Slovak Republic','SK','SVK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(190,'Slovenia','SI','SVN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(191,'Solomon Islands','SB','SLB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(192,'Somalia','SO','SOM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(193,'South Africa','ZA','ZAF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(194,'South Georgia &amp; South Sandwich Islands','GS','SGS',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(195,'Spain','ES','ESP',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(196,'Sri Lanka','LK','LKA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(197,'St. Helena','SH','SHN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(198,'St. Pierre and Miquelon','PM','SPM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(199,'Sudan','SD','SDN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(200,'Suriname','SR','SUR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(201,'Svalbard and Jan Mayen Islands','SJ','SJM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(202,'Swaziland','SZ','SWZ',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(203,'Sweden','SE','SWE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(204,'Switzerland','CH','CHE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(205,'Syrian Arab Republic','SY','SYR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(206,'Taiwan','TW','TWN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(207,'Tajikistan','TJ','TJK',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(208,'Tanzania, United Republic of','TZ','TZA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(209,'Thailand','TH','THA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(210,'Togo','TG','TGO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(211,'Tokelau','TK','TKL',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(212,'Tonga','TO','TON',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(213,'Trinidad and Tobago','TT','TTO',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(214,'Tunisia','TN','TUN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(215,'Turkey','TR','TUR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(216,'Turkmenistan','TM','TKM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(217,'Turks and Caicos Islands','TC','TCA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(218,'Tuvalu','TV','TUV',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(219,'Uganda','UG','UGA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(220,'Ukraine','UA','UKR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(221,'United Arab Emirates','AE','ARE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(222,'United Kingdom','GB','GBR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(223,'United States','US','USA',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(224,'United States Minor Outlying Islands','UM','UMI',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(225,'Uruguay','UY','URY',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(226,'Uzbekistan','UZ','UZB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(227,'Vanuatu','VU','VUT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(228,'Vatican City State (Holy See)','VA','VAT',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(229,'Venezuela','VE','VEN',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(230,'Viet Nam','VN','VNM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(231,'Virgin Islands (British)','VG','VGB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(232,'Virgin Islands (U.S.)','VI','VIR',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(233,'Wallis and Futuna Islands','WF','WLF',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(234,'Western Sahara','EH','ESH',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(235,'Yemen','YE','YEM',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(236,'Yugoslavia','YU','YUG',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(237,'Democratic Republic of Congo','CD','COD',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(238,'Zambia','ZM','ZMB',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(239,'Zimbabwe','ZW','ZWE',NULL,1,999,'2026-08-03 09:09:51','2026-08-03 09:09:51',0);
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies` (
  `currency_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `country_id` int NOT NULL,
  `currency_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_symbol` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_rate` decimal(15,8) NOT NULL,
  `symbol_position` tinyint(1) DEFAULT NULL,
  `thousand_sign` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `decimal_sign` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `decimal_position` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso_alpha2` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iso_alpha3` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iso_numeric` int DEFAULT NULL,
  `currency_status` int DEFAULT NULL,
  `updated_at` timestamp NOT NULL,
  `created_at` timestamp NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`currency_id`),
  KEY `idx_currencies_status_default` (`currency_status`,`is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `currencies` WRITE;
/*!40000 ALTER TABLE `currencies` DISABLE KEYS */;
INSERT INTO `currencies` VALUES (1,222,'Pound Sterling','GBP','£',0.00000000,0,',','.','2','GB','GBR',826,1,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(2,73,'Euro','EUR','€',0.00000000,0,',','.','2','FR','FRA',0,0,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(3,223,'US Dollar','USD','$',0.00000000,0,',','.','2','US','USA',840,0,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(4,44,'Yuan Renminbi','CNY','¥',0.00000000,0,',','.','2','CN','CHN',156,0,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(5,13,'Australian Dollar','AUD','$',0.00000000,0,',','.','2','AU','AUS',36,1,'2026-08-03 09:09:51','2026-08-03 09:09:51',0),(6,156,'Naira','NGN','₦',0.00000000,0,',','.','2','NG','NGA',566,1,'2026-08-03 09:09:51','2026-08-03 09:09:51',0);
/*!40000 ALTER TABLE `currencies` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `customer_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_groups` (
  `customer_group_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `group_name` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `approval` tinyint(1) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`customer_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `customer_groups` WRITE;
/*!40000 ALTER TABLE `customer_groups` DISABLE KEYS */;
INSERT INTO `customer_groups` VALUES (1,'Default group',NULL,0,1,'2026-08-03 09:09:51','2026-08-03 09:09:51');
/*!40000 ALTER TABLE `customer_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  `newsletter` tinyint(1) DEFAULT NULL,
  `customer_group_id` int NOT NULL,
  `ip_address` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `status` tinyint(1) NOT NULL,
  `reset_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reset_time` datetime DEFAULT NULL,
  `activation_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_activated` tinyint(1) DEFAULT NULL,
  `activated_at` datetime DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_seen` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL,
  `invited_at` timestamp NULL DEFAULT NULL,
  `last_location_area` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `customers_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `dining_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dining_areas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_plan` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_dining_areas_location_id` (`id`,`location_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `dining_areas` WRITE;
/*!40000 ALTER TABLE `dining_areas` DISABLE KEYS */;
INSERT INTO `dining_areas` VALUES (1,1,'Default',NULL,NULL,'2026-08-03 09:09:51','2026-08-03 09:09:51');
/*!40000 ALTER TABLE `dining_areas` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `dining_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dining_sections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `is_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dining_sections_location_id_index` (`location_id`),
  KEY `idx_dining_sections_enabled` (`id`,`is_enabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `dining_sections` WRITE;
/*!40000 ALTER TABLE `dining_sections` DISABLE KEYS */;
/*!40000 ALTER TABLE `dining_sections` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `dining_tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dining_tables` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dining_area_id` bigint unsigned NOT NULL,
  `dining_section_id` bigint unsigned DEFAULT NULL,
  `parent_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shape` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_capacity` int NOT NULL DEFAULT '0',
  `max_capacity` int NOT NULL DEFAULT '0',
  `extra_capacity` int NOT NULL DEFAULT '0',
  `is_combo` tinyint(1) NOT NULL DEFAULT '0',
  `is_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `nest_left` int DEFAULT NULL,
  `nest_right` int DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `seat_layout` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dining_tables_dining_area_id_index` (`dining_area_id`),
  KEY `dining_tables_dining_section_id_index` (`dining_section_id`),
  KEY `dining_tables_parent_id_index` (`parent_id`),
  KEY `idx_dining_tables_booked_filter` (`parent_id`,`is_enabled`,`min_capacity`,`max_capacity`,`dining_area_id`,`dining_section_id`),
  KEY `idx_dining_tables_capacity` (`min_capacity`,`max_capacity`),
  KEY `idx_dining_tables_priority` (`id`,`priority`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `dining_tables` WRITE;
/*!40000 ALTER TABLE `dining_tables` DISABLE KEYS */;
INSERT INTO `dining_tables` VALUES (1,1,NULL,NULL,'Table 1','rectangle',4,10,0,0,1,1,2,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(2,1,NULL,NULL,'Table 2','rectangle',4,8,0,0,1,3,4,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(3,1,NULL,NULL,'Table 3','rectangle',2,12,0,0,1,5,6,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(4,1,NULL,NULL,'Table 4','rectangle',3,7,0,0,1,7,8,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(5,1,NULL,NULL,'Table 5','rectangle',3,11,0,0,1,9,10,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(6,1,NULL,NULL,'Table 6','rectangle',5,9,0,0,1,11,12,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(7,1,NULL,NULL,'Table 7','rectangle',3,7,0,0,1,13,14,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(8,1,NULL,NULL,'Table 8','rectangle',5,9,0,0,1,15,16,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(9,1,NULL,NULL,'Table 9','rectangle',5,8,0,0,1,17,18,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(10,1,NULL,NULL,'Table 10','rectangle',2,6,0,0,1,19,20,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(11,1,NULL,NULL,'Table 11','rectangle',5,8,0,0,1,21,22,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(12,1,NULL,NULL,'Table 12','rectangle',4,8,0,0,1,23,24,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(13,1,NULL,NULL,'Table 13','rectangle',3,6,0,0,1,25,26,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59'),(14,1,NULL,NULL,'Table 14','rectangle',4,11,0,0,1,27,28,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:59');
/*!40000 ALTER TABLE `dining_tables` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `extension_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extension_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `item` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `extension_settings_item_unique` (`item`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `extension_settings` WRITE;
/*!40000 ALTER TABLE `extension_settings` DISABLE KEYS */;
INSERT INTO `extension_settings` VALUES (1,'igniter_review_settings','{\"ratings\": {\"ratings\": [\"Bad\", \"Worse\", \"Good\", \"Average\", \"Excellent\"]}, \"allow_reviews\": \"1\", \"approve_reviews\": \"1\"}');
/*!40000 ALTER TABLE `extension_settings` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `extensions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extensions` (
  `extension_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT '1.0.0',
  PRIMARY KEY (`extension_id`),
  UNIQUE KEY `extensions_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `extensions` WRITE;
/*!40000 ALTER TABLE `extensions` DISABLE KEYS */;
/*!40000 ALTER TABLE `extensions` ENABLE KEYS */;
UNLOCK TABLES;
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

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_api_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_api_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `api_access_tokens_token_unique` (`token`),
  KEY `api_access_tokens_tokenable` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_api_access_tokens` WRITE;
/*!40000 ALTER TABLE `igniter_api_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_api_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_api_resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_api_resources` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `endpoint` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `is_custom` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_api_resources` WRITE;
/*!40000 ALTER TABLE `igniter_api_resources` DISABLE KEYS */;
INSERT INTO `igniter_api_resources` VALUES (1,'Categories','categories','An API resource for categories','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"all\",\"show\":\"all\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(2,'Currencies','currencies','An API resource for currencies','{\"actions\":[\"index\"],\"authorization\":{\"index\":\"all\"}}',0),(3,'Addresses','addresses','An API resource for customer addresses','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"users\",\"show\":\"users\",\"store\":\"users\",\"update\":\"users\",\"destroy\":\"users\"}}',0),(4,'Customers','customers','An API resource for customers','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"users\",\"destroy\":\"admin\"}}',0),(5,'Locations','locations','An API resource for locations','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"all\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(6,'LocationSettings','location_settings','An API resource for location settings','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(7,'Menus','menus','An API resource for menus','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"all\",\"show\":\"all\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(8,'MenuOptions','menu_options','An API resource for Menu options','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(9,'MenuItemOptions','menu_item_options','An API resource for Menu item options','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(10,'Orders','orders','An API resource for orders','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"users\",\"show\":\"users\",\"store\":\"users\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(11,'Reservations','reservations','An API resource for reservations','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"users\",\"show\":\"users\",\"store\":\"users\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(12,'Reviews','reviews','An API resource for reviews','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"users\",\"show\":\"users\",\"store\":\"users\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(13,'Tables','tables','An API resource for dining tables','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(14,'Status','status','An API resource for status','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(15,'Staff','users','An API resource for staff','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"admin\",\"show\":\"admin\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0),(16,'Coupons','coupons','An API resource for coupons','{\"actions\":[\"index\",\"show\",\"store\",\"update\",\"destroy\"],\"authorization\":{\"index\":\"all\",\"show\":\"all\",\"store\":\"admin\",\"update\":\"admin\",\"destroy\":\"admin\"}}',0);
/*!40000 ALTER TABLE `igniter_api_resources` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_automation_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_automation_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `automation_rule_id` bigint unsigned DEFAULT NULL,
  `rule_action_id` bigint unsigned DEFAULT NULL,
  `is_success` tinyint(1) NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `params` text COLLATE utf8mb4_unicode_ci,
  `exception` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_automation_logs` WRITE;
/*!40000 ALTER TABLE `igniter_automation_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_automation_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_automation_rule_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_automation_rule_actions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `automation_rule_id` bigint unsigned DEFAULT NULL,
  `class_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `igniter_actions_automation_rule_id_foreign` (`automation_rule_id`),
  CONSTRAINT `igniter_actions_automation_rule_id_foreign` FOREIGN KEY (`automation_rule_id`) REFERENCES `igniter_automation_rules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_automation_rule_actions` WRITE;
/*!40000 ALTER TABLE `igniter_automation_rule_actions` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_automation_rule_actions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_automation_rule_conditions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_automation_rule_conditions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `automation_rule_id` bigint unsigned DEFAULT NULL,
  `class_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `igniter_conditions_automation_rule_id_foreign` (`automation_rule_id`),
  CONSTRAINT `igniter_conditions_automation_rule_id_foreign` FOREIGN KEY (`automation_rule_id`) REFERENCES `igniter_automation_rules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_automation_rule_conditions` WRITE;
/*!40000 ALTER TABLE `igniter_automation_rule_conditions` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_automation_rule_conditions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_automation_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_automation_rules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_class` text COLLATE utf8mb4_unicode_ci,
  `config_data` text COLLATE utf8mb4_unicode_ci,
  `is_custom` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_automation_rules` WRITE;
/*!40000 ALTER TABLE `igniter_automation_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_automation_rules` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_cart_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_cart_cart` (
  `identifier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `instance` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`identifier`,`instance`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_cart_cart` WRITE;
/*!40000 ALTER TABLE `igniter_cart_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_cart_cart` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupon_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupon_categories` (
  `coupon_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  UNIQUE KEY `coupon_category_unique` (`coupon_id`,`category_id`),
  KEY `coupon_id_index` (`coupon_id`),
  KEY `category_id_index` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupon_categories` WRITE;
/*!40000 ALTER TABLE `igniter_coupon_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_coupon_categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupon_customer_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupon_customer_groups` (
  `coupon_id` bigint unsigned NOT NULL,
  `customer_group_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupon_customer_groups` WRITE;
/*!40000 ALTER TABLE `igniter_coupon_customer_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_coupon_customer_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupon_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupon_customers` (
  `coupon_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupon_customers` WRITE;
/*!40000 ALTER TABLE `igniter_coupon_customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_coupon_customers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupon_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupon_menus` (
  `coupon_id` int unsigned NOT NULL,
  `menu_id` int unsigned NOT NULL,
  UNIQUE KEY `coupon_menu_unique` (`coupon_id`,`menu_id`),
  KEY `coupon_id_index` (`coupon_id`),
  KEY `menu_id_index` (`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupon_menus` WRITE;
/*!40000 ALTER TABLE `igniter_coupon_menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_coupon_menus` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupons` (
  `coupon_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` decimal(15,4) DEFAULT NULL,
  `min_total` decimal(15,4) DEFAULT NULL,
  `redemptions` int NOT NULL DEFAULT '0',
  `customer_redemptions` int NOT NULL DEFAULT '0',
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `validity` char(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fixed_date` date DEFAULT NULL,
  `fixed_from_time` time DEFAULT NULL,
  `fixed_to_time` time DEFAULT NULL,
  `period_start_date` date DEFAULT NULL,
  `period_end_date` date DEFAULT NULL,
  `recurring_every` varchar(35) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recurring_from_time` time DEFAULT NULL,
  `recurring_to_time` time DEFAULT NULL,
  `order_restriction` text COLLATE utf8mb4_unicode_ci,
  `apply_coupon_on` enum('whole_cart','menu_items','delivery_fee') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'whole_cart',
  `min_menu_quantity` int NOT NULL DEFAULT '0',
  `auto_apply` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`coupon_id`),
  UNIQUE KEY `code` (`code`),
  UNIQUE KEY `igniter_coupons_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupons` WRITE;
/*!40000 ALTER TABLE `igniter_coupons` DISABLE KEYS */;
INSERT INTO `igniter_coupons` VALUES (1,'Half Sundays','2222','F',100.0000,500.0000,0,0,NULL,1,'2026-08-02 17:00:00','forever',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'whole_cart',0,0,'2026-08-02 17:00:00'),(2,'Half Tuesdays','3333','P',30.0000,1000.0000,0,0,NULL,1,'2026-08-02 17:00:00','forever',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'whole_cart',0,0,'2026-08-02 17:00:00'),(3,'Full Mondays','MTo6TuTg','P',50.0000,0.0000,0,1,NULL,1,'2026-08-02 17:00:00','forever',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'whole_cart',0,0,'2026-08-02 17:00:00'),(4,'Full Tuesdays','4444','F',500.0000,5000.0000,0,0,NULL,1,'2026-08-02 17:00:00','forever',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'whole_cart',0,0,'2026-08-02 17:00:00');
/*!40000 ALTER TABLE `igniter_coupons` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_coupons_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_coupons_history` (
  `coupon_history_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `code` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `min_total` decimal(15,4) DEFAULT NULL,
  `amount` decimal(15,4) DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `status` tinyint(1) NOT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`coupon_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_coupons_history` WRITE;
/*!40000 ALTER TABLE `igniter_coupons_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_coupons_history` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_frontend_banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_frontend_banners` (
  `banner_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` char(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `click_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `language_id` bigint unsigned DEFAULT NULL,
  `alt_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_code` text COLLATE utf8mb4_unicode_ci,
  `custom_code` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`banner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_frontend_banners` WRITE;
/*!40000 ALTER TABLE `igniter_frontend_banners` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_frontend_banners` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_frontend_sliders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_frontend_sliders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `igniter_frontend_sliders_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_frontend_sliders` WRITE;
/*!40000 ALTER TABLE `igniter_frontend_sliders` DISABLE KEYS */;
INSERT INTO `igniter_frontend_sliders` VALUES (1,'Homepage slider','home-slider',NULL,'2026-08-03 09:09:56','2026-08-03 09:09:56');
/*!40000 ALTER TABLE `igniter_frontend_sliders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_frontend_subscribers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_frontend_subscribers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statistics` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_frontend_subscribers` WRITE;
/*!40000 ALTER TABLE `igniter_frontend_subscribers` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_frontend_subscribers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_pages_menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_pages_menu_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` int unsigned NOT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `config` text COLLATE utf8mb4_unicode_ci,
  `nest_left` int DEFAULT NULL,
  `nest_right` int DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `igniter_pages_menu_items_menu_id_index` (`menu_id`),
  KEY `igniter_pages_menu_items_parent_id_index` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_pages_menu_items` WRITE;
/*!40000 ALTER TABLE `igniter_pages_menu_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_pages_menu_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_pages_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_pages_menus` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `theme_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `igniter_pages_menus_theme_code_index` (`theme_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_pages_menus` WRITE;
/*!40000 ALTER TABLE `igniter_pages_menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_pages_menus` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_reviews` (
  `review_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint unsigned DEFAULT NULL,
  `reviewable_id` bigint unsigned DEFAULT NULL,
  `reviewable_type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `quality` int NOT NULL,
  `delivery` int NOT NULL,
  `service` int NOT NULL,
  `review_text` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL,
  `review_status` tinyint(1) NOT NULL,
  `updated_at` timestamp NOT NULL,
  PRIMARY KEY (`review_id`),
  KEY `reviews_sale_id_type_index` (`review_id`,`reviewable_type`,`reviewable_id`),
  KEY `idx_igniter_reviews_location_status` (`location_id`,`review_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_reviews` WRITE;
/*!40000 ALTER TABLE `igniter_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_reviews` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `igniter_socialite_providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `igniter_socialite_providers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `provider_token_index` (`provider`,`token`),
  KEY `igniter_socialite_providers_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `igniter_socialite_providers` WRITE;
/*!40000 ALTER TABLE `igniter_socialite_providers` DISABLE KEYS */;
/*!40000 ALTER TABLE `igniter_socialite_providers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ingredientables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredientables` (
  `ingredient_id` int unsigned NOT NULL,
  `ingredientable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ingredientable_id` bigint unsigned NOT NULL,
  UNIQUE KEY `ingredientable_unique` (`ingredient_id`,`ingredientable_id`,`ingredientable_type`),
  KEY `allergenable_index` (`ingredientable_type`,`ingredientable_id`),
  KEY `allergenables_allergen_id_index` (`ingredient_id`),
  KEY `idx_type_id_ingredient` (`ingredientable_type`,`ingredientable_id`,`ingredient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ingredientables` WRITE;
/*!40000 ALTER TABLE `ingredientables` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingredientables` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `ingredient_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_allergen` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ingredient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `language_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language_translations` (
  `translation_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `locale` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `namespace` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '*',
  `group` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `unstable` tinyint(1) NOT NULL DEFAULT '0',
  `locked` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`translation_id`),
  UNIQUE KEY `item_unique` (`locale`,`namespace`,`group`,`item`),
  KEY `language_translations_group_index` (`group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `language_translations` WRITE;
/*!40000 ALTER TABLE `language_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `language_translations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `language_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idiom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `can_delete` tinyint(1) NOT NULL,
  `original_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `version` json DEFAULT NULL,
  PRIMARY KEY (`language_id`),
  KEY `idx_languages_status_default` (`status`,`is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES (1,'en','English',NULL,'english',1,0,NULL,'2026-08-03 09:09:51','2026-08-03 09:09:51',1,NULL);
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `location_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_areas` (
  `area_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `boundaries` json NOT NULL,
  `conditions` json NOT NULL,
  `color` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `priority` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`area_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `location_areas` WRITE;
/*!40000 ALTER TABLE `location_areas` DISABLE KEYS */;
/*!40000 ALTER TABLE `location_areas` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `location_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `item` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `location_options_location_id_item_unique` (`location_id`,`item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `location_options` WRITE;
/*!40000 ALTER TABLE `location_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `location_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `location_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `item` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `location_settings_location_id_item_unique` (`location_id`,`item`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `location_settings` WRITE;
/*!40000 ALTER TABLE `location_settings` DISABLE KEYS */;
INSERT INTO `location_settings` VALUES (1,1,'booking','[]');
/*!40000 ALTER TABLE `location_settings` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `locationables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locationables` (
  `location_id` int NOT NULL,
  `locationable_id` int NOT NULL,
  `locationable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci,
  KEY `idx_locationables_lookup` (`locationable_type`,`locationable_id`,`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `locationables` WRITE;
/*!40000 ALTER TABLE `locationables` DISABLE KEYS */;
INSERT INTO `locationables` VALUES (1,1,'tables',NULL),(1,2,'tables',NULL),(1,3,'tables',NULL),(1,4,'tables',NULL),(1,5,'tables',NULL),(1,6,'tables',NULL),(1,7,'tables',NULL),(1,8,'tables',NULL),(1,9,'tables',NULL),(1,10,'tables',NULL),(1,11,'tables',NULL),(1,12,'tables',NULL),(1,13,'tables',NULL),(1,14,'tables',NULL);
/*!40000 ALTER TABLE `locationables` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `location_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_email` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `location_address_1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_address_2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_state` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_postcode` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_country_id` int DEFAULT NULL,
  `location_telephone` text COLLATE utf8mb4_unicode_ci,
  `location_lat` decimal(10,6) DEFAULT NULL,
  `location_lng` decimal(10,6) DEFAULT NULL,
  `location_radius` int DEFAULT NULL,
  `location_status` tinyint(1) DEFAULT NULL,
  `permalink_slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_auto_lat_lng` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`location_id`),
  KEY `idx_locations_name` (`location_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,'Default','admin@domain.tld',NULL,'Broad Ln',NULL,'Coventry',NULL,NULL,222,'8765456789',52.415884,-1.603648,NULL,1,'default',1,'2026-08-03 09:09:51','2026-08-03 09:09:51',0);
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `mail_layouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mail_layouts` (
  `layout_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `language_id` int NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `status` tinyint(1) NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `layout` text COLLATE utf8mb4_unicode_ci,
  `plain_layout` text COLLATE utf8mb4_unicode_ci,
  `layout_css` text COLLATE utf8mb4_unicode_ci,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`layout_id`),
  UNIQUE KEY `mail_layouts_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mail_layouts` WRITE;
/*!40000 ALTER TABLE `mail_layouts` DISABLE KEYS */;
/*!40000 ALTER TABLE `mail_layouts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `mail_partials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mail_partials` (
  `partial_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `html` text COLLATE utf8mb4_unicode_ci,
  `text` text COLLATE utf8mb4_unicode_ci,
  `is_custom` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`partial_id`),
  UNIQUE KEY `mail_partials_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mail_partials` WRITE;
/*!40000 ALTER TABLE `mail_partials` DISABLE KEYS */;
/*!40000 ALTER TABLE `mail_partials` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `mail_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mail_templates` (
  `template_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `layout_id` bigint unsigned DEFAULT NULL,
  `code` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_custom` tinyint(1) DEFAULT NULL,
  `plain_body` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`template_id`),
  UNIQUE KEY `mail_templates_data_template_id_code_unique` (`layout_id`,`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mail_templates` WRITE;
/*!40000 ALTER TABLE `mail_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `mail_templates` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `mealtimes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mealtimes` (
  `mealtime_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `mealtime_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL DEFAULT '00:00:00',
  `end_time` time NOT NULL DEFAULT '23:59:59',
  `mealtime_status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `validity` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'daily',
  `start_at` datetime DEFAULT NULL,
  `end_at` datetime DEFAULT NULL,
  `recurring_every` json DEFAULT NULL,
  `recurring_from` time DEFAULT NULL,
  `recurring_to` time DEFAULT NULL,
  PRIMARY KEY (`mealtime_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mealtimes` WRITE;
/*!40000 ALTER TABLE `mealtimes` DISABLE KEYS */;
INSERT INTO `mealtimes` VALUES (1,'Breakfast','07:00:00','10:00:00',1,'2026-08-03 09:09:52','2026-08-03 09:09:52','daily',NULL,NULL,NULL,NULL,NULL),(2,'Lunch','12:00:00','14:30:00',1,'2026-08-03 09:09:52','2026-08-03 09:09:52','daily',NULL,NULL,NULL,NULL,NULL),(3,'Dinner','18:00:00','20:00:00',1,'2026-08-03 09:09:52','2026-08-03 09:09:52','daily',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `mealtimes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `media_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_attachments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` int unsigned NOT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_id` bigint unsigned DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT '1',
  `custom_properties` text COLLATE utf8mb4_unicode_ci,
  `priority` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_attachments_attachment` (`attachment_type`,`attachment_id`),
  KEY `media_attachments_tag_index` (`tag`),
  KEY `idx_media_attachments_type_id_priority` (`attachment_type`,`attachment_id`,`priority`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `media_attachments` WRITE;
/*!40000 ALTER TABLE `media_attachments` DISABLE KEYS */;
INSERT INTO `media_attachments` VALUES (1,'public','6a705ae432ccd920056008.jpg','slide.jpg','image/jpeg',748127,'images','sliders',1,1,'[]',1,'2026-08-03 09:09:56','2026-08-03 09:09:56');
/*!40000 ALTER TABLE `media_attachments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_categories` (
  `menu_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  UNIQUE KEY `menu_categories_menu_id_category_id_unique` (`menu_id`,`category_id`),
  KEY `menu_categories_menu_id_index` (`menu_id`),
  KEY `menu_categories_category_id_index` (`category_id`),
  KEY `idx_menu_categories_category_menu` (`category_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_categories` WRITE;
/*!40000 ALTER TABLE `menu_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_item_option_linked_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_item_option_linked_values` (
  `menu_option_id` int unsigned NOT NULL,
  `menu_item_option_value_id` int unsigned NOT NULL,
  PRIMARY KEY (`menu_option_id`,`menu_item_option_value_id`),
  KEY `menu_item_option_linked_values_value_id_index` (`menu_item_option_value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_item_option_linked_values` WRITE;
/*!40000 ALTER TABLE `menu_item_option_linked_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_item_option_linked_values` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_item_option_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_item_option_values` (
  `menu_option_value_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_option_id` int NOT NULL,
  `option_value_id` int NOT NULL,
  `override_price` decimal(15,4) DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `is_default` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `free_quantity` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`menu_option_value_id`),
  KEY `idx_menu_item_option_values_menu_option` (`menu_option_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_item_option_values` WRITE;
/*!40000 ALTER TABLE `menu_item_option_values` DISABLE KEYS */;
INSERT INTO `menu_item_option_values` VALUES (1,1,9,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(2,1,10,0.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(3,2,7,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(4,2,8,5.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(5,3,4,4.9500,4,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(6,3,5,4.9500,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(7,3,6,6.9500,3,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(8,4,7,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(9,4,8,5.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(10,5,4,4.9500,4,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(11,5,5,4.9500,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(12,5,6,6.9500,3,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(13,6,7,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(14,6,8,5.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(15,7,7,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(16,7,8,5.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(17,8,4,4.9500,4,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(18,8,5,4.9500,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(19,8,6,6.9500,3,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(20,9,9,0.0000,1,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(21,9,10,0.0000,2,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52',0);
/*!40000 ALTER TABLE `menu_item_option_values` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_item_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_item_options` (
  `menu_option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT '0',
  `priority` int NOT NULL DEFAULT '0',
  `min_selected` int NOT NULL DEFAULT '0',
  `max_selected` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `free_quantity` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`menu_option_id`),
  KEY `idx_menu_item_options_menu` (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_item_options` WRITE;
/*!40000 ALTER TABLE `menu_item_options` DISABLE KEYS */;
INSERT INTO `menu_item_options` VALUES (1,4,1,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(2,3,2,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(3,2,3,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(4,3,3,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(5,2,4,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(6,3,4,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(7,3,5,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(8,2,10,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0),(9,4,10,0,0,0,0,'2026-08-03 09:09:52','2026-08-03 09:09:52',0);
/*!40000 ALTER TABLE `menu_item_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_mealtimes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_mealtimes` (
  `menu_id` int unsigned NOT NULL,
  `mealtime_id` int unsigned NOT NULL,
  UNIQUE KEY `menu_mealtimes_menu_id_mealtime_id_unique` (`menu_id`,`mealtime_id`),
  KEY `menu_mealtimes_menu_id_index` (`menu_id`),
  KEY `menu_mealtimes_mealtime_id_index` (`mealtime_id`),
  KEY `idx_menu_mealtimes_menu_mealtime` (`menu_id`,`mealtime_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_mealtimes` WRITE;
/*!40000 ALTER TABLE `menu_mealtimes` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_mealtimes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_option_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_option_values` (
  `option_value_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(15,4) DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`option_value_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_option_values` WRITE;
/*!40000 ALTER TABLE `menu_option_values` DISABLE KEYS */;
INSERT INTO `menu_option_values` VALUES (1,1,'Peperoni',1.9900,2),(2,1,'Jalapenos',3.9900,1),(3,1,'Sweetcorn',1.9900,3),(4,2,'Meat',4.9500,4),(5,2,'Fish',4.9500,2),(6,2,'Beef',6.9500,3),(7,3,'Small',0.0000,1),(8,3,'Large',5.0000,2),(9,4,'Coke',0.0000,1),(10,4,'Diet Coke',0.0000,2);
/*!40000 ALTER TABLE `menu_option_values` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_options` (
  `option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`option_id`),
  KEY `idx_menu_options_option` (`option_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_options` WRITE;
/*!40000 ALTER TABLE `menu_options` DISABLE KEYS */;
INSERT INTO `menu_options` VALUES (1,'Toppings','checkbox',0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Sides','select',0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Size','radio',0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Drinks','quantity',0,'2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `menu_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `menu_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `menu_description` text COLLATE utf8mb4_unicode_ci,
  `menu_price` decimal(15,4) NOT NULL,
  `minimum_qty` int NOT NULL DEFAULT '0',
  `menu_status` tinyint(1) NOT NULL,
  `menu_priority` int NOT NULL DEFAULT '0',
  `order_restriction` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`menu_id`),
  KEY `idx_menus_status` (`menu_status`),
  KEY `idx_menus_status_priority` (`menu_status`,`menu_priority`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,'Puff-Puff','Traditional Nigerian donut ball, rolled in sugar',4.9900,3,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'SCOTCH EGG','Boiled egg wrapped in a ground meat mixture, coated in breadcrumbs, and deep-fried.',2.0000,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'ATA RICE','Small pieces of beef, goat, stipe, and tendon sautéed in crushed green Jamaican pepper.',12.0000,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'RICE AND DODO','(plantains) w/chicken, fish, beef or goat',11.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(5,'Special Shrimp Deluxe','Fresh shrimp sautéed in blended mixture of tomatoes, onion, peppers over choice of rice',12.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(6,'Whole catfish with rice and vegetables','Whole catfish slow cooked in tomatoes, pepper and onion sauce with seasoning to taste',13.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(7,'African Salad','With baked beans, egg, tuna, onion, tomatoes , green peas and carrot with your choice of dressing.',8.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(8,'Seafood Salad','With shrimp, egg and imitation crab meat',5.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(9,'EBA','Grated cassava',11.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(10,'AMALA','Yam flour',11.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(11,'YAM PORRIDGE','in tomatoes sauce',9.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(12,'Boiled Plantain','w/spinach soup',9.9900,1,1,0,NULL,'2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menus_specials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus_specials` (
  `special_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` int NOT NULL DEFAULT '0',
  `start_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `end_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `special_price` decimal(15,4) DEFAULT NULL,
  `special_status` tinyint(1) NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recurring_every` text COLLATE utf8mb4_unicode_ci,
  `recurring_from` time DEFAULT NULL,
  `recurring_to` time DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`special_id`),
  UNIQUE KEY `menus_specials_special_id_menu_id_unique` (`special_id`,`menu_id`),
  KEY `idx_menus_specials_menu_special` (`menu_id`,`special_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menus_specials` WRITE;
/*!40000 ALTER TABLE `menus_specials` DISABLE KEYS */;
/*!40000 ALTER TABLE `menus_specials` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=167 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_resets_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2019_12_14_000001_create_personal_access_tokens_table',1),(5,'igniter.system::2015_03_25_000001_create_tables',2),(6,'igniter.system::2016_11_29_000300_optimize_tables_columns',2),(7,'igniter.system::2017_04_13_000300_modify_columns_on_users_and_customers_tables',2),(8,'igniter.system::2017_05_08_000300_add_columns',2),(9,'igniter.system::2017_06_11_000300_create_payments_and_payment_logs_table',2),(10,'igniter.system::2017_08_23_000300_create_themes_table',2),(11,'igniter.system::2018_01_23_000300_create_language_translations_table',2),(12,'igniter.system::2018_03_30_000300_create_extension_settings_table',2),(13,'igniter.system::2018_06_12_000300_rename_model_class_names_to_morph_map_custom_names',2),(14,'igniter.system::2018_10_19_000300_create_media_attachments_table',2),(15,'igniter.system::2019_04_16_000300_nullify_customer_id_on_addresses_table',2),(16,'igniter.system::2019_07_01_000300_delete_unused_columns_from_activities_table',2),(17,'igniter.system::2019_07_22_000300_add_user_type_column_to_activities_table',2),(18,'igniter.system::2019_07_30_000300_create_mail_partials_table',2),(19,'igniter.system::2020_02_05_000300_delete_stale_unused_table',2),(20,'igniter.system::2020_04_16_000300_drop_stale_unused_columns',2),(21,'igniter.system::2020_05_24_000300_create_request_logs_table',2),(22,'igniter.system::2021_09_06_010000_add_timestamps_to_tables',2),(23,'igniter.system::2021_10_22_010000_make_primary_key_bigint_all_tables',2),(24,'igniter.system::2022_04_20_000300_add_version_column_to_languages_table',2),(25,'igniter.system::2022_05_14_000300_update_class_view_lang_namespaces',2),(26,'igniter.system::2022_06_30_010000_drop_foreign_key_constraints_on_all_tables',2),(27,'igniter.system::2023_02_24_000300_drop_activities_table',2),(28,'igniter.system::2023_03_05_123125_create_notifications_table',2),(29,'igniter.system::2023_04_23_000300_reduce_column_key_size_language_translations_table',2),(30,'igniter.system::2023_04_24_000300_nullable_layout_id_column_mail_layouts_table',2),(31,'igniter.system::2023_05_20_000300_add_is_default_column_locations_countries_currencies_customer_groups_languages_tables',2),(32,'igniter.system::2025_03_29_164243_remove_deprecated_code_from_mail_layouts',2),(33,'igniter.system::2025_05_04_000300_increase_version_column_length_languages_table',2),(34,'igniter.system::2025_05_11_000300_fix_renamed_mail_templates_table',2),(35,'igniter.system::2025_11_15_165912_add_indexes',2),(36,'igniter.admin::2017_08_25_000300_create_location_areas_table',3),(37,'igniter.admin::2017_08_25_000300_create_menu_categories_table',3),(38,'igniter.admin::2018_01_19_000300_add_hash_columns_on_orders_reservations_table',3),(39,'igniter.admin::2018_04_06_000300_drop_unique_on_order_totals_table',3),(40,'igniter.admin::2018_04_12_000300_modify_columns_on_orders_reservations_table',3),(41,'igniter.admin::2018_05_21_000300_drop_redundant_columns_on_kitchen_tables',3),(42,'igniter.admin::2018_05_29_000300_add_columns_on_location_areas_table',3),(43,'igniter.admin::2018_06_12_000300_create_locationables_table',3),(44,'igniter.admin::2018_07_04_000300_create_user_preferences_table',3),(45,'igniter.admin::2018_10_09_000300_auto_increment_on_order_totals_table',3),(46,'igniter.admin::2019_04_09_000300_auto_increment_on_user_preferences_table',3),(47,'igniter.admin::2019_07_02_000300_add_columns_on_menu_specials_table',3),(48,'igniter.admin::2019_07_16_000300_create_reservation_tables_table',3),(49,'igniter.admin::2019_07_21_000300_change_sort_value_ratings_to_config_on_settings_table',3),(50,'igniter.admin::2019_11_08_000300_add_selected_columns_to_menu_options_table',3),(51,'igniter.admin::2020_02_18_000400_create_staffs_groups_and_locations_table',3),(52,'igniter.admin::2020_02_21_000400_create_staff_roles_table',3),(53,'igniter.admin::2020_02_22_000300_remove_add_columns_on_staff_staff_groups_table',3),(54,'igniter.admin::2020_02_25_000300_create_assignable_logs_table',3),(55,'igniter.admin::2020_03_18_000300_add_quantity_column_to_order_menu_options_table',3),(56,'igniter.admin::2020_04_05_000300_create_payment_profiles_table',3),(57,'igniter.admin::2020_04_16_000300_drop_stale_unused_columns',3),(58,'igniter.admin::2020_05_31_000300_drop_more_unused_columns',3),(59,'igniter.admin::2020_06_11_000300_create_menu_mealtimes_table',3),(60,'igniter.admin::2020_08_16_000300_modify_columns_on_tables_reservations_table',3),(61,'igniter.admin::2020_08_18_000300_create_allergens_table',3),(62,'igniter.admin::2020_09_28_000300_add_refund_columns_to_payment_logs_table',3),(63,'igniter.admin::2020_12_13_000300_merge_staffs_locations_into_locationables_table',3),(64,'igniter.admin::2020_12_22_000300_add_priority_column_to_location_areas_table',3),(65,'igniter.admin::2021_01_04_000300_add_update_related_column_to_menu_options_table',3),(66,'igniter.admin::2021_01_04_010000_add_order_time_is_asap_on_orders_table',3),(67,'igniter.admin::2021_04_23_010000_remove_unused_columns',3),(68,'igniter.admin::2021_05_26_010000_alter_order_type_columns',3),(69,'igniter.admin::2021_05_29_010000_add_is_summable_on_order_totals_table',3),(70,'igniter.admin::2021_07_20_010000_add_columns_default_value',3),(71,'igniter.admin::2021_09_03_010000_make_serialize_columns_json',3),(72,'igniter.admin::2021_09_06_010000_add_timestamps_to_tables',3),(73,'igniter.admin::2021_10_22_010000_make_primary_key_bigint_all_tables',3),(74,'igniter.admin::2021_11_28_000300_create_stocks_table',3),(75,'igniter.admin::2022_02_03_000300_rename_allergens_to_ingredients_table',3),(76,'igniter.admin::2022_02_07_010000_add_low_stock_alerted_on_stocks_table',3),(77,'igniter.admin::2022_02_17_000300_merge_staffs_into_users_table',3),(78,'igniter.admin::2022_04_27_000300_create_location_options_table',3),(79,'igniter.admin::2022_05_10_000300_add_primary_key_to_working_hours_table',3),(80,'igniter.admin::2022_06_10_030300_prefix_users_tables_with_admin_table',3),(81,'igniter.admin::2022_06_30_010000_drop_foreign_key_constraints_on_all_tables',3),(82,'igniter.admin::2022_09_03_000300_make_location_options_fields_unique',3),(83,'igniter.admin::2022_10_26_000300_make_code_field_unique_mail_layouts_partials_table',3),(84,'igniter.admin::2022_11_03_003000_merge_menu_item_options_tables',3),(85,'igniter.admin::2023_01_10_000400_add_delivery_comment_orders_table',3),(86,'igniter.admin::2023_05_22_000400_add_invited_at_activated_at_orders_table',3),(87,'igniter.admin::2023_06_06_000400_update_dashboard_widget_properties_on_user_preferences_table',3),(88,'igniter.admin::2023_07_01_000300_create_location_settings',3),(89,'igniter.admin::2023_07_01_000400_copy_location_options_to_settings',3),(90,'igniter.admin::2025_11_15_165912_add_indexes',3),(91,'igniter.api::2018_10_12_000300_create_resources_table',4),(92,'igniter.api::2020_04_27_000300_update_class_names_api_resources_table',4),(93,'igniter.api::2020_05_18_000300_create_access_tokens_table',4),(94,'igniter.api::2020_11_11_000300_alter_resources_table',4),(95,'igniter.api::2021_11_18_010000_make_primary_key_bigint_all_tables',4),(96,'igniter.api::2023_06_15_010000_drop_controller_resources_table',4),(97,'igniter.automation::2018_10_01_000100_create_all_tables',5),(98,'igniter.automation::2020_11_08_000300_create_task_log_table',5),(99,'igniter.automation::2021_11_18_010000_make_primary_key_bigint_all_tables',5),(100,'igniter.automation::2021_11_18_010300_add_foreign_key_constraints_to_tables',5),(101,'igniter.automation::2022_06_30_010000_drop_foreign_key_constraints',5),(102,'igniter.cart::2017_10_20_000100_create_conditions_settings',6),(103,'igniter.cart::2017_11_20_010000_create_cart_table',6),(104,'igniter.cart::2018_09_20_010000_rename_content_field_on_cart_table',6),(105,'igniter.cart::2025_05_22_010000_make_menu_description_nullable_table',6),(106,'igniter.cart::2025_07_08_010000_add_start_end_date_mealtimes_table',6),(107,'igniter.cart::2025_11_15_165912_add_indexes',6),(108,'igniter.cart::2026_02_27_010000_add_out_of_stock_override_to_stocks_table',6),(109,'igniter.cart::2026_06_20_010000_create_menu_item_option_linked_values_table',6),(110,'igniter.cart::2026_07_11_010000_add_free_quantity_to_menu_tables',6),(111,'igniter.coupons::2020_09_17_000300_create_coupons_table_or_rename',7),(112,'igniter.coupons::2020_09_18_000300_create_coupon_relations_tables',7),(113,'igniter.coupons::2020_10_15_000300_create_cart_restriction',7),(114,'igniter.coupons::2020_11_01_000300_add_auto_apply_field_on_coupons_table',7),(115,'igniter.coupons::2021_02_22_000300_increase_coupon_code_character_limit',7),(116,'igniter.coupons::2021_05_26_010000_alter_order_restriction_column',7),(117,'igniter.coupons::2021_09_06_010000_add_timestamps_to_coupons',7),(118,'igniter.coupons::2021_11_18_010000_make_primary_key_bigint_all_tables',7),(119,'igniter.coupons::2021_11_18_010300_add_foreign_key_constraints_to_tables',7),(120,'igniter.coupons::2022_06_30_010000_drop_foreign_key_constraints',7),(121,'igniter.coupons::2023_06_03_010000_set_nullable_columns',7),(122,'igniter.coupons::2023_09_28_010000_create_coupon_customer_groups_tables',7),(123,'igniter.coupons::2023_10_19_010000_change_is_limited_to_cart_item_to_apply_coupon_on_enum',7),(124,'igniter.coupons::2025_11_21_010000_add_min_menu_quantity',7),(125,'igniter.frontend::2018_01_28_000300_create_subscribers_table',8),(126,'igniter.frontend::2018_06_28_000300_create_banners_table',8),(127,'igniter.frontend::2019_11_02_000300_create_sliders_table',8),(128,'igniter.frontend::2021_10_20_000300_rename_banners_table',8),(129,'igniter.frontend::2021_11_18_010000_make_primary_key_bigint_all_tables',8),(130,'igniter.frontend::2021_11_18_010300_add_foreign_key_constraints_to_tables',8),(131,'igniter.frontend::2022_06_30_010000_drop_foreign_key_constraints',8),(132,'igniter.frontend::2024_02_28_010000_add_code_banners_table',8),(133,'igniter.local::2020_09_17_000300_create_reviews_table_or_rename',9),(134,'igniter.local::2020_12_10_000300_update_reviews_table',9),(135,'igniter.local::2021_01_02_000300_add_last_location_area_customers_table',9),(136,'igniter.local::2021_09_06_010000_add_timestamps_to_reviews',9),(137,'igniter.local::2021_11_18_010000_make_primary_key_bigint_all_tables',9),(138,'igniter.local::2024_06_04_010000_rename_sale_type_sale_id_reviews',9),(139,'igniter.local::2025_11_15_165912_add_indexes',9),(140,'igniter.pages::2018_06_28_000300_create_pages_table',10),(141,'igniter.pages::2019_11_28_000300_create_menus_table',10),(142,'igniter.pages::2019_11_28_000400_alter_columns_on_pages_table',10),(143,'igniter.pages::2021_03_31_000300_seed_menus_table',10),(144,'igniter.pages::2021_09_06_010000_add_timestamps_to_pages',10),(145,'igniter.pages::2021_10_20_010000_add_foreign_key_constraints_to_tables',10),(146,'igniter.pages::2022_09_16_010000_change_page_content_to_medium_text',10),(147,'igniter.pages::2023_01_28_010000_make_page_id_incremental',10),(148,'igniter.payregister::2021_05_08_000300_seed_default_payment_gateways',11),(149,'igniter.reservation::2022_09_15_000300_create_dining_areas_sections_tables_add_columns_table',12),(150,'igniter.reservation::2023_07_01_000500_copy_location_options_to_settings',12),(151,'igniter.reservation::2025_03_29_164012_remove_table_id_foreign_key',12),(152,'igniter.reservation::2025_04_03_164012_make_telephone_on_reservations_nullable',12),(153,'igniter.reservation::2025_05_15_164012_make_telephone_on_reservations_string',12),(154,'igniter.reservation::2025_08_30_164012_make_status_id_on_reservations_integer',12),(155,'igniter.reservation::2025_10_03_000000_add_indexes_to_dining_tables_and_areas',12),(156,'igniter.socialite::2018_10_11_211028_create_socialite_providers_table',13),(157,'igniter.socialite::2022_02_04_211028_add_user_type_column_socialite_providers_table',13),(158,'igniter.socialite::2022_06_14_211028_increase_string_length',13),(159,'igniter.user::2024_05_30_000400_add_user_id_assignable_logs',14),(160,'igniter.user::2025_04_04_000400_make_password_nullable_on_admin_users_customers',14),(161,'igniter.user::2025_06_01_000400_add_telephone_column_on_users',14),(162,'igniter.user::2025_11_15_165912_add_indexes',14),(163,'2026_08_03_000100_create_tvg_operations_tables',15),(164,'2026_08_03_000200_create_tvg_inventory_tables',15),(165,'2026_08_03_000300_create_tvg_crm_workforce_tables',15),(166,'2026_08_03_000400_create_tvg_finance_integration_tables',15);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable` (`notifiable_type`,`notifiable_id`),
  KEY `idx_notifications_notifiable_read` (`notifiable_type`,`notifiable_id`,`read_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_menu_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_menu_options` (
  `order_option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `order_option_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_option_price` decimal(15,4) DEFAULT NULL,
  `order_menu_id` int NOT NULL,
  `menu_option_id` int NOT NULL,
  `menu_option_value_id` int NOT NULL,
  `quantity` int DEFAULT '1',
  `free_qty` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`order_option_id`),
  KEY `idx_ti_order_menu_options_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_menu_options` WRITE;
/*!40000 ALTER TABLE `order_menu_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_menu_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_menus` (
  `order_menu_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(15,4) DEFAULT NULL,
  `subtotal` decimal(15,4) DEFAULT NULL,
  `option_values` text COLLATE utf8mb4_unicode_ci,
  `comment` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`order_menu_id`),
  KEY `idx_ti_order_menus_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_menus` WRITE;
/*!40000 ALTER TABLE `order_menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_menus` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_totals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_totals` (
  `order_total_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(15,4) NOT NULL,
  `priority` tinyint(1) NOT NULL DEFAULT '0',
  `is_summable` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`order_total_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_totals` WRITE;
/*!40000 ALTER TABLE `order_totals` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_totals` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` int NOT NULL,
  `address_id` int DEFAULT NULL,
  `cart` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_items` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `payment` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `order_time` time NOT NULL,
  `order_date` date NOT NULL,
  `order_total` decimal(15,4) DEFAULT NULL,
  `status_id` int NOT NULL,
  `ip_address` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assignee_id` int DEFAULT NULL,
  `assignee_group_id` int unsigned DEFAULT NULL,
  `invoice_prefix` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_date` datetime DEFAULT NULL,
  `hash` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed` tinyint(1) DEFAULT NULL,
  `status_updated_at` datetime DEFAULT NULL,
  `assignee_updated_at` datetime DEFAULT NULL,
  `order_time_is_asap` tinyint(1) NOT NULL DEFAULT '0',
  `delivery_comment` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`order_id`),
  KEY `orders_hash_index` (`hash`),
  KEY `idx_ti_orders_location_date_status` (`location_id`,`order_date`,`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `page_id` int NOT NULL AUTO_INCREMENT,
  `language_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `status` tinyint(1) NOT NULL,
  `permalink_slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `layout` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` mediumtext COLLATE utf8mb4_unicode_ci,
  `priority` int DEFAULT NULL,
  PRIMARY KEY (`page_id`),
  KEY `pages_language_id_foreign` (`language_id`),
  CONSTRAINT `pages_language_id_foreign` FOREIGN KEY (`language_id`) REFERENCES `languages` (`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,1,'About Us','Lorem ipsum dolor sit amet, consectetur adipiscing elit.','','','2026-08-03 09:09:57','2026-08-03 09:09:57',1,'about-us','static','{\"navigation\":\"0\"}',NULL),(2,1,'Policy','Lorem ipsum dolor sit amet, consectetur adipiscing elit.','','','2026-08-03 09:09:57','2026-08-03 09:09:57',1,'policy','static','{\"navigation\":\"0\"}',NULL),(3,1,'Terms and Conditions','Lorem ipsum dolor sit amet, consectetur adipiscing elit.','','','2026-08-03 09:09:57','2026-08-03 09:09:57',1,'terms-and-conditions','static','{\"navigation\":\"0\"}',NULL);
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payment_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_logs` (
  `payment_log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` text COLLATE utf8mb4_unicode_ci,
  `response` text COLLATE utf8mb4_unicode_ci,
  `is_success` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `payment_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_refundable` tinyint(1) NOT NULL DEFAULT '0',
  `refunded_at` datetime DEFAULT NULL,
  PRIMARY KEY (`payment_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payment_logs` WRITE;
/*!40000 ALTER TABLE `payment_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payment_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_profiles` (
  `payment_profile_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int unsigned DEFAULT NULL,
  `payment_id` int unsigned DEFAULT NULL,
  `card_brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_last4` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_data` text COLLATE utf8mb4_unicode_ci,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`payment_profile_id`),
  KEY `payment_profiles_customer_id_index` (`customer_id`),
  KEY `payment_profiles_payment_id_index` (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payment_profiles` WRITE;
/*!40000 ALTER TABLE `payment_profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_profiles` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `data` json NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `priority` int NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `payments_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'Cash On Delivery','cod','Igniter\\PayRegister\\Payments\\Cod','Pay with cash when you pick up your order or when is delivered','[]',1,1,1,'2026-08-03 09:09:58','2026-08-03 09:09:58'),(2,'PayPal Express','paypalexpress','Igniter\\PayRegister\\Payments\\PaypalExpress','Securely pay using your PayPal account','[]',0,0,2,'2026-08-03 09:09:58','2026-08-03 09:09:58'),(3,'Authorize.Net (AIM)','authorizenetaim','Igniter\\PayRegister\\Payments\\AuthorizeNetAim','Pay with your credit card via Authorize.Net','[]',0,0,3,'2026-08-03 09:09:58','2026-08-03 09:09:58'),(4,'Stripe Payment','stripe','Igniter\\PayRegister\\Payments\\Stripe','Pay with your credit card using Stripe','[]',0,0,4,'2026-08-03 09:09:58','2026-08-03 09:09:58'),(5,'Mollie Payment','mollie','Igniter\\PayRegister\\Payments\\Mollie','Pay with your credit card through Mollie','[]',0,0,5,'2026-08-03 09:09:58','2026-08-03 09:09:58'),(6,'Square Payment','square','Igniter\\PayRegister\\Payments\\Square','Pay with your credit card using Square','[]',0,0,6,'2026-08-03 09:09:58','2026-08-03 09:09:58');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_code` int DEFAULT NULL,
  `referrer` text COLLATE utf8mb4_unicode_ci,
  `count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `request_logs` WRITE;
/*!40000 ALTER TABLE `request_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `reservation_tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_tables` (
  `reservation_id` int unsigned NOT NULL,
  `dining_table_id` bigint unsigned DEFAULT NULL,
  `table_id` int unsigned NOT NULL,
  UNIQUE KEY `reservation_dining_table_unique` (`reservation_id`,`dining_table_id`),
  KEY `reservation_id_index` (`reservation_id`),
  KEY `table_id_index` (`table_id`),
  KEY `idx_reservation_tables_res_table` (`reservation_id`,`dining_table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `reservation_tables` WRITE;
/*!40000 ALTER TABLE `reservation_tables` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_tables` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `reservation_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` int NOT NULL,
  `table_id` int NOT NULL,
  `guest_num` int NOT NULL,
  `occasion_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `reserve_time` time NOT NULL,
  `reserve_date` date NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `assignee_id` int DEFAULT NULL,
  `assignee_group_id` int unsigned DEFAULT NULL,
  `notify` tinyint(1) DEFAULT NULL,
  `ip_address` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_id` bigint unsigned DEFAULT NULL,
  `hash` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `processed` tinyint(1) DEFAULT NULL,
  `status_updated_at` datetime DEFAULT NULL,
  `assignee_updated_at` datetime DEFAULT NULL,
  `reserve_datetime` datetime GENERATED ALWAYS AS (addtime(`reserve_date`,`reserve_time`)) STORED,
  PRIMARY KEY (`reservation_id`),
  KEY `reservations_location_id_table_id_index` (`location_id`,`table_id`),
  KEY `reservations_hash_index` (`hash`),
  KEY `idx_reservations_datetime` (`reserve_datetime`),
  KEY `idx_reservations_time_filter` (`location_id`,`status_id`,`reserve_date`,`reserve_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `setting_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sort` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `serialized` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`setting_id`),
  UNIQUE KEY `settings_sort_item_unique` (`sort`,`item`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'config','site_logo','no_photo.png',NULL),(2,'config','timezone','Europe/London',NULL),(3,'config','detect_language','0',NULL),(4,'prefs','supported_languages','a:1:{i:0;s:2:\"en\";}',NULL),(5,'config','allow_registration','1',NULL),(6,'config','customer_group_id','11',NULL),(7,'config','registration_email','a:1:{i:0;s:8:\"customer\";}',NULL),(8,'config','order_email','a:2:{i:0;s:8:\"customer\";i:1;s:5:\"admin\";}',NULL),(9,'config','reservation_email','a:2:{i:0;s:8:\"customer\";i:1;s:5:\"admin\";}',NULL),(10,'config','maps_api_key','',NULL),(11,'config','distance_unit','mi',NULL),(12,'config','location_order','0',NULL),(13,'config','location_order_email','0',NULL),(14,'config','location_reserve_email','0',NULL),(15,'config','default_order_status','1',NULL),(16,'config','processing_order_status','a:3:{i:0;s:1:\"2\";i:1;s:1:\"3\";i:2;s:1:\"4\";}',NULL),(17,'config','completed_order_status','a:1:{i:0;s:1:\"5\";}',NULL),(18,'config','guest_order','1',NULL),(19,'config','default_reservation_status','8',NULL),(20,'config','confirmed_reservation_status','6',NULL),(21,'config','canceled_order_status','9',NULL),(22,'config','canceled_reservation_status','7',NULL),(23,'config','tax_mode','0',NULL),(24,'config','invoice_prefix','INV-{year}-00',NULL),(25,'config','protocol','log',NULL),(26,'config','smtp_host','smtp.mailgun.org',NULL),(27,'config','smtp_port','587',NULL),(28,'config','smtp_user','',NULL),(29,'config','smtp_pass','',NULL),(30,'config','log_threshold','1',NULL),(31,'config','permalink','1',NULL),(32,'config','maintenance_mode','0',NULL),(33,'config','maintenance_message','Site is under maintenance. Please check back later.',NULL),(34,'config','cache_mode','0',NULL),(35,'config','cache_time','0',NULL),(36,'prefs','default_themes','a:1:{s:4:\"main\";s:4:\"demo\";}',NULL);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_history` (
  `status_history_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `object_id` int NOT NULL,
  `object_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int DEFAULT NULL,
  `status_id` int NOT NULL,
  `notify` tinyint(1) DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  PRIMARY KEY (`status_history_id`),
  KEY `idx_status_history_object_created` (`object_type`,`object_id`,`created_at`),
  KEY `idx_status_history_object_status` (`object_type`,`object_id`,`status_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `status_history` WRITE;
/*!40000 ALTER TABLE `status_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `status_history` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `statuses` (
  `status_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_comment` text COLLATE utf8mb4_unicode_ci,
  `notify_customer` tinyint(1) DEFAULT NULL,
  `status_for` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `statuses` WRITE;
/*!40000 ALTER TABLE `statuses` DISABLE KEYS */;
INSERT INTO `statuses` VALUES (1,'Received','Your order has been received.',1,'order','#686663','2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Pending','Your order is pending',1,'order','#f0ad4e','2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Preparation','Your order is in the kitchen',1,'order','#00c0ef','2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Delivery','Your order will be with you shortly.',0,'order','#00a65a','2026-08-03 09:09:52','2026-08-03 09:09:52'),(5,'Completed','',0,'order','#00a65a','2026-08-03 09:09:52','2026-08-03 09:09:52'),(6,'Confirmed','Your table reservation has been confirmed.',0,'reservation','#00a65a','2026-08-03 09:09:52','2026-08-03 09:09:52'),(7,'Canceled','Your table reservation has been canceled.',0,'reservation','#dd4b39','2026-08-03 09:09:52','2026-08-03 09:09:52'),(8,'Pending','Your table reservation is pending.',1,'reservation','','2026-08-03 09:09:52','2026-08-03 09:09:52'),(9,'Canceled','',0,'order','#ea0b29','2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `statuses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stock_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `stock_history_stock_id_foreign` (`stock_id`),
  KEY `stock_history_order_id_foreign` (`order_id`),
  CONSTRAINT `stock_history_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `stock_history_stock_id_foreign` FOREIGN KEY (`stock_id`) REFERENCES `stocks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stock_history` WRITE;
/*!40000 ALTER TABLE `stock_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_history` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` bigint DEFAULT NULL,
  `low_stock_alert` tinyint(1) NOT NULL DEFAULT '0',
  `low_stock_threshold` int NOT NULL DEFAULT '0',
  `is_tracked` tinyint(1) NOT NULL DEFAULT '0',
  `out_of_stock_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `out_of_stock_until` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `low_stock_alert_sent` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_stocks_type_id` (`stockable_type`,`stockable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `table_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `table_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `min_capacity` int NOT NULL,
  `max_capacity` int NOT NULL,
  `table_status` tinyint(1) NOT NULL,
  `extra_capacity` int NOT NULL DEFAULT '0',
  `is_joinable` tinyint(1) NOT NULL DEFAULT '1',
  `priority` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
INSERT INTO `tables` VALUES (1,'Table 1',4,10,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(2,'Table 2',4,8,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(3,'Table 3',2,12,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(4,'Table 4',3,7,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(5,'Table 5',3,11,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(6,'Table 6',5,9,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(7,'Table 7',3,7,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(8,'Table 8',5,9,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(9,'Table 9',5,8,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(10,'Table 10',2,6,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(11,'Table 11',5,8,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(12,'Table 12',4,8,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(13,'Table 13',3,6,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52'),(14,'Table 14',4,11,1,0,1,0,'2026-08-03 09:09:52','2026-08-03 09:09:52');
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `themes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `themes` (
  `theme_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0.0.1',
  `data` json NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`theme_id`),
  UNIQUE KEY `themes_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `themes` WRITE;
/*!40000 ALTER TABLE `themes` DISABLE KEYS */;
/*!40000 ALTER TABLE `themes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_attendance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_attendance_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `staff_shift_id` bigint unsigned DEFAULT NULL,
  `location_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `terminal_id` bigint unsigned DEFAULT NULL,
  `clocked_in_at` datetime NOT NULL,
  `clocked_out_at` datetime DEFAULT NULL,
  `break_minutes` smallint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `clock_in_method` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `clock_out_method` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adjusted_by_user_id` bigint unsigned DEFAULT NULL,
  `adjustment_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_attendance_records_staff_shift_id_foreign` (`staff_shift_id`),
  KEY `tvg_attendance_records_terminal_id_foreign` (`terminal_id`),
  KEY `tvg_attendance_user_clock_idx` (`user_id`,`clocked_in_at`),
  KEY `tvg_attendance_records_location_id_index` (`location_id`),
  KEY `tvg_attendance_records_user_id_index` (`user_id`),
  KEY `tvg_attendance_records_adjusted_by_user_id_index` (`adjusted_by_user_id`),
  CONSTRAINT `tvg_attendance_records_staff_shift_id_foreign` FOREIGN KEY (`staff_shift_id`) REFERENCES `tvg_staff_shifts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tvg_attendance_records_terminal_id_foreign` FOREIGN KEY (`terminal_id`) REFERENCES `tvg_pos_terminals` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_attendance_records` WRITE;
/*!40000 ALTER TABLE `tvg_attendance_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_attendance_records` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_audit_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `actor_user_id` bigint unsigned DEFAULT NULL,
  `actor_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin_user',
  `terminal_id` bigint unsigned DEFAULT NULL,
  `event_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auditable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auditable_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `occurred_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_audit_logs_public_id_unique` (`public_id`),
  KEY `tvg_auditable_history_idx` (`auditable_type`,`auditable_id`,`occurred_at`),
  KEY `tvg_audit_logs_location_id_index` (`location_id`),
  KEY `tvg_audit_logs_actor_user_id_index` (`actor_user_id`),
  KEY `tvg_audit_logs_terminal_id_index` (`terminal_id`),
  KEY `tvg_audit_logs_event_type_index` (`event_type`),
  KEY `tvg_audit_logs_request_id_index` (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_audit_logs` WRITE;
/*!40000 ALTER TABLE `tvg_audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_bill_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_bill_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` bigint unsigned NOT NULL,
  `order_menu_id` bigint unsigned NOT NULL,
  `menu_id` bigint unsigned DEFAULT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(12,3) NOT NULL,
  `unit_price` decimal(19,4) NOT NULL,
  `discount_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `total_amount` decimal(19,4) NOT NULL,
  `options` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_bill_item_order_menu_uq` (`bill_id`,`order_menu_id`),
  KEY `tvg_bill_items_order_menu_id_index` (`order_menu_id`),
  KEY `tvg_bill_items_menu_id_index` (`menu_id`),
  CONSTRAINT `tvg_bill_items_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `tvg_bills` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_bill_items` WRITE;
/*!40000 ALTER TABLE `tvg_bill_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_bill_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_bill_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_bill_payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bill_id` bigint unsigned NOT NULL,
  `cash_shift_id` bigint unsigned DEFAULT NULL,
  `payment_log_id` bigint unsigned DEFAULT NULL,
  `processed_by_user_id` bigint unsigned NOT NULL,
  `payment_method` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idempotency_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `amount` decimal(19,4) NOT NULL,
  `tendered_amount` decimal(19,4) DEFAULT NULL,
  `change_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `refunded_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_bill_payments_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_bill_payments_idempotency_key_unique` (`idempotency_key`),
  KEY `tvg_bill_payments_cash_shift_id_foreign` (`cash_shift_id`),
  KEY `tvg_bill_payment_status_idx` (`bill_id`,`status`),
  KEY `tvg_bill_payments_payment_log_id_index` (`payment_log_id`),
  KEY `tvg_bill_payments_processed_by_user_id_index` (`processed_by_user_id`),
  KEY `tvg_bill_payments_provider_reference_index` (`provider_reference`),
  CONSTRAINT `tvg_bill_payments_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `tvg_bills` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_bill_payments_cash_shift_id_foreign` FOREIGN KEY (`cash_shift_id`) REFERENCES `tvg_cash_shifts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_bill_payments` WRITE;
/*!40000 ALTER TABLE `tvg_bill_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_bill_payments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_bills` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bill_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `table_session_id` bigint unsigned DEFAULT NULL,
  `original_bill_id` bigint unsigned DEFAULT NULL,
  `merged_into_bill_id` bigint unsigned DEFAULT NULL,
  `opened_by_user_id` bigint unsigned NOT NULL,
  `closed_by_user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `subtotal` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `discount_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `service_charge_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `tip_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `total_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `paid_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `balance_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `opened_at` timestamp NOT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_bills_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_bills_bill_number_unique` (`bill_number`),
  KEY `tvg_bills_table_session_id_foreign` (`table_session_id`),
  KEY `tvg_bill_order_status_idx` (`order_id`,`status`),
  KEY `tvg_bills_location_id_index` (`location_id`),
  KEY `tvg_bills_order_id_index` (`order_id`),
  KEY `tvg_bills_original_bill_id_index` (`original_bill_id`),
  KEY `tvg_bills_merged_into_bill_id_index` (`merged_into_bill_id`),
  KEY `tvg_bills_opened_by_user_id_index` (`opened_by_user_id`),
  KEY `tvg_bills_closed_by_user_id_index` (`closed_by_user_id`),
  CONSTRAINT `tvg_bills_table_session_id_foreign` FOREIGN KEY (`table_session_id`) REFERENCES `tvg_table_sessions` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_bills` WRITE;
/*!40000 ALTER TABLE `tvg_bills` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_bills` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_campaign_recipients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_campaign_recipients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `campaign_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `destination` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `provider_message_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `opened_at` timestamp NULL DEFAULT NULL,
  `clicked_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `failure_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_campaign_customer_uq` (`campaign_id`,`customer_id`),
  KEY `tvg_campaign_recipients_customer_id_index` (`customer_id`),
  KEY `tvg_campaign_recipients_provider_message_id_index` (`provider_message_id`),
  CONSTRAINT `tvg_campaign_recipients_campaign_id_foreign` FOREIGN KEY (`campaign_id`) REFERENCES `tvg_marketing_campaigns` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_campaign_recipients` WRITE;
/*!40000 ALTER TABLE `tvg_campaign_recipients` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_campaign_recipients` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_cash_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_cash_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cash_shift_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `performed_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `movement_type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason_code` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `amount` decimal(19,4) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `occurred_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_cash_movements_public_id_unique` (`public_id`),
  KEY `tvg_cash_movement_shift_idx` (`cash_shift_id`,`occurred_at`),
  KEY `tvg_cash_movements_location_id_index` (`location_id`),
  KEY `tvg_cash_movements_performed_by_user_id_index` (`performed_by_user_id`),
  KEY `tvg_cash_movements_approved_by_user_id_index` (`approved_by_user_id`),
  CONSTRAINT `tvg_cash_movements_cash_shift_id_foreign` FOREIGN KEY (`cash_shift_id`) REFERENCES `tvg_cash_shifts` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_cash_movements` WRITE;
/*!40000 ALTER TABLE `tvg_cash_movements` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_cash_movements` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_cash_shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_cash_shifts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shift_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `terminal_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `opened_by_user_id` bigint unsigned NOT NULL,
  `closed_by_user_id` bigint unsigned DEFAULT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `opening_cash` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_sales` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_in` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_out` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `expected_cash` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `actual_cash` decimal(19,4) DEFAULT NULL,
  `difference_amount` decimal(19,4) DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `opened_at` timestamp NOT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_cash_shifts_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_cash_shifts_shift_number_unique` (`shift_number`),
  KEY `tvg_cash_shifts_terminal_id_foreign` (`terminal_id`),
  KEY `tvg_cash_shift_location_status_idx` (`location_id`,`status`,`opened_at`),
  KEY `tvg_cash_shifts_location_id_index` (`location_id`),
  KEY `tvg_cash_shifts_opened_by_user_id_index` (`opened_by_user_id`),
  KEY `tvg_cash_shifts_closed_by_user_id_index` (`closed_by_user_id`),
  CONSTRAINT `tvg_cash_shifts_terminal_id_foreign` FOREIGN KEY (`terminal_id`) REFERENCES `tvg_pos_terminals` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_cash_shifts` WRITE;
/*!40000 ALTER TABLE `tvg_cash_shifts` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_cash_shifts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_customer_memberships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_customer_memberships` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `tier_id` bigint unsigned NOT NULL,
  `membership_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `points_balance` bigint unsigned NOT NULL DEFAULT '0',
  `lifetime_points` bigint unsigned NOT NULL DEFAULT '0',
  `joined_at` date NOT NULL,
  `expires_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_customer_memberships_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_customer_memberships_customer_id_unique` (`customer_id`),
  UNIQUE KEY `tvg_customer_memberships_membership_number_unique` (`membership_number`),
  KEY `tvg_membership_tier_status_idx` (`tier_id`,`status`),
  CONSTRAINT `tvg_customer_memberships_tier_id_foreign` FOREIGN KEY (`tier_id`) REFERENCES `tvg_membership_tiers` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_customer_memberships` WRITE;
/*!40000 ALTER TABLE `tvg_customer_memberships` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_customer_memberships` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_customer_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_customer_preferences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `preferred_dining_area_id` bigint unsigned DEFAULT NULL,
  `preferred_dining_table_id` bigint unsigned DEFAULT NULL,
  `preferred_seating` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dietary_preferences` json DEFAULT NULL,
  `allergen_ids` json DEFAULT NULL,
  `favorite_menu_ids` json DEFAULT NULL,
  `email_marketing_consent` tinyint(1) NOT NULL DEFAULT '0',
  `sms_marketing_consent` tinyint(1) NOT NULL DEFAULT '0',
  `marketing_consent_at` timestamp NULL DEFAULT NULL,
  `marketing_consent_source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_customer_location_preference_uq` (`customer_id`,`location_id`),
  KEY `tvg_customer_preferences_customer_id_index` (`customer_id`),
  KEY `tvg_customer_preferences_location_id_index` (`location_id`),
  KEY `tvg_customer_preferences_birth_date_index` (`birth_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_customer_preferences` WRITE;
/*!40000 ALTER TABLE `tvg_customer_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_customer_preferences` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_customer_recommendations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_customer_recommendations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `menu_id` bigint unsigned NOT NULL,
  `score` decimal(10,6) NOT NULL,
  `model_version` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reasons` json DEFAULT NULL,
  `generated_at` timestamp NOT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_customer_menu_model_uq` (`customer_id`,`location_id`,`menu_id`,`model_version`),
  KEY `tvg_customer_recommendations_customer_id_index` (`customer_id`),
  KEY `tvg_customer_recommendations_location_id_index` (`location_id`),
  KEY `tvg_customer_recommendations_menu_id_index` (`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_customer_recommendations` WRITE;
/*!40000 ALTER TABLE `tvg_customer_recommendations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_customer_recommendations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_daily_closings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_daily_closings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `closing_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `business_date` date NOT NULL,
  `closed_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `gross_sales` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `discounts` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `refunds` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `taxes` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `service_charges` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `tips` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `net_sales` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_expected` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_actual` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `cash_variance` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `closed_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `summary` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_daily_closing_location_date_uq` (`location_id`,`business_date`),
  UNIQUE KEY `tvg_daily_closings_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_daily_closings_closing_number_unique` (`closing_number`),
  KEY `tvg_daily_closings_location_id_index` (`location_id`),
  KEY `tvg_daily_closings_closed_by_user_id_index` (`closed_by_user_id`),
  KEY `tvg_daily_closings_approved_by_user_id_index` (`approved_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_daily_closings` WRITE;
/*!40000 ALTER TABLE `tvg_daily_closings` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_daily_closings` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_delivery_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_delivery_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `delivery_job_id` bigint unsigned NOT NULL,
  `event_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `payload` json DEFAULT NULL,
  `occurred_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_delivery_event_time_idx` (`delivery_job_id`,`occurred_at`),
  CONSTRAINT `tvg_delivery_events_delivery_job_id_foreign` FOREIGN KEY (`delivery_job_id`) REFERENCES `tvg_delivery_jobs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_delivery_events` WRITE;
/*!40000 ALTER TABLE `tvg_delivery_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_delivery_events` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_delivery_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_delivery_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `delivery_partner_id` bigint unsigned DEFAULT NULL,
  `external_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `driver_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_telephone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_plate` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivery_fee` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `estimated_pickup_at` datetime DEFAULT NULL,
  `picked_up_at` datetime DEFAULT NULL,
  `estimated_delivery_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `current_latitude` decimal(10,7) DEFAULT NULL,
  `current_longitude` decimal(10,7) DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_delivery_jobs_public_id_unique` (`public_id`),
  KEY `tvg_delivery_jobs_delivery_partner_id_foreign` (`delivery_partner_id`),
  KEY `tvg_delivery_location_status_idx` (`location_id`,`status`,`created_at`),
  KEY `tvg_delivery_jobs_location_id_index` (`location_id`),
  KEY `tvg_delivery_jobs_order_id_index` (`order_id`),
  KEY `tvg_delivery_jobs_external_reference_index` (`external_reference`),
  CONSTRAINT `tvg_delivery_jobs_delivery_partner_id_foreign` FOREIGN KEY (`delivery_partner_id`) REFERENCES `tvg_delivery_partners` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_delivery_jobs` WRITE;
/*!40000 ALTER TABLE `tvg_delivery_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_delivery_jobs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_delivery_partners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_delivery_partners` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `adapter_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `settings` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_delivery_partners_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_delivery_partners` WRITE;
/*!40000 ALTER TABLE `tvg_delivery_partners` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_delivery_partners` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_financial_journal_lines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_financial_journal_lines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `journal_id` bigint unsigned NOT NULL,
  `account_code` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `debit_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `credit_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `dimension_type` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dimension_value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_financial_journal_lines_journal_id_foreign` (`journal_id`),
  KEY `tvg_financial_journal_lines_account_code_index` (`account_code`),
  CONSTRAINT `tvg_financial_journal_lines_journal_id_foreign` FOREIGN KEY (`journal_id`) REFERENCES `tvg_financial_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_financial_journal_lines` WRITE;
/*!40000 ALTER TABLE `tvg_financial_journal_lines` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_financial_journal_lines` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_financial_journals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_financial_journals` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `journal_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `business_date` date NOT NULL,
  `source_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_id` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_user_id` bigint unsigned NOT NULL,
  `posted_by_user_id` bigint unsigned DEFAULT NULL,
  `posted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_financial_journals_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_financial_journals_journal_number_unique` (`journal_number`),
  KEY `tvg_financial_journal_source_idx` (`source_type`,`source_id`),
  KEY `tvg_financial_journals_location_id_index` (`location_id`),
  KEY `tvg_financial_journals_business_date_index` (`business_date`),
  KEY `tvg_financial_journals_created_by_user_id_index` (`created_by_user_id`),
  KEY `tvg_financial_journals_posted_by_user_id_index` (`posted_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_financial_journals` WRITE;
/*!40000 ALTER TABLE `tvg_financial_journals` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_financial_journals` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_goods_receipt_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_goods_receipt_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `goods_receipt_id` bigint unsigned NOT NULL,
  `purchase_order_item_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `received_quantity` decimal(19,6) NOT NULL,
  `accepted_quantity` decimal(19,6) NOT NULL,
  `rejected_quantity` decimal(19,6) NOT NULL DEFAULT '0.000000',
  `unit_cost` decimal(19,4) NOT NULL,
  `batch_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_goods_receipt_items_goods_receipt_id_foreign` (`goods_receipt_id`),
  KEY `tvg_goods_receipt_items_purchase_order_item_id_foreign` (`purchase_order_item_id`),
  KEY `tvg_goods_receipt_items_unit_id_foreign` (`unit_id`),
  KEY `tvg_goods_receipt_items_batch_number_index` (`batch_number`),
  KEY `tvg_goods_receipt_items_expiry_date_index` (`expiry_date`),
  CONSTRAINT `tvg_goods_receipt_items_goods_receipt_id_foreign` FOREIGN KEY (`goods_receipt_id`) REFERENCES `tvg_goods_receipts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_goods_receipt_items_purchase_order_item_id_foreign` FOREIGN KEY (`purchase_order_item_id`) REFERENCES `tvg_purchase_order_items` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `tvg_goods_receipt_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_goods_receipt_items` WRITE;
/*!40000 ALTER TABLE `tvg_goods_receipt_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_goods_receipt_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_goods_receipts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_goods_receipts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `receipt_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_order_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `received_by_user_id` bigint unsigned NOT NULL,
  `supplier_document_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `received_at` timestamp NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_goods_receipts_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_goods_receipts_receipt_number_unique` (`receipt_number`),
  KEY `tvg_goods_receipts_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `tvg_goods_receipts_location_id_index` (`location_id`),
  KEY `tvg_goods_receipts_received_by_user_id_index` (`received_by_user_id`),
  CONSTRAINT `tvg_goods_receipts_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `tvg_purchase_orders` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_goods_receipts` WRITE;
/*!40000 ALTER TABLE `tvg_goods_receipts` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_goods_receipts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_idempotency_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_idempotency_keys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `scope` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idempotency_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_hash` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `response_status` smallint unsigned DEFAULT NULL,
  `response_body` longtext COLLATE utf8mb4_unicode_ci,
  `locked_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_idempotency_scope_key_uq` (`scope`,`idempotency_key`),
  KEY `tvg_idempotency_keys_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_idempotency_keys` WRITE;
/*!40000 ALTER TABLE `tvg_idempotency_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_idempotency_keys` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_integration_connections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_integration_connections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `integration_type` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `encrypted_credentials` text COLLATE utf8mb4_unicode_ci,
  `settings` json DEFAULT NULL,
  `last_synced_at` timestamp NULL DEFAULT NULL,
  `last_failed_at` timestamp NULL DEFAULT NULL,
  `last_error` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_integration_connections_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_connection_scope_uq` (`location_id`,`integration_type`,`provider`),
  KEY `tvg_integration_connections_location_id_index` (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_integration_connections` WRITE;
/*!40000 ALTER TABLE `tvg_integration_connections` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_integration_connections` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_kitchen_station_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_kitchen_station_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `station_id` bigint unsigned NOT NULL,
  `menu_category_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_station_category_uq` (`station_id`,`menu_category_id`),
  KEY `tvg_kitchen_station_categories_menu_category_id_index` (`menu_category_id`),
  CONSTRAINT `tvg_kitchen_station_categories_station_id_foreign` FOREIGN KEY (`station_id`) REFERENCES `tvg_kitchen_stations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_kitchen_station_categories` WRITE;
/*!40000 ALTER TABLE `tvg_kitchen_station_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_kitchen_station_categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_kitchen_stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_kitchen_stations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_color` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` smallint unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `settings` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_kitchen_station_code_uq` (`location_id`,`code`),
  KEY `tvg_kitchen_stations_location_id_index` (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_kitchen_stations` WRITE;
/*!40000 ALTER TABLE `tvg_kitchen_stations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_kitchen_stations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_kitchen_ticket_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_kitchen_ticket_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `event_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` json DEFAULT NULL,
  `occurred_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_kitchen_ticket_event_idx` (`ticket_id`,`occurred_at`),
  KEY `tvg_kitchen_ticket_events_user_id_index` (`user_id`),
  CONSTRAINT `tvg_kitchen_ticket_events_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tvg_kitchen_tickets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_kitchen_ticket_events` WRITE;
/*!40000 ALTER TABLE `tvg_kitchen_ticket_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_kitchen_ticket_events` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_kitchen_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_kitchen_tickets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `station_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `order_menu_id` bigint unsigned DEFAULT NULL,
  `sequence` int unsigned NOT NULL DEFAULT '1',
  `priority` smallint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'queued',
  `target_seconds` int unsigned DEFAULT NULL,
  `queued_at` timestamp NOT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `ready_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `held_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_kitchen_tickets_public_id_unique` (`public_id`),
  KEY `tvg_kitchen_queue_idx` (`station_id`,`status`,`priority`,`queued_at`),
  KEY `tvg_kitchen_tickets_location_id_index` (`location_id`),
  KEY `tvg_kitchen_tickets_order_id_index` (`order_id`),
  KEY `tvg_kitchen_tickets_order_menu_id_index` (`order_menu_id`),
  CONSTRAINT `tvg_kitchen_tickets_station_id_foreign` FOREIGN KEY (`station_id`) REFERENCES `tvg_kitchen_stations` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_kitchen_tickets` WRITE;
/*!40000 ALTER TABLE `tvg_kitchen_tickets` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_kitchen_tickets` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_loyalty_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_loyalty_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `membership_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `transaction_type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `points` bigint NOT NULL,
  `balance_after` bigint unsigned NOT NULL,
  `source_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_id` bigint unsigned DEFAULT NULL,
  `performed_by_user_id` bigint unsigned DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_loyalty_transactions_public_id_unique` (`public_id`),
  KEY `tvg_loyalty_member_created_idx` (`membership_id`,`created_at`),
  KEY `tvg_loyalty_source_idx` (`source_type`,`source_id`),
  KEY `tvg_loyalty_transactions_location_id_index` (`location_id`),
  KEY `tvg_loyalty_transactions_transaction_type_index` (`transaction_type`),
  KEY `tvg_loyalty_transactions_performed_by_user_id_index` (`performed_by_user_id`),
  CONSTRAINT `tvg_loyalty_transactions_membership_id_foreign` FOREIGN KEY (`membership_id`) REFERENCES `tvg_customer_memberships` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_loyalty_transactions` WRITE;
/*!40000 ALTER TABLE `tvg_loyalty_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_loyalty_transactions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_marketing_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_marketing_campaigns` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `channel` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `segment_rules` json DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_by_user_id` bigint unsigned NOT NULL,
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_marketing_campaigns_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_marketing_campaigns_code_unique` (`code`),
  KEY `tvg_marketing_campaigns_created_by_user_id_index` (`created_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_marketing_campaigns` WRITE;
/*!40000 ALTER TABLE `tvg_marketing_campaigns` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_marketing_campaigns` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_membership_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_membership_tiers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `minimum_points` int unsigned NOT NULL DEFAULT '0',
  `earning_rate` decimal(12,4) NOT NULL DEFAULT '1.0000',
  `discount_percentage` decimal(7,4) NOT NULL DEFAULT '0.0000',
  `priority` smallint unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `benefits` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_membership_tiers_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_membership_tiers` WRITE;
/*!40000 ALTER TABLE `tvg_membership_tiers` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_membership_tiers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_menu_combo_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_menu_combo_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `combo_id` bigint unsigned NOT NULL,
  `child_menu_id` bigint unsigned NOT NULL,
  `group_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `minimum_quantity` smallint unsigned NOT NULL DEFAULT '0',
  `maximum_quantity` smallint unsigned NOT NULL DEFAULT '1',
  `surcharge_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_combo_item_group_uq` (`combo_id`,`child_menu_id`,`group_name`),
  KEY `tvg_menu_combo_items_child_menu_id_index` (`child_menu_id`),
  CONSTRAINT `tvg_menu_combo_items_combo_id_foreign` FOREIGN KEY (`combo_id`) REFERENCES `tvg_menu_combos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_menu_combo_items` WRITE;
/*!40000 ALTER TABLE `tvg_menu_combo_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_menu_combo_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_menu_combos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_menu_combos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `pricing_mode` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed',
  `minimum_items` smallint unsigned NOT NULL DEFAULT '1',
  `maximum_items` smallint unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `settings` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_menu_combos_menu_id_unique` (`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_menu_combos` WRITE;
/*!40000 ALTER TABLE `tvg_menu_combos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_menu_combos` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_menu_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_menu_ingredients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `ingredient_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `quantity` decimal(19,6) NOT NULL,
  `waste_percentage` decimal(7,4) NOT NULL DEFAULT '0.0000',
  `is_optional` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_menu_ingredient_uq` (`menu_id`,`ingredient_id`),
  KEY `tvg_menu_ingredients_unit_id_foreign` (`unit_id`),
  KEY `tvg_menu_ingredients_menu_id_index` (`menu_id`),
  KEY `tvg_menu_ingredients_ingredient_id_index` (`ingredient_id`),
  CONSTRAINT `tvg_menu_ingredients_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_menu_ingredients` WRITE;
/*!40000 ALTER TABLE `tvg_menu_ingredients` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_menu_ingredients` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_menu_nutrition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_menu_nutrition` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `serving_size` decimal(12,3) DEFAULT NULL,
  `serving_unit` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `calories_kcal` decimal(12,3) DEFAULT NULL,
  `protein_g` decimal(12,3) DEFAULT NULL,
  `carbohydrate_g` decimal(12,3) DEFAULT NULL,
  `fat_g` decimal(12,3) DEFAULT NULL,
  `fiber_g` decimal(12,3) DEFAULT NULL,
  `sodium_mg` decimal(12,3) DEFAULT NULL,
  `additional_nutrients` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_menu_nutrition_menu_id_unique` (`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_menu_nutrition` WRITE;
/*!40000 ALTER TABLE `tvg_menu_nutrition` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_menu_nutrition` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_outbox_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_outbox_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aggregate_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aggregate_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` json NOT NULL,
  `headers` json DEFAULT NULL,
  `attempt_count` smallint unsigned NOT NULL DEFAULT '0',
  `available_at` timestamp NOT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `last_error` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_outbox_events_event_id_unique` (`event_id`),
  KEY `tvg_outbox_pending_idx` (`published_at`,`available_at`),
  KEY `tvg_outbox_aggregate_idx` (`aggregate_type`,`aggregate_id`),
  KEY `tvg_outbox_events_event_type_index` (`event_type`),
  KEY `tvg_outbox_events_available_at_index` (`available_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_outbox_events` WRITE;
/*!40000 ALTER TABLE `tvg_outbox_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_outbox_events` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_payment_reconciliations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_payment_reconciliations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reconciliation_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `payment_method` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `system_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `provider_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `fee_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `variance_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `reconciled_by_user_id` bigint unsigned DEFAULT NULL,
  `reconciled_at` timestamp NULL DEFAULT NULL,
  `details` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_payment_reconciliations_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_payment_reconciliations_reconciliation_number_unique` (`reconciliation_number`),
  KEY `tvg_reconciliation_period_idx` (`location_id`,`period_start`,`period_end`),
  KEY `tvg_payment_reconciliations_location_id_index` (`location_id`),
  KEY `tvg_payment_reconciliations_reconciled_by_user_id_index` (`reconciled_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_payment_reconciliations` WRITE;
/*!40000 ALTER TABLE `tvg_payment_reconciliations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_payment_reconciliations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_performance_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_performance_reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `reviewer_user_id` bigint unsigned NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `overall_score` decimal(5,2) DEFAULT NULL,
  `scores` json DEFAULT NULL,
  `strengths` text COLLATE utf8mb4_unicode_ci,
  `improvements` text COLLATE utf8mb4_unicode_ci,
  `goals` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `acknowledged_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_review_user_period_uq` (`user_id`,`period_start`,`period_end`),
  KEY `tvg_performance_reviews_location_id_index` (`location_id`),
  KEY `tvg_performance_reviews_user_id_index` (`user_id`),
  KEY `tvg_performance_reviews_reviewer_user_id_index` (`reviewer_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_performance_reviews` WRITE;
/*!40000 ALTER TABLE `tvg_performance_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_performance_reviews` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_pos_terminals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_pos_terminals` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_uid` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `last_seen_at` timestamp NULL DEFAULT NULL,
  `settings` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_terminal_location_code_uq` (`location_id`,`code`),
  UNIQUE KEY `tvg_pos_terminals_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_pos_terminals_device_uid_unique` (`device_uid`),
  KEY `tvg_pos_terminals_location_id_index` (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_pos_terminals` WRITE;
/*!40000 ALTER TABLE `tvg_pos_terminals` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_pos_terminals` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_purchase_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_purchase_order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_order_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `ordered_quantity` decimal(19,6) NOT NULL,
  `received_quantity` decimal(19,6) NOT NULL DEFAULT '0.000000',
  `unit_cost` decimal(19,4) NOT NULL,
  `tax_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `discount_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `line_total` decimal(19,4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_purchase_order_items_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `tvg_purchase_order_items_unit_id_foreign` (`unit_id`),
  KEY `tvg_po_stockable_idx` (`stockable_type`,`stockable_id`),
  CONSTRAINT `tvg_purchase_order_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `tvg_purchase_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_purchase_order_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_purchase_order_items` WRITE;
/*!40000 ALTER TABLE `tvg_purchase_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_purchase_order_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_purchase_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_purchase_orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_order_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `requisition_id` bigint unsigned DEFAULT NULL,
  `created_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `order_date` date NOT NULL,
  `expected_date` date DEFAULT NULL,
  `subtotal` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `discount_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `total_amount` decimal(19,4) NOT NULL DEFAULT '0.0000',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_purchase_orders_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_purchase_orders_purchase_order_number_unique` (`purchase_order_number`),
  KEY `tvg_purchase_orders_supplier_id_foreign` (`supplier_id`),
  KEY `tvg_purchase_orders_location_id_index` (`location_id`),
  KEY `tvg_purchase_orders_requisition_id_index` (`requisition_id`),
  KEY `tvg_purchase_orders_created_by_user_id_index` (`created_by_user_id`),
  KEY `tvg_purchase_orders_approved_by_user_id_index` (`approved_by_user_id`),
  CONSTRAINT `tvg_purchase_orders_requisition_id_foreign` FOREIGN KEY (`requisition_id`) REFERENCES `tvg_purchase_requisitions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tvg_purchase_orders_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `tvg_suppliers` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_purchase_orders` WRITE;
/*!40000 ALTER TABLE `tvg_purchase_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_purchase_orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_purchase_requisition_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_purchase_requisition_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_requisition_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `requested_quantity` decimal(19,6) NOT NULL,
  `approved_quantity` decimal(19,6) DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_purchase_requisition_items_purchase_requisition_id_foreign` (`purchase_requisition_id`),
  KEY `tvg_purchase_requisition_items_unit_id_foreign` (`unit_id`),
  KEY `tvg_requisition_stockable_idx` (`stockable_type`,`stockable_id`),
  CONSTRAINT `tvg_purchase_requisition_items_purchase_requisition_id_foreign` FOREIGN KEY (`purchase_requisition_id`) REFERENCES `tvg_purchase_requisitions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_purchase_requisition_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_purchase_requisition_items` WRITE;
/*!40000 ALTER TABLE `tvg_purchase_requisition_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_purchase_requisition_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_purchase_requisitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_purchase_requisitions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `requisition_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `requested_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `required_date` date DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_purchase_requisitions_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_purchase_requisitions_requisition_number_unique` (`requisition_number`),
  KEY `tvg_purchase_requisitions_location_id_index` (`location_id`),
  KEY `tvg_purchase_requisitions_requested_by_user_id_index` (`requested_by_user_id`),
  KEY `tvg_purchase_requisitions_approved_by_user_id_index` (`approved_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_purchase_requisitions` WRITE;
/*!40000 ALTER TABLE `tvg_purchase_requisitions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_purchase_requisitions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_refunds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_refunds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `refund_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bill_payment_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `requested_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `processed_by_user_id` bigint unsigned DEFAULT NULL,
  `amount` decimal(19,4) NOT NULL,
  `reason_code` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci,
  `provider_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'requested',
  `approved_at` timestamp NULL DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_refunds_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_refunds_refund_number_unique` (`refund_number`),
  KEY `tvg_refunds_bill_payment_id_foreign` (`bill_payment_id`),
  KEY `tvg_refunds_order_id_index` (`order_id`),
  KEY `tvg_refunds_requested_by_user_id_index` (`requested_by_user_id`),
  KEY `tvg_refunds_approved_by_user_id_index` (`approved_by_user_id`),
  KEY `tvg_refunds_processed_by_user_id_index` (`processed_by_user_id`),
  CONSTRAINT `tvg_refunds_bill_payment_id_foreign` FOREIGN KEY (`bill_payment_id`) REFERENCES `tvg_bill_payments` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_refunds` WRITE;
/*!40000 ALTER TABLE `tvg_refunds` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_refunds` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_shift_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_shift_templates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `break_minutes` smallint unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_shift_template_code_uq` (`location_id`,`code`),
  KEY `tvg_shift_templates_location_id_index` (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_shift_templates` WRITE;
/*!40000 ALTER TABLE `tvg_shift_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_shift_templates` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_staff_shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_staff_shifts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `shift_template_id` bigint unsigned DEFAULT NULL,
  `assigned_role_id` bigint unsigned DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `break_minutes` smallint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `created_by_user_id` bigint unsigned NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_staff_shifts_public_id_unique` (`public_id`),
  KEY `tvg_staff_shifts_shift_template_id_foreign` (`shift_template_id`),
  KEY `tvg_shift_location_time_idx` (`location_id`,`starts_at`,`ends_at`),
  KEY `tvg_shift_user_time_idx` (`user_id`,`starts_at`,`ends_at`),
  KEY `tvg_staff_shifts_location_id_index` (`location_id`),
  KEY `tvg_staff_shifts_user_id_index` (`user_id`),
  KEY `tvg_staff_shifts_assigned_role_id_index` (`assigned_role_id`),
  KEY `tvg_staff_shifts_created_by_user_id_index` (`created_by_user_id`),
  CONSTRAINT `tvg_staff_shifts_shift_template_id_foreign` FOREIGN KEY (`shift_template_id`) REFERENCES `tvg_shift_templates` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_staff_shifts` WRITE;
/*!40000 ALTER TABLE `tvg_staff_shifts` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_staff_shifts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_stock_count_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_stock_count_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_count_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `system_quantity` decimal(19,6) NOT NULL,
  `counted_quantity` decimal(19,6) DEFAULT NULL,
  `variance_quantity` decimal(19,6) DEFAULT NULL,
  `unit_cost` decimal(19,4) DEFAULT NULL,
  `variance_value` decimal(19,4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_stock_count_item_uq` (`stock_count_id`,`stockable_type`,`stockable_id`),
  KEY `tvg_stock_count_items_unit_id_foreign` (`unit_id`),
  CONSTRAINT `tvg_stock_count_items_stock_count_id_foreign` FOREIGN KEY (`stock_count_id`) REFERENCES `tvg_stock_counts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_stock_count_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_stock_count_items` WRITE;
/*!40000 ALTER TABLE `tvg_stock_count_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_stock_count_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_stock_counts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_stock_counts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `count_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `created_by_user_id` bigint unsigned NOT NULL,
  `approved_by_user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `counted_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_stock_counts_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_stock_counts_count_number_unique` (`count_number`),
  KEY `tvg_stock_counts_location_id_index` (`location_id`),
  KEY `tvg_stock_counts_created_by_user_id_index` (`created_by_user_id`),
  KEY `tvg_stock_counts_approved_by_user_id_index` (`approved_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_stock_counts` WRITE;
/*!40000 ALTER TABLE `tvg_stock_counts` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_stock_counts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_stock_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `movement_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_id` bigint unsigned DEFAULT NULL,
  `quantity` decimal(19,6) NOT NULL,
  `unit_cost` decimal(19,4) DEFAULT NULL,
  `total_cost` decimal(19,4) DEFAULT NULL,
  `balance_after` decimal(19,6) DEFAULT NULL,
  `batch_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `performed_by_user_id` bigint unsigned DEFAULT NULL,
  `occurred_at` timestamp NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_stock_movements_public_id_unique` (`public_id`),
  KEY `tvg_stock_movements_unit_id_foreign` (`unit_id`),
  KEY `tvg_stock_ledger_idx` (`location_id`,`stockable_type`,`stockable_id`,`occurred_at`),
  KEY `tvg_stock_source_idx` (`source_type`,`source_id`),
  KEY `tvg_stock_movements_location_id_index` (`location_id`),
  KEY `tvg_stock_movements_movement_type_index` (`movement_type`),
  KEY `tvg_stock_movements_batch_number_index` (`batch_number`),
  KEY `tvg_stock_movements_expiry_date_index` (`expiry_date`),
  KEY `tvg_stock_movements_performed_by_user_id_index` (`performed_by_user_id`),
  CONSTRAINT `tvg_stock_movements_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_stock_movements` WRITE;
/*!40000 ALTER TABLE `tvg_stock_movements` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_stock_movements` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_stock_transfer_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_stock_transfer_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_transfer_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `requested_quantity` decimal(19,6) NOT NULL,
  `shipped_quantity` decimal(19,6) DEFAULT NULL,
  `received_quantity` decimal(19,6) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_stock_transfer_items_stock_transfer_id_foreign` (`stock_transfer_id`),
  KEY `tvg_stock_transfer_items_unit_id_foreign` (`unit_id`),
  KEY `tvg_transfer_stockable_idx` (`stockable_type`,`stockable_id`),
  CONSTRAINT `tvg_stock_transfer_items_stock_transfer_id_foreign` FOREIGN KEY (`stock_transfer_id`) REFERENCES `tvg_stock_transfers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_stock_transfer_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_stock_transfer_items` WRITE;
/*!40000 ALTER TABLE `tvg_stock_transfer_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_stock_transfer_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_stock_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_stock_transfers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transfer_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_location_id` bigint unsigned NOT NULL,
  `to_location_id` bigint unsigned NOT NULL,
  `requested_by_user_id` bigint unsigned NOT NULL,
  `shipped_by_user_id` bigint unsigned DEFAULT NULL,
  `received_by_user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `shipped_at` timestamp NULL DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_stock_transfers_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_stock_transfers_transfer_number_unique` (`transfer_number`),
  KEY `tvg_stock_transfers_from_location_id_index` (`from_location_id`),
  KEY `tvg_stock_transfers_to_location_id_index` (`to_location_id`),
  KEY `tvg_stock_transfers_requested_by_user_id_index` (`requested_by_user_id`),
  KEY `tvg_stock_transfers_shipped_by_user_id_index` (`shipped_by_user_id`),
  KEY `tvg_stock_transfers_received_by_user_id_index` (`received_by_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_stock_transfers` WRITE;
/*!40000 ALTER TABLE `tvg_stock_transfers` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_stock_transfers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_supplier_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_supplier_contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_supplier_contacts_supplier_id_foreign` (`supplier_id`),
  CONSTRAINT `tvg_supplier_contacts_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `tvg_suppliers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_supplier_contacts` WRITE;
/*!40000 ALTER TABLE `tvg_supplier_contacts` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_supplier_contacts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_supplier_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_supplier_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint unsigned NOT NULL,
  `stockable_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stockable_id` bigint unsigned NOT NULL,
  `unit_id` bigint unsigned NOT NULL,
  `supplier_sku` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_cost` decimal(19,4) DEFAULT NULL,
  `minimum_order_quantity` decimal(19,6) NOT NULL DEFAULT '0.000000',
  `lead_time_days` int unsigned NOT NULL DEFAULT '0',
  `is_preferred` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_supplier_stockable_uq` (`supplier_id`,`stockable_type`,`stockable_id`),
  KEY `tvg_supplier_items_unit_id_foreign` (`unit_id`),
  CONSTRAINT `tvg_supplier_items_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `tvg_suppliers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tvg_supplier_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `tvg_units` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_supplier_items` WRITE;
/*!40000 ALTER TABLE `tvg_supplier_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_supplier_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_suppliers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `payment_term_days` smallint unsigned NOT NULL DEFAULT '0',
  `currency_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VND',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_suppliers_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_suppliers_code_unique` (`code`),
  KEY `tvg_suppliers_tax_number_index` (`tax_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_suppliers` WRITE;
/*!40000 ALTER TABLE `tvg_suppliers` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_suppliers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_table_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_table_sessions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `dining_table_id` bigint unsigned NOT NULL,
  `reservation_id` bigint unsigned DEFAULT NULL,
  `waitlist_entry_id` bigint unsigned DEFAULT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `primary_order_id` bigint unsigned DEFAULT NULL,
  `party_size` smallint unsigned NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'seated',
  `seated_at` timestamp NOT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_table_sessions_public_id_unique` (`public_id`),
  UNIQUE KEY `tvg_table_sessions_session_number_unique` (`session_number`),
  KEY `tvg_table_session_location_status_idx` (`location_id`,`status`,`seated_at`),
  KEY `tvg_table_sessions_location_id_index` (`location_id`),
  KEY `tvg_table_sessions_dining_table_id_index` (`dining_table_id`),
  KEY `tvg_table_sessions_reservation_id_index` (`reservation_id`),
  KEY `tvg_table_sessions_waitlist_entry_id_index` (`waitlist_entry_id`),
  KEY `tvg_table_sessions_customer_id_index` (`customer_id`),
  KEY `tvg_table_sessions_primary_order_id_index` (`primary_order_id`),
  CONSTRAINT `tvg_table_sessions_waitlist_entry_id_foreign` FOREIGN KEY (`waitlist_entry_id`) REFERENCES `tvg_waitlist_entries` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_table_sessions` WRITE;
/*!40000 ALTER TABLE `tvg_table_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_table_sessions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_training_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_training_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `course_code` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'assigned',
  `assigned_at` date DEFAULT NULL,
  `completed_at` date DEFAULT NULL,
  `expires_at` date DEFAULT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `certificate_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tvg_training_records_user_id_index` (`user_id`),
  KEY `tvg_training_records_location_id_index` (`location_id`),
  KEY `tvg_training_records_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_training_records` WRITE;
/*!40000 ALTER TABLE `tvg_training_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_training_records` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_units` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `decimal_places` tinyint unsigned NOT NULL DEFAULT '3',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_units_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_units` WRITE;
/*!40000 ALTER TABLE `tvg_units` DISABLE KEYS */;
INSERT INTO `tvg_units` VALUES (1,'g','Gram','g','weight',3,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(2,'kg','Kilogram','kg','weight',3,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(3,'ml','Millilitre','ml','volume',3,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(4,'l','Litre','L','volume',3,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(5,'piece','Piece','pcs','count',0,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(6,'portion','Portion','portion','count',0,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(7,'box','Box','box','count',0,1,'2026-08-03 03:17:24','2026-08-03 03:17:24'),(8,'bottle','Bottle','bottle','count',0,1,'2026-08-03 03:17:24','2026-08-03 03:17:24');
/*!40000 ALTER TABLE `tvg_units` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_waitlist_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_waitlist_entries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `reservation_id` bigint unsigned DEFAULT NULL,
  `guest_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(96) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `party_size` smallint unsigned NOT NULL,
  `quoted_wait_minutes` smallint unsigned DEFAULT NULL,
  `priority` smallint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `source` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'walk_in',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `notified_at` timestamp NULL DEFAULT NULL,
  `seated_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_waitlist_entries_public_id_unique` (`public_id`),
  KEY `tvg_waitlist_location_status_idx` (`location_id`,`status`,`created_at`),
  KEY `tvg_waitlist_entries_location_id_index` (`location_id`),
  KEY `tvg_waitlist_entries_customer_id_index` (`customer_id`),
  KEY `tvg_waitlist_entries_reservation_id_index` (`reservation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_waitlist_entries` WRITE;
/*!40000 ALTER TABLE `tvg_waitlist_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_waitlist_entries` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `tvg_webhook_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tvg_webhook_deliveries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `public_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection_id` bigint unsigned DEFAULT NULL,
  `direction` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `endpoint` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idempotency_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `http_status` smallint unsigned DEFAULT NULL,
  `attempt_count` smallint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `headers` json DEFAULT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci,
  `response_body` longtext COLLATE utf8mb4_unicode_ci,
  `next_attempt_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tvg_webhook_deliveries_public_id_unique` (`public_id`),
  KEY `tvg_webhook_deliveries_connection_id_foreign` (`connection_id`),
  KEY `tvg_webhook_retry_idx` (`status`,`next_attempt_at`),
  KEY `tvg_webhook_deliveries_event_type_index` (`event_type`),
  KEY `tvg_webhook_deliveries_idempotency_key_index` (`idempotency_key`),
  KEY `tvg_webhook_deliveries_next_attempt_at_index` (`next_attempt_at`),
  CONSTRAINT `tvg_webhook_deliveries_connection_id_foreign` FOREIGN KEY (`connection_id`) REFERENCES `tvg_integration_connections` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tvg_webhook_deliveries` WRITE;
/*!40000 ALTER TABLE `tvg_webhook_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `tvg_webhook_deliveries` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `working_hours`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `working_hours` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint unsigned NOT NULL,
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `weekday` int NOT NULL,
  `opening_time` time NOT NULL,
  `closing_time` time NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `working_hours` WRITE;
/*!40000 ALTER TABLE `working_hours` DISABLE KEYS */;
/*!40000 ALTER TABLE `working_hours` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

