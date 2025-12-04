-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: colabra-dev-mysql.mysql.database.azure.com    Database: cmpc-sig
-- ------------------------------------------------------
-- Server version	8.4.5-azure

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
-- Table structure for table `applicable_standard`
--

DROP TABLE IF EXISTS `applicable_standard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applicable_standard` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `code` varchar(5) NOT NULL,
  `organizational_unit_id` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `attachments`
--

DROP TABLE IF EXISTS `attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attachments` (
  `documents_id` bigint NOT NULL,
  `documents_uuid` varchar(36) NOT NULL,
  `file_id` bigint NOT NULL,
  `file_uuid` varchar(36) NOT NULL,
  PRIMARY KEY (`documents_id`,`file_uuid`,`file_id`,`documents_uuid`),
  KEY `fk_attachments_documents_lifecycle1` (`documents_id`,`documents_uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `code` varchar(5) NOT NULL,
  `standard` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `distribution_list`
--

DROP TABLE IF EXISTS `distribution_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distribution_list` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `distribution_list_documents`
--

DROP TABLE IF EXISTS `distribution_list_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distribution_list_documents` (
  `distribution_list_users_id` int NOT NULL,
  `distribution_list_id` int NOT NULL,
  `documents_id` bigint NOT NULL,
  `documents_uuid` varchar(36) NOT NULL,
  PRIMARY KEY (`distribution_list_users_id`,`distribution_list_id`,`documents_id`,`documents_uuid`),
  KEY `fk_distribution_list_documents_documents1_idx` (`documents_id`,`documents_uuid`),
  CONSTRAINT `fk_distribution_list_documents_distribution_list_users1` FOREIGN KEY (`distribution_list_users_id`, `distribution_list_id`) REFERENCES `distribution_list_users` (`id`, `distribution_list_id`),
  CONSTRAINT `fk_distribution_list_documents_documents1` FOREIGN KEY (`documents_id`, `documents_uuid`) REFERENCES `documents` (`id`, `uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `distribution_list_users`
--

DROP TABLE IF EXISTS `distribution_list_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distribution_list_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` varchar(36) NOT NULL COMMENT 'users_master_uuid',
  `distribution_list_id` int NOT NULL,
  PRIMARY KEY (`id`,`distribution_list_id`),
  KEY `fk_distribution_list_users_distribution_list1_idx` (`distribution_list_id`),
  CONSTRAINT `fk_distribution_list_users_distribution_list1` FOREIGN KEY (`distribution_list_id`) REFERENCES `distribution_list` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `document_id_user_view`
--

DROP TABLE IF EXISTS `document_id_user_view`;
/*!50001 DROP VIEW IF EXISTS `document_id_user_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `document_id_user_view` AS SELECT 
 1 AS `id`,
 1 AS `user`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uuid` varchar(36) NOT NULL,
  `title` varchar(255) NOT NULL,
  `user` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `types_id` bigint NOT NULL,
  `categories_id` bigint DEFAULT NULL,
  `areas_id` bigint DEFAULT NULL,
  `organizational_unit_id` bigint NOT NULL,
  `facilities_id` bigint NOT NULL,
  `file_id` bigint DEFAULT NULL,
  `file_uuid` varchar(36) DEFAULT NULL,
  `sys_doc_type` varchar(45) NOT NULL COMMENT 'Tipo de documento dentro del sistema\n- general\n- build\n- templates\n',
  `sys_doc_src` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `reason` text,
  `applicable_standard` text,
  `approver` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `deadline_reading` varchar(45) DEFAULT NULL,
  `new` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`,`uuid`),
  KEY `fk_documents_types_idx` (`types_id`),
  KEY `fk_documents_categories1_idx` (`categories_id`),
  KEY `fk_documents_areas1_idx` (`areas_id`),
  KEY `fk_documents_facilities1_idx` (`facilities_id`),
  KEY `fk_documents_file1_idx` (`file_id`,`file_uuid`),
  CONSTRAINT `fk_documents_areas1` FOREIGN KEY (`areas_id`) REFERENCES `areas` (`id`),
  CONSTRAINT `fk_documents_categories1` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `fk_documents_facilities1` FOREIGN KEY (`facilities_id`) REFERENCES `facilities` (`id`),
  CONSTRAINT `fk_documents_file1` FOREIGN KEY (`file_id`, `file_uuid`) REFERENCES `file` (`id`, `uuid`),
  CONSTRAINT `fk_documents_types` FOREIGN KEY (`types_id`) REFERENCES `types` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2017 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `documents_full_view`
--

DROP TABLE IF EXISTS `documents_full_view`;
/*!50001 DROP VIEW IF EXISTS `documents_full_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `documents_full_view` AS SELECT 
 1 AS `document_id`,
 1 AS `document_uuid`,
 1 AS `document_title`,
 1 AS `document_user`,
 1 AS `document_created_at`,
 1 AS `document_updated_at`,
 1 AS `types_id`,
 1 AS `categories_id`,
 1 AS `areas_id`,
 1 AS `organizational_unit_id`,
 1 AS `facilities_id`,
 1 AS `file_id`,
 1 AS `file_uuid`,
 1 AS `sys_doc_type`,
 1 AS `sys_doc_src`,
 1 AS `document_reason`,
 1 AS `document_applicable_standard`,
 1 AS `document_approver`,
 1 AS `document_deadline_reading`,
 1 AS `document_new`,
 1 AS `file_title`,
 1 AS `file_name`,
 1 AS `file_uri`,
 1 AS `file_type`,
 1 AS `file_created_at`,
 1 AS `file_updated_at`,
 1 AS `file_fileId`,
 1 AS `lifecycle_code`,
 1 AS `lifecycle_expiration_at`,
 1 AS `lifecycle_cruciality`,
 1 AS `lifecycle_mandatory_reading`,
 1 AS `lifecycle_status_id`,
 1 AS `lifecycle_updated_at`,
 1 AS `lifecycle_version`,
 1 AS `status_name`,
 1 AS `type_name`,
 1 AS `type_code`,
 1 AS `category_name`,
 1 AS `category_code`,
 1 AS `category_standard`,
 1 AS `area_name`,
 1 AS `area_code`,
 1 AS `org_unit_name`,
 1 AS `org_unit_code`,
 1 AS `facility_name`,
 1 AS `facility_code`,
 1 AS `facility_subsidiary_name`,
 1 AS `facility_subsidiary_code`,
 1 AS `facility_business_name`,
 1 AS `facility_business_code`,
 1 AS `applicable_standard_name`,
 1 AS `users_master_ssf_id`,
 1 AS `users_master_email`,
 1 AS `users_master_full_name`,
 1 AS `users_master_approver_ssf_id`,
 1 AS `users_master_approver_email`,
 1 AS `users_master_approver_full_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `documents_lifecycle`
--

DROP TABLE IF EXISTS `documents_lifecycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents_lifecycle` (
  `code` varchar(20) NOT NULL,
  `expiration_at` datetime NOT NULL,
  `cruciality` tinyint NOT NULL,
  `mandatory_reading` tinyint NOT NULL,
  `documents_id` bigint NOT NULL,
  `documents_uuid` varchar(36) NOT NULL,
  `status_id` bigint NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `version` bigint DEFAULT NULL,
  PRIMARY KEY (`documents_id`,`documents_uuid`),
  KEY `fk_documents_lifecycle_status1_idx` (`status_id`),
  CONSTRAINT `fk_documents_lifecycle_documents1` FOREIGN KEY (`documents_id`, `documents_uuid`) REFERENCES `documents` (`id`, `uuid`),
  CONSTRAINT `fk_documents_lifecycle_status1` FOREIGN KEY (`status_id`) REFERENCES `status` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `facilities`
--

DROP TABLE IF EXISTS `facilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facilities` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `code` varchar(3) NOT NULL,
  `subsidiary_name` varchar(45) NOT NULL COMMENT 'Nombre de la filial',
  `subsidiary_code` varchar(3) NOT NULL COMMENT 'Codigo de la filial',
  `business_name` varchar(45) NOT NULL COMMENT 'Nombre del negocio',
  `business_code` varchar(3) NOT NULL COMMENT 'Codigo del negocio',
  `facility_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb3 COMMENT='Facilities = Filial\n\nEj: 104-CMPC Pulp S.A.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `file`
--

DROP TABLE IF EXISTS `file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uuid` varchar(36) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `uri` text NOT NULL,
  `type` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `fileId` text,
  PRIMARY KEY (`id`,`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=2128 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `file_created_events`
--

DROP TABLE IF EXISTS `file_created_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_created_events` (
  `pk` int NOT NULL AUTO_INCREMENT,
  `event_id` varchar(64) NOT NULL,
  `event_type` varchar(128) NOT NULL,
  `subject` varchar(256) NOT NULL,
  `event_time` datetime NOT NULL,
  `data_id` varchar(128) NOT NULL,
  `data_file_id` varchar(128) NOT NULL,
  `data_file_name` varchar(256) NOT NULL,
  `data_web_uri` varchar(1024) NOT NULL,
  `raw_payload` json NOT NULL,
  PRIMARY KEY (`pk`),
  UNIQUE KEY `event_id` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flow_step`
--

DROP TABLE IF EXISTS `flow_step`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flow_step` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `flows_id` bigint NOT NULL,
  `users_id` varchar(36) NOT NULL,
  `flows_actions_id` int NOT NULL,
  `check` tinyint DEFAULT NULL,
  `documents_lifecycle_documents_id` bigint NOT NULL,
  `documents_lifecycle_documents_uuid` varchar(36) NOT NULL,
  PRIMARY KEY (`id`,`documents_lifecycle_documents_id`,`documents_lifecycle_documents_uuid`),
  KEY `fk_flow_step_flows_has_users1_idx` (`flows_id`,`users_id`,`flows_actions_id`),
  KEY `fk_flow_step_documents_lifecycle1_idx` (`documents_lifecycle_documents_id`,`documents_lifecycle_documents_uuid`),
  CONSTRAINT `fk_flow_step_documents_lifecycle1` FOREIGN KEY (`documents_lifecycle_documents_id`, `documents_lifecycle_documents_uuid`) REFERENCES `documents_lifecycle` (`documents_id`, `documents_uuid`),
  CONSTRAINT `fk_flow_step_flow_has_users1` FOREIGN KEY (`flows_id`, `users_id`, `flows_actions_id`) REFERENCES `flows_has_users` (`flows_id`, `users_id`, `flows_actions_id`)
) ENGINE=InnoDB AUTO_INCREMENT=378 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flows`
--

DROP TABLE IF EXISTS `flows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flows` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flows_actions`
--

DROP TABLE IF EXISTS `flows_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flows_actions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flows_has_users`
--

DROP TABLE IF EXISTS `flows_has_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flows_has_users` (
  `flows_id` bigint NOT NULL,
  `users_id` varchar(36) NOT NULL,
  `flows_actions_id` int NOT NULL,
  PRIMARY KEY (`flows_id`,`users_id`,`flows_actions_id`),
  KEY `fk_flows_has_users_users1_idx` (`users_id`),
  KEY `fk_flows_has_users_flows1_idx` (`flows_id`),
  KEY `fk_flows_has_users_actions1_idx` (`flows_actions_id`),
  CONSTRAINT `fk_flows_has_flows1` FOREIGN KEY (`flows_id`) REFERENCES `flows` (`id`),
  CONSTRAINT `fk_flows_has_users_actions1` FOREIGN KEY (`flows_actions_id`) REFERENCES `flows_actions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `documentUUID` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_notifications_user` (`user_id`),
  KEY `idx_notifications_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `organic`
--

DROP TABLE IF EXISTS `organic`;
/*!50001 DROP VIEW IF EXISTS `organic`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `organic` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `code`,
 1 AS `organizational_unit_id`,
 1 AS `organizational_unit_name`,
 1 AS `organizational_unit_code`,
 1 AS `areas_id`,
 1 AS `areas_name`,
 1 AS `areas_code`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `organic_master`
--

DROP TABLE IF EXISTS `organic_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organic_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uuid` varchar(36) NOT NULL,
  `ssf_facility_id` varchar(45) NOT NULL,
  `organizational_unit_name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2184 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `organizational_unit`
--

DROP TABLE IF EXISTS `organizational_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizational_unit` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `code` varchar(5) NOT NULL,
  `facilities_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_oragnizational_unit_facilities1_idx` (`facilities_id`),
  CONSTRAINT `fk_oragnizational_unit_facilities1` FOREIGN KEY (`facilities_id`) REFERENCES `facilities` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COMMENT='Catalogo de las unidades organizaciónales';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COMMENT='Catalogo de estados de documentos';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_results`
--

DROP TABLE IF EXISTS `template_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_results` (
  `pk` int NOT NULL AUTO_INCREMENT,
  `event_id` varchar(64) NOT NULL,
  `template_id` varchar(64) NOT NULL,
  `file_url` varchar(500) DEFAULT NULL,
  `status` enum('created','failed') NOT NULL,
  `message` varchar(500) DEFAULT NULL,
  `occurred_at` datetime NOT NULL,
  PRIMARY KEY (`pk`),
  UNIQUE KEY `event_id` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `types`
--

DROP TABLE IF EXISTS `types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `types` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `code` varchar(5) NOT NULL,
  `categories_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_types_categories1_idx` (`categories_id`),
  CONSTRAINT `fk_types_categories1` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `types_categories`
--

DROP TABLE IF EXISTS `types_categories`;
/*!50001 DROP VIEW IF EXISTS `types_categories`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `types_categories` AS SELECT 
 1 AS `types_id`,
 1 AS `types_name`,
 1 AS `types_code`,
 1 AS `categories_id`,
 1 AS `categories_name`,
 1 AS `categories_code`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `users_master`
--

DROP TABLE IF EXISTS `users_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uuid` varchar(36) NOT NULL,
  `ssf_id` varchar(30) NOT NULL,
  `rut` varchar(45) NOT NULL,
  `email` varchar(200) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `boss_id` varchar(45) NOT NULL,
  `facility_id` varchar(45) NOT NULL,
  `organic` json NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11483 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `view_name`
--

DROP TABLE IF EXISTS `view_name`;
/*!50001 DROP VIEW IF EXISTS `view_name`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_name` AS SELECT 
 1 AS `uuid`,
 1 AS `user`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `document_id_user_view`
--

/*!50001 DROP VIEW IF EXISTS `document_id_user_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`colabramysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `document_id_user_view` AS select `documents`.`id` AS `id`,`documents`.`user` AS `user` from `documents` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `documents_full_view`
--

/*!50001 DROP VIEW IF EXISTS `documents_full_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`colabramysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `documents_full_view` AS select `d`.`id` AS `document_id`,`d`.`uuid` AS `document_uuid`,`d`.`title` AS `document_title`,`d`.`user` AS `document_user`,`d`.`created_at` AS `document_created_at`,`d`.`updated_at` AS `document_updated_at`,`d`.`types_id` AS `types_id`,`d`.`categories_id` AS `categories_id`,`d`.`areas_id` AS `areas_id`,`d`.`organizational_unit_id` AS `organizational_unit_id`,`d`.`facilities_id` AS `facilities_id`,`d`.`file_id` AS `file_id`,`d`.`file_uuid` AS `file_uuid`,`d`.`sys_doc_type` AS `sys_doc_type`,`d`.`sys_doc_src` AS `sys_doc_src`,`d`.`reason` AS `document_reason`,`d`.`applicable_standard` AS `document_applicable_standard`,`d`.`approver` AS `document_approver`,`d`.`deadline_reading` AS `document_deadline_reading`,`d`.`new` AS `document_new`,`f`.`title` AS `file_title`,`f`.`file_name` AS `file_name`,`f`.`uri` AS `file_uri`,`f`.`type` AS `file_type`,`f`.`created_at` AS `file_created_at`,`f`.`updated_at` AS `file_updated_at`,`f`.`fileId` AS `file_fileId`,`dl`.`code` AS `lifecycle_code`,`dl`.`expiration_at` AS `lifecycle_expiration_at`,`dl`.`cruciality` AS `lifecycle_cruciality`,`dl`.`mandatory_reading` AS `lifecycle_mandatory_reading`,`dl`.`status_id` AS `lifecycle_status_id`,`dl`.`updated_at` AS `lifecycle_updated_at`,`dl`.`version` AS `lifecycle_version`,`s`.`name` AS `status_name`,`t`.`name` AS `type_name`,`t`.`code` AS `type_code`,`c`.`name` AS `category_name`,`c`.`code` AS `category_code`,`c`.`standard` AS `category_standard`,`a`.`name` AS `area_name`,`a`.`code` AS `area_code`,`ou`.`name` AS `org_unit_name`,`ou`.`code` AS `org_unit_code`,`fac`.`name` AS `facility_name`,`fac`.`code` AS `facility_code`,`fac`.`subsidiary_name` AS `facility_subsidiary_name`,`fac`.`subsidiary_code` AS `facility_subsidiary_code`,`fac`.`business_name` AS `facility_business_name`,`fac`.`business_code` AS `facility_business_code`,`apps`.`name` AS `applicable_standard_name`,`us`.`ssf_id` AS `users_master_ssf_id`,`us`.`email` AS `users_master_email`,`us`.`full_name` AS `users_master_full_name`,`usa`.`ssf_id` AS `users_master_approver_ssf_id`,`usa`.`email` AS `users_master_approver_email`,`usa`.`full_name` AS `users_master_approver_full_name` from (((((((((((`documents` `d` left join `file` `f` on((`f`.`id` = `d`.`file_id`))) left join `documents_lifecycle` `dl` on((`dl`.`documents_id` = `d`.`id`))) left join `status` `s` on((`s`.`id` = `dl`.`status_id`))) left join `types` `t` on((`t`.`id` = `d`.`types_id`))) left join `categories` `c` on((`c`.`id` = `d`.`categories_id`))) left join `areas` `a` on((`a`.`id` = `d`.`areas_id`))) left join `organizational_unit` `ou` on((`ou`.`id` = `d`.`organizational_unit_id`))) left join `facilities` `fac` on((`fac`.`id` = `d`.`facilities_id`))) left join `applicable_standard` `apps` on((`apps`.`id` = `d`.`applicable_standard`))) left join `users_master` `us` on((`us`.`uuid` = `d`.`user`))) left join `users_master` `usa` on((`usa`.`uuid` = `d`.`approver`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `organic`
--

/*!50001 DROP VIEW IF EXISTS `organic`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`colabramysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `organic` AS select `f`.`id` AS `id`,`f`.`name` AS `name`,`f`.`code` AS `code`,`o`.`id` AS `organizational_unit_id`,`o`.`name` AS `organizational_unit_name`,`o`.`code` AS `organizational_unit_code`,`a`.`id` AS `areas_id`,`a`.`name` AS `areas_name`,`a`.`code` AS `areas_code` from ((`facilities` `f` join `organizational_unit` `o`) join `areas` `a`) where ((`f`.`id` = `o`.`facilities_id`) and (`o`.`id` = `a`.`organizational_unit_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `types_categories`
--

/*!50001 DROP VIEW IF EXISTS `types_categories`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`colabramysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `types_categories` AS select `t`.`id` AS `types_id`,`t`.`name` AS `types_name`,`t`.`code` AS `types_code`,`c`.`id` AS `categories_id`,`c`.`name` AS `categories_name`,`c`.`code` AS `categories_code` from (`types` `t` left join `categories` `c` on((`c`.`id` = `t`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_name`
--

/*!50001 DROP VIEW IF EXISTS `view_name`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`colabramysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `view_name` AS select `documents`.`uuid` AS `uuid`,`documents`.`user` AS `user` from `documents` */;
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

-- Dump completed on 2025-12-04 16:31:30
