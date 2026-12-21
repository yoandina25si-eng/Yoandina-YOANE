-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: yoane
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL,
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (1,'Dress','dress','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (2,'Blouse','blouse','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (3,'Rok','rok','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (4,'Celana','celana','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (5,'Outerwear','outerwear','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (6,'Hijab','hijab','2026-12-21 02:35:28','2026-12-21 02:35:28');
INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES (7,'Aksesoris','aksesoris','2026-12-21 02:35:29','2026-12-21 02:35:29');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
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
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1,'0001_01_01_000000_create_users_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (2,'0001_01_01_000001_create_cache_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (3,'0001_01_01_000002_create_jobs_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (4,'2026_10_12_154150_create_products_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (5,'2026_11_23_000001_add_role_to_users_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (6,'2026_12_07_130100_create_categories_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (7,'2026_12_07_130204_create_product_images_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (8,'2026_12_07_130300_add_category_id_to_products_table',1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (9,'2026_12_21_092801_create_notifications_table',2);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (10,'2026_12_21_100000_create_pelanggan_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) unsigned NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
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
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pelanggan` (
  `pelanggan_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `birthday` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`pelanggan_id`),
  UNIQUE KEY `pelanggan_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (1,'Titi','Tarihoran','1989-03-27','Female','titi.tarihoran63@yahoo.co.id','08111497087','2025-09-04 01:01:11','2025-09-04 01:01:11');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (2,'Alika','Suryono','2002-08-09','Female','alika.suryono@yahoo.co.id','08789127047','2026-05-29 17:19:52','2026-05-29 17:19:52');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (3,'Vanesa','Safitri','1984-07-30','Female','vanesa.safitri82@gmail.com','08133315900','2026-01-09 22:52:40','2026-01-09 22:52:40');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (4,'Syahrini','Widiastuti','1984-02-29','Female','syahrini.widiastuti@gmail.com','08781432415','2025-10-20 16:41:29','2025-10-20 16:41:29');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (5,'Vanya','Hutasoit','2000-04-20','Female','vanya.hutasoit21@outlook.com','08221418661','2026-07-13 07:30:35','2026-07-13 07:30:35');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (6,'Belinda','Puspita','1999-05-07','Female','belinda.puspita18@gmail.com','08113411401','2026-11-23 07:28:05','2026-11-23 07:28:05');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (7,'Pia','Lestari','1990-09-18','Female','pia.lestari3@gmail.com','08129831325','2026-03-21 06:21:05','2026-03-21 06:21:05');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (8,'Vanesa','Marpaung','1983-02-17','Female','vanesa.marpaung@yahoo.co.id','08969858468','2026-04-12 18:57:52','2026-04-12 18:57:52');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (9,'Ika','Haryanti','1994-10-14','Female','ika.haryanti35@outlook.com','08525943420','2025-12-19 09:02:03','2025-12-19 09:02:03');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (10,'Nova','Suryatmi','1992-07-01','Female','nova.suryatmi@gmail.com','08965857922','2025-10-18 07:41:11','2025-10-18 07:41:11');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (11,'Safina','Wulandari','2002-08-26','Female','safina.wulandari22@outlook.com','08122720963','2026-08-29 00:43:56','2026-08-29 00:43:56');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (12,'Fitria','Sudiati','2004-02-29','Female','fitria.sudiati16@gmail.com','08967841749','2026-08-24 06:07:36','2026-08-24 06:07:36');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (13,'Drajat','Sitorus','1998-06-13','Male','drajat.sitorus15@icloud.com','08573682198','2026-10-23 03:39:40','2026-10-23 03:39:40');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (14,'Rini','Wasita','1988-05-27','Female','rini.wasita@gmail.com','08572081736','2026-06-20 00:10:25','2026-06-20 00:10:25');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (15,'Michelle','Budiman','1994-07-21','Female','michelle.budiman82@gmail.com','08216328277','2025-09-18 09:45:02','2025-09-18 09:45:02');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (16,'Olivia','Melani','2002-11-12','Female','olivia.melani74@gmail.com','08138362505','2026-03-21 01:29:40','2026-03-21 01:29:40');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (17,'Eka','Palastri','2005-04-30','Male','eka.palastri@outlook.com','08520545861','2026-02-27 16:11:21','2026-02-27 16:11:21');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (18,'Darijan','Rahayu','1997-12-10','Male','darijan.rahayu39@outlook.com','08138303840','2026-01-24 09:05:23','2026-01-24 09:05:23');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (19,'Puput','Melani','1993-05-04','Female','puput.melani57@icloud.com','08224083647','2026-03-21 03:38:53','2026-03-21 03:38:53');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (20,'Salimah','Hastuti','1986-03-27','Female','salimah.hastuti8@gmail.com','08523308313','2026-10-22 13:08:12','2026-10-22 13:08:12');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (21,'Wani','Tampubolon','1981-11-20','Female','wani.tampubolon@gmail.com','08129189870','2026-04-20 05:10:14','2026-04-20 05:10:14');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (22,'Citra','Uyainah','2001-01-29','Female','citra.uyainah@yahoo.co.id','08523816467','2026-03-15 20:02:51','2026-03-15 20:02:51');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (23,'Lintang','Prasasta','1989-05-19','Female','lintang.prasasta@outlook.com','08956437188','2026-04-08 13:40:49','2026-04-08 13:40:49');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (24,'Elisa','Nuraini','1998-02-27','Female','elisa.nuraini@gmail.com','08222986783','2025-07-08 11:30:14','2025-07-08 11:30:14');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (25,'Paramita','Hastuti','2003-07-13','Female','paramita.hastuti39@gmail.com','08113719143','2026-07-10 09:40:58','2026-07-10 09:40:58');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (26,'Jasmin','Prayoga','2004-10-12','Female','jasmin.prayoga5@yahoo.co.id','08126839268','2025-08-24 15:22:09','2025-08-24 15:22:09');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (27,'Warsa','Waskita','1981-02-19','Male','warsa.waskita29@gmail.com','08119939721','2026-09-11 12:35:47','2026-09-11 12:35:47');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (28,'Bakiadi','Jailani','1982-11-18','Male','bakiadi.jailani88@gmail.com','08130206685','2025-10-09 21:10:09','2025-10-09 21:10:09');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (29,'Uchita','Waskita','1981-07-22','Female','uchita.waskita87@gmail.com','08124589901','2026-01-10 19:03:17','2026-01-10 19:03:17');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (30,'Yoga','Wahyuni','2001-07-26','Male','yoga.wahyuni@gmail.com','08789931414','2025-11-01 19:47:24','2025-11-01 19:47:24');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (31,'Yuliana','Suartini','1992-03-12','Female','yuliana.suartini@gmail.com','08963977030','2026-11-14 11:41:23','2026-11-14 11:41:23');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (32,'Mutia','Yuniar','1989-03-27','Female','mutia.yuniar21@yahoo.co.id','08965605045','2025-08-13 10:42:49','2025-08-13 10:42:49');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (33,'Vivi','Wulandari','2007-08-07','Female','vivi.wulandari53@yahoo.co.id','08539904160','2025-09-11 23:37:31','2025-09-11 23:37:31');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (34,'Amalia','Rahimah','1984-10-24','Female','amalia.rahimah@gmail.com','08953395640','2026-02-22 08:36:13','2026-02-22 08:36:13');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (35,'Vanya','Padmasari','1994-08-05','Female','vanya.padmasari@gmail.com','08115575098','2025-12-03 23:17:15','2025-12-03 23:17:15');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (36,'Maria','Mandala','1995-01-23','Female','maria.mandala@gmail.com','08966024238','2026-12-19 17:01:50','2026-12-19 17:01:50');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (37,'Titin','Oktaviani','1981-01-14','Female','titin.oktaviani17@icloud.com','08223433693','2025-08-19 08:28:51','2025-08-19 08:28:51');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (38,'Nova','Winarno','2005-07-18','Female','nova.winarno84@yahoo.co.id','08536104442','2026-05-07 02:29:18','2026-05-07 02:29:18');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (39,'Zizi','Winarsih','2004-08-07','Female','zizi.winarsih@yahoo.co.id','08529642136','2025-07-18 18:25:15','2025-07-18 18:25:15');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (40,'Fathonah','Iswahyudi','1994-10-22','Female','fathonah.iswahyudi36@gmail.com','08959822857','2025-07-31 15:35:44','2025-07-31 15:35:44');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (41,'Raisa','Lestari','1990-02-17','Female','raisa.lestari21@icloud.com','08127243486','2025-11-15 18:53:47','2025-11-15 18:53:47');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (42,'Jagaraga','Pranowo','1984-07-25','Male','jagaraga.pranowo@yahoo.co.id','08110020410','2025-12-25 23:32:33','2025-12-25 23:32:33');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (43,'Among','Rajata','1998-12-11','Male','among.rajata@gmail.com','08572737099','2025-12-28 16:44:18','2025-12-28 16:44:18');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (44,'Yunita','Nashiruddin','1985-01-04','Female','yunita.nashiruddin33@icloud.com','08521875179','2026-06-18 13:42:18','2026-06-18 13:42:18');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (45,'Talia','Zulkarnain','2006-05-24','Female','talia.zulkarnain1@gmail.com','08958645220','2026-04-15 03:24:38','2026-04-15 03:24:38');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (46,'Anastasia','Lailasari','1998-04-14','Female','anastasia.lailasari@gmail.com','08114188931','2026-10-25 04:53:31','2026-10-25 04:53:31');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (47,'Marsudi','Astuti','1991-03-29','Male','marsudi.astuti@yahoo.co.id','08216089476','2025-10-24 00:50:31','2025-10-24 00:50:31');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (48,'Prabawa','Budiyanto','1981-02-23','Male','prabawa.budiyanto92@outlook.com','08526247423','2026-05-01 11:43:26','2026-05-01 11:43:26');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (49,'Laila','Lestari','2002-02-07','Female','laila.lestari66@gmail.com','08522681725','2025-07-05 17:42:44','2025-07-05 17:42:44');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (50,'Chelsea','Maryadi','1995-06-26','Female','chelsea.maryadi@gmail.com','08118944609','2026-04-03 21:02:02','2026-04-03 21:02:02');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (51,'Genta','Pratiwi','1999-05-27','Female','genta.pratiwi45@gmail.com','08529159344','2025-10-07 23:31:51','2025-10-07 23:31:51');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (52,'Ellis','Manullang','1983-02-28','Female','ellis.manullang65@gmail.com','08784356821','2026-07-12 14:42:13','2026-07-12 14:42:13');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (53,'Farhunnisa','Hariyah','1993-12-10','Female','farhunnisa.hariyah29@gmail.com','08536378621','2026-08-06 07:11:59','2026-08-06 07:11:59');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (54,'Salwa','Puspasari','1982-08-16','Female','salwa.puspasari63@icloud.com','08950726098','2026-08-05 22:03:36','2026-08-05 22:03:36');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (55,'Betania','Padmasari','1980-04-11','Female','betania.padmasari11@icloud.com','08522831333','2026-11-17 13:49:26','2026-11-17 13:49:26');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (56,'Ajimin','Mayasari','1984-06-03','Male','ajimin.mayasari30@gmail.com','08788284159','2026-06-18 21:03:08','2026-06-18 21:03:08');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (57,'Paiman','Hassanah','2003-12-28','Male','paiman.hassanah13@yahoo.co.id','08229053918','2026-05-23 04:10:08','2026-05-23 04:10:08');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (58,'Hendri','Yulianti','1997-12-11','Male','hendri.yulianti@icloud.com','08536681731','2026-11-06 21:03:57','2026-11-06 21:03:57');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (59,'Yessi','Pertiwi','1981-05-10','Female','yessi.pertiwi22@gmail.com','08781517204','2025-07-12 06:58:19','2025-07-12 06:58:19');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (60,'Ophelia','Mulyani','1991-05-29','Female','ophelia.mulyani63@icloud.com','08138145551','2026-09-27 12:47:11','2026-09-27 12:47:11');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (61,'Citra','Wibisono','1994-11-15','Female','citra.wibisono@yahoo.co.id','08786512701','2026-12-12 00:07:57','2026-12-12 00:07:57');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (62,'Raina','Nasyidah','1992-10-02','Female','raina.nasyidah@gmail.com','08537611636','2026-08-22 01:34:05','2026-08-22 01:34:05');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (63,'Hafshah','Widiastuti','1998-04-18','Female','hafshah.widiastuti74@icloud.com','08784068644','2026-02-19 09:49:19','2026-02-19 09:49:19');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (64,'Gangsa','Prastuti','1998-09-13','Male','gangsa.prastuti60@gmail.com','08956866434','2025-11-30 10:05:30','2025-11-30 10:05:30');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (65,'Hana','Mahendra','2000-06-04','Female','hana.mahendra5@gmail.com','08962489726','2026-06-22 16:10:50','2026-06-22 16:10:50');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (66,'Prima','Sudiati','1996-09-08','Male','prima.sudiati@yahoo.co.id','08539552870','2026-01-24 02:30:15','2026-01-24 02:30:15');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (67,'Puput','Sitorus','1981-06-12','Female','puput.sitorus67@icloud.com','08780483199','2025-07-12 08:10:39','2025-07-12 08:10:39');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (68,'Bakidin','Safitri','2004-11-03','Male','bakidin.safitri78@outlook.com','08955584787','2026-11-15 01:41:44','2026-11-15 01:41:44');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (69,'Fitria','Kuswoyo','2004-04-10','Female','fitria.kuswoyo30@gmail.com','08955681066','2026-05-20 06:50:45','2026-05-20 06:50:45');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (70,'Bakti','Prasetya','1986-07-18','Male','bakti.prasetya@gmail.com','08789616993','2026-05-16 08:48:46','2026-05-16 08:48:46');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (71,'Sakura','Setiawan','2004-06-04','Female','sakura.setiawan2@gmail.com','08962480908','2026-01-23 08:36:22','2026-01-23 08:36:22');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (72,'Indah','Suryatmi','1999-06-19','Female','indah.suryatmi22@outlook.com','08111593023','2026-11-30 08:54:43','2026-11-30 08:54:43');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (73,'Septi','Utama','1998-06-27','Female','septi.utama30@outlook.com','08788099409','2026-03-20 13:10:55','2026-03-20 13:10:55');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (74,'Talia','Kusumo','1986-02-16','Female','talia.kusumo@gmail.com','08574249598','2026-10-31 16:38:11','2026-10-31 16:38:11');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (75,'Sakura','Maryati','1982-07-05','Female','sakura.maryati@outlook.com','08958116016','2026-05-18 18:59:02','2026-05-18 18:59:02');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (76,'Hilda','Andriani','1983-10-06','Female','hilda.andriani@icloud.com','08954087115','2026-06-12 22:08:36','2026-06-12 22:08:36');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (77,'Paramita','Prasetya','2004-08-27','Female','paramita.prasetya69@outlook.com','08525014273','2025-07-12 22:11:17','2025-07-12 22:11:17');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (78,'Yulia','Manullang','1989-12-22','Female','yulia.manullang@icloud.com','08130347496','2026-03-15 11:07:45','2026-03-15 11:07:45');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (79,'Rafid','Rajata','2002-07-01','Male','rafid.rajata72@gmail.com','08781343440','2025-08-31 01:54:53','2025-08-31 01:54:53');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (80,'Zahra','Nurdiyanti','1989-09-18','Female','zahra.nurdiyanti@gmail.com','08527872562','2025-10-18 12:34:38','2025-10-18 12:34:38');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (81,'Zizi','Kusmawati','2007-11-21','Female','zizi.kusmawati9@yahoo.co.id','08135315380','2025-09-13 18:46:36','2025-09-13 18:46:36');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (82,'Danu','Anggriawan','2003-01-19','Male','danu.anggriawan84@outlook.com','08968741520','2026-06-27 05:17:40','2026-06-27 05:17:40');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (83,'Luhung','Permadi','1999-04-05','Male','luhung.permadi32@gmail.com','08119139240','2025-08-18 04:02:22','2025-08-18 04:02:22');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (84,'Tantri','Andriani','1996-08-27','Female','tantri.andriani43@gmail.com','08115500182','2025-12-14 00:26:13','2025-12-14 00:26:13');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (85,'Kartika','Hardiansyah','1981-10-19','Female','kartika.hardiansyah23@icloud.com','08786666590','2026-04-04 19:53:59','2026-04-04 19:53:59');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (86,'Johan','Lailasari','1982-03-20','Male','johan.lailasari95@gmail.com','08132284832','2026-01-06 09:47:47','2026-01-06 09:47:47');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (87,'Lukman','Winarno','1997-09-09','Male','lukman.winarno1@gmail.com','08215777495','2026-04-12 15:45:14','2026-04-12 15:45:14');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (88,'Humaira','Rahimah','1983-03-09','Female','humaira.rahimah85@icloud.com','08132395081','2025-10-13 08:43:13','2025-10-13 08:43:13');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (89,'Utama','Setiawan','1989-10-19','Male','utama.setiawan@gmail.com','08218819618','2026-08-29 11:53:13','2026-08-29 11:53:13');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (90,'Novi','Novitasari','2005-07-17','Female','novi.novitasari@outlook.com','08228188980','2026-06-15 22:50:45','2026-06-15 22:50:45');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (91,'Puji','Jailani','1985-03-27','Female','puji.jailani21@gmail.com','08578461694','2026-01-12 12:34:27','2026-01-12 12:34:27');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (92,'Alika','Hardiansyah','1985-05-07','Female','alika.hardiansyah11@gmail.com','08114521637','2026-05-14 18:21:36','2026-05-14 18:21:36');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (93,'Michelle','Saragih','2007-11-18','Female','michelle.saragih@gmail.com','08127436868','2025-09-12 06:36:46','2025-09-12 06:36:46');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (94,'Ihsan','Gunawan','1991-11-21','Male','ihsan.gunawan@gmail.com','08571441881','2026-05-03 05:06:54','2026-05-03 05:06:54');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (95,'Gandewa','Widodo','2006-08-06','Male','gandewa.widodo@gmail.com','08119854700','2025-08-18 03:44:06','2025-08-18 03:44:06');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (96,'Zamira','Farida','2006-05-29','Female','zamira.farida30@gmail.com','08527746482','2025-10-05 05:32:11','2025-10-05 05:32:11');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (97,'Elisa','Kusumo','1989-06-28','Female','elisa.kusumo57@yahoo.co.id','08213209632','2026-04-01 19:25:17','2026-04-01 19:25:17');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (98,'Ami','Ardianto','1997-01-04','Female','ami.ardianto27@outlook.com','08214798889','2025-09-07 10:21:17','2025-09-07 10:21:17');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (99,'Aisyah','Mustofa','1980-09-30','Female','aisyah.mustofa93@gmail.com','08122724292','2025-09-06 09:01:29','2025-09-06 09:01:29');
INSERT INTO `pelanggan` (`pelanggan_id`, `first_name`, `last_name`, `birthday`, `gender`, `email`, `phone`, `created_at`, `updated_at`) VALUES (100,'Paulin','Megantara','1989-04-01','Female','paulin.megantara@gmail.com','08576913330','2026-10-02 16:47:53','2026-10-02 16:47:53');
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_images` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_foreign` (`product_id`),
  CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (1,3,'products/produk-3.jpg','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (2,9,'products/produk-9.webp','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (3,10,'products/produk-10.webp','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (4,8,'products/produk-8.webp','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (5,5,'products/produk-5.webp','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (6,6,'products/produk-6.jpg','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (7,7,'products/produk-7.jpg','2026-12-21 12:54:45','2026-12-21 12:54:45');
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `created_at`, `updated_at`) VALUES (8,1,'products/produk-1.webp','2026-12-21 12:54:45','2026-12-21 12:54:45');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `stock` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category_id` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (1,'Maxi Dress Plisket Olivia','Dress',289000.00,24,'2026-12-21 02:35:28','2026-12-21 03:44:35',1);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (2,'Maxi Dress Linen Amara','Dress',319000.00,18,'2026-12-21 02:35:28','2026-12-21 03:44:35',1);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (3,'Mini Dress Polkadot Sera','Dress',199000.00,31,'2026-12-21 02:35:28','2026-12-21 03:44:35',1);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (4,'Wrap Dress Floral Kinanti','Dress',249000.00,22,'2026-12-21 02:35:28','2026-12-21 03:44:35',1);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (5,'Setelan Tenun Lurik Modern Ayu','Dress',359000.00,12,'2026-12-21 02:35:28','2026-12-21 03:44:35',1);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (6,'Blouse Katun Puff Sleeve Naya','Blouse',149000.00,40,'2026-12-21 02:35:28','2026-12-21 03:44:35',2);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (7,'Kemeja Oversize Poplin Dira','Blouse',179000.00,35,'2026-12-21 02:35:28','2026-12-21 03:44:35',2);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (8,'Blouse Ruffle Chiffon Laras','Blouse',169000.00,27,'2026-12-21 02:35:28','2026-12-21 03:44:35',2);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (9,'Kemeja Linen Crop Rani','Blouse',159000.00,29,'2026-12-21 02:35:28','2026-12-21 03:44:35',2);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (10,'Blouse Batik Kontemporer Sekar','Blouse',199000.00,16,'2026-12-21 02:35:28','2026-12-21 03:44:35',2);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (11,'Rok Plisket Panjang Alya','Rok',169000.00,38,'2026-12-21 02:35:28','2026-12-21 03:44:35',3);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (12,'Rok Midi A-Line Denim Tiara','Rok',189000.00,21,'2026-12-21 02:35:28','2026-12-21 03:44:35',3);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (13,'Rok Satin Bias Cut Zahra','Rok',209000.00,14,'2026-12-21 02:35:28','2026-12-21 03:44:35',3);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (14,'Rok Lilit Linen Mentari','Rok',159000.00,26,'2026-12-21 02:35:28','2026-12-21 03:44:35',3);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (15,'Kulot Cullotes Crinkle Salsa','Celana',149000.00,45,'2026-12-21 02:35:28','2026-12-21 03:44:35',4);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (16,'Celana Kain Highwaist Reina','Celana',229000.00,19,'2026-12-21 02:35:28','2026-12-21 03:44:35',4);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (17,'Jeans Wide Leg Vintage Gita','Celana',269000.00,23,'2026-12-21 02:35:28','2026-12-21 03:44:35',4);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (18,'Celana Linen Palazzo Nadine','Celana',189000.00,30,'2026-12-21 02:35:28','2026-12-21 03:44:35',4);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (19,'Blazer Oversize Crepe Anindya','Outerwear',349000.00,11,'2026-12-21 02:35:28','2026-12-21 03:44:35',5);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (20,'Cardigan Rajut Longgar Embun','Outerwear',219000.00,25,'2026-12-21 02:35:28','2026-12-21 03:44:35',5);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (21,'Outer Tenun Kimono Sakura','Outerwear',259000.00,9,'2026-12-21 02:35:28','2026-12-21 03:44:35',5);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (22,'Jaket Denim Crop Fiona','Outerwear',329000.00,7,'2026-12-21 02:35:28','2026-12-21 03:44:35',5);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (23,'Pashmina Ceruty Babydoll Premium','Hijab',69000.00,120,'2026-12-21 02:35:28','2026-12-21 03:44:35',6);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (24,'Hijab Segi Empat Voal Ultrafine','Hijab',59000.00,150,'2026-12-21 02:35:28','2026-12-21 03:44:35',6);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (25,'Bergo Instan Jersey Kayla','Hijab',55000.00,90,'2026-12-21 02:35:28','2026-12-21 03:44:35',6);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (26,'Pashmina Plisket Shimmer Nuri','Hijab',79000.00,64,'2026-12-21 02:35:28','2026-12-21 03:44:35',6);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (27,'Tote Bag Kanvas Yoane Signature','Aksesoris',129000.00,52,'2026-12-21 02:35:29','2026-12-21 03:44:35',7);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (28,'Anting Mutiara Sintetis Pearl Drop','Aksesoris',49000.00,80,'2026-12-21 02:35:29','2026-12-21 03:44:35',7);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (29,'Ikat Pinggang Kulit Sintetis Mini','Aksesoris',69000.00,40,'2026-12-21 02:35:29','2026-12-21 03:44:35',7);
INSERT INTO `products` (`id`, `name`, `category_name`, `price`, `stock`, `created_at`, `updated_at`, `category_id`) VALUES (30,'Scarf Sutra Motif Kupu-kupu','Aksesoris',99000.00,33,'2026-12-21 02:35:29','2026-12-21 03:44:35',7);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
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
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'pelanggan',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (1,'Admin Yoane','admin@yoane.test',NULL,'$2y$12$OrWcY4.YA0qQ1Ik7xY7zredKfIjaQMmIEr6ckjjY3JVecKEx0dpky','admin',NULL,'2026-12-21 00:46:24','2026-12-21 03:44:34');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (2,'admin','admin@gmail.com',NULL,'$2y$12$1VlwSMFYv37EOw26uNWgLeXev3J5O51RFV25OGSAEs0n7IKfVs21i','admin',NULL,'2026-12-21 00:46:24','2026-12-21 03:44:35');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (3,'pelanggan','pelanggan@gmail.com',NULL,'$2y$12$1UC2CxJTadg0tF1qyq0bL.2cbZDmCO5mjGV/FnuGnCcMA6v79.D7m','pelanggan',NULL,'2026-12-21 00:46:25','2026-12-21 03:44:35');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (4,'Putri Maharani','putri.maharani@gmail.com',NULL,'$2y$12$86O20N5BBNBlCtvPquG5x.hTIOmMeJr7Fvt6ytxqsadGr6IZs256S','admin',NULL,'2026-08-08 02:35:23','2026-12-21 02:35:23');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (5,'Rizky Pratama','rizky.pratama@gmail.com',NULL,'$2y$12$1Py/TjNwaJIOf6t03TngHerM38bqsx.JNEytV5DR3yaNs98Wxrk0m','admin',NULL,'2026-08-17 02:35:23','2026-12-21 02:35:23');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (6,'Anisa Rahmawati','anisa.rahmawati@gmail.com',NULL,'$2y$12$2tyO6q9FVpBpuSPdzVl1f.KYxoGRAXhky/6hRA3V7b5kCNizy0pGe','pelanggan',NULL,'2026-08-26 02:35:24','2026-12-21 02:35:24');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (7,'Dewi Kusumawardani','dewi.kusuma@gmail.com',NULL,'$2y$12$rYleL8twvCQaTSWvAajpLOMFmtEHs8vNy.Z6SzKcWuZyBCvxKatgi','pelanggan',NULL,'2026-09-04 02:35:24','2026-12-21 02:35:24');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (8,'Siti Nurhaliza','siti.nurhaliza@yahoo.co.id',NULL,'$2y$12$dua.BYYE2hqYJM4N8MpZtOVoX0a5pBPSQh51Ffca.wYrJY0V6RtNy','pelanggan',NULL,'2026-09-13 02:35:25','2026-12-21 02:35:25');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (9,'Kadek Ayu Lestari','kadek.ayu@gmail.com',NULL,'$2y$12$7J6HBuNq1IoQzWBEVtnGK.NK4G0MzDLo2pRzo2o4xmi5hpftaadru','pelanggan',NULL,'2026-09-22 02:35:25','2026-12-21 02:35:25');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (10,'Nabila Azzahra','nabila.azzahra@gmail.com',NULL,'$2y$12$FWObzsc.23HwClOdoIm0Ae5cEnJwDBeMmZxOv7cpyXWCtGvi26.te','pelanggan',NULL,'2026-10-01 02:35:25','2026-12-21 02:35:25');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (11,'Fitri Handayani','fitri.handayani@outlook.com',NULL,'$2y$12$9vrhj9YlJPLzhIfUSLfRsuDcQ3Fj35hKB2E0yzkXIIK08CUDfabU2','pelanggan',NULL,'2026-10-10 02:35:26','2026-12-21 02:35:26');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (12,'Indah Permatasari','indah.permata@gmail.com',NULL,'$2y$12$qIlxO/ddvqHVqDLQkJ.Slev.sOl7/po7BHL4K5Ae1YpKH.tdpaOM2','pelanggan',NULL,'2026-10-19 02:35:26','2026-12-21 02:35:26');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (13,'Citra Ayu Wulandari','citra.wulandari@gmail.com',NULL,'$2y$12$KaEeyefqHeul40JZT/QUfOpQ3JAQLJSfSPmkaGguU5/fAFj6HrdZ2','pelanggan',NULL,'2026-10-28 02:35:27','2026-12-21 02:35:27');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (14,'Meilani Tanjung','meilani.tanjung@gmail.com',NULL,'$2y$12$/VqlOENIoBVfNejSjxWpfOH.cd9CL/NYW2NQ6tFUrt55EjTVNi7yG','pelanggan',NULL,'2026-11-06 02:35:27','2026-12-21 02:35:27');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (15,'Yunita Sari','yunita.sari@yahoo.co.id',NULL,'$2y$12$2nuFGDRdXMM2kRl72MB9tOHwIVzPc/yGMkG1RpgENgiDScZYuTq8a','pelanggan',NULL,'2026-11-15 02:35:27','2026-12-21 02:35:27');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (16,'Ratna Dwi Astuti','ratna.astuti@gmail.com',NULL,'$2y$12$jaqZWUOUR/qoYf179bBoF.ZLES3VoFjfx4p.q2eZmWNEnmni6OY5O','pelanggan',NULL,'2026-11-24 02:35:28','2026-12-21 02:35:28');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (17,'Bunga Citra Lestari','bunga.citra@gmail.com',NULL,'$2y$12$2ioEcumkmTacXygPwc9yceUirXsZl2hl5vftA1liblirXWtxJnlai','pelanggan',NULL,'2026-12-03 02:35:28','2026-12-21 02:35:28');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (18,'Agustina Simanjuntak','agustina.sim@gmail.com',NULL,'$2y$12$g/h8ZNJQTovszwkbOQf4cuiOh218TwjJEFqykupDJmNfrmebgsX0O','pelanggan',NULL,'2026-12-12 02:35:28','2026-12-21 02:35:28');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (20,'Klien Saya','kliensaya612@gmail.com',NULL,'$2y$12$kXJxggMUbip789J8d5kub.o9S8JL9z/KUPmzfwmJ04WNtBKCnmxZK','pelanggan','QZDN3OxErx8FAebhTTAPMpM9hZZdsG19OU91bpi6haVfwEJJJDJegXFFsvAz','2026-12-21 04:02:06','2026-12-21 04:02:06');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES (21,'Tester','tester@gmail.com',NULL,'$2y$12$8QA2TkD1NDz.6mh5tztiTubS48NkMY2sDovtllMVVaXzbol4TbVXW','pelanggan',NULL,'2026-12-21 04:03:43','2026-12-21 04:03:43');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 19:55:01
