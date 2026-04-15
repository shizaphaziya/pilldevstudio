/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.23-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: local
-- ------------------------------------------------------
-- Server version	10.6.23-MariaDB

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
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES (1,1,'Комментатор WordPress','wapuu@wordpress.example','https://ru.wordpress.org/','','2026-04-05 15:48:28','2026-04-05 12:48:28','Привет! Это комментарий.\nЧтобы начать модерировать, редактировать и удалять комментарии, перейдите на экран «Комментарии» в консоли.\nАватары авторов комментариев загружаются с сервиса <a href=\"https://ru.gravatar.com/\">Gravatar</a>.',0,'post-trashed','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_fifu_invalid_media_su`
--

DROP TABLE IF EXISTS `wp_fifu_invalid_media_su`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_fifu_invalid_media_su` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `md5` varchar(32) NOT NULL,
  `attempts` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `md5` (`md5`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_fifu_invalid_media_su`
--

LOCK TABLES `wp_fifu_invalid_media_su` WRITE;
/*!40000 ALTER TABLE `wp_fifu_invalid_media_su` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_fifu_invalid_media_su` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_fifu_meta_in`
--

DROP TABLE IF EXISTS `wp_fifu_meta_in`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_fifu_meta_in` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_ids` text NOT NULL,
  `type` varchar(8) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_fifu_meta_in`
--

LOCK TABLES `wp_fifu_meta_in` WRITE;
/*!40000 ALTER TABLE `wp_fifu_meta_in` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_fifu_meta_in` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_fifu_meta_out`
--

DROP TABLE IF EXISTS `wp_fifu_meta_out`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_fifu_meta_out` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_ids` text NOT NULL,
  `type` varchar(16) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_fifu_meta_out`
--

LOCK TABLES `wp_fifu_meta_out` WRITE;
/*!40000 ALTER TABLE `wp_fifu_meta_out` DISABLE KEYS */;
INSERT INTO `wp_fifu_meta_out` VALUES (1,'44,46,55,57,59,61','att');
/*!40000 ALTER TABLE `wp_fifu_meta_out` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=321 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES (1,'cron','a:10:{i:1776167310;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1776170909;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1776171009;a:3:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1776171012;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1776174508;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1776176308;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1776178108;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1776605188;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1776689309;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on');
INSERT INTO `wp_options` VALUES (2,'siteurl','http://pilldevstudio.local','on');
INSERT INTO `wp_options` VALUES (3,'home','http://pilldevstudio.local','on');
INSERT INTO `wp_options` VALUES (4,'blogname','PillDevStudio','on');
INSERT INTO `wp_options` VALUES (5,'blogdescription','Делаю атмосферные игры','on');
INSERT INTO `wp_options` VALUES (6,'users_can_register','0','on');
INSERT INTO `wp_options` VALUES (7,'admin_email','ineedmypills@local.domain','on');
INSERT INTO `wp_options` VALUES (8,'start_of_week','1','on');
INSERT INTO `wp_options` VALUES (9,'use_balanceTags','0','on');
INSERT INTO `wp_options` VALUES (10,'use_smilies','1','on');
INSERT INTO `wp_options` VALUES (11,'require_name_email','1','on');
INSERT INTO `wp_options` VALUES (12,'comments_notify','1','on');
INSERT INTO `wp_options` VALUES (13,'posts_per_rss','10','on');
INSERT INTO `wp_options` VALUES (14,'rss_use_excerpt','0','on');
INSERT INTO `wp_options` VALUES (15,'mailserver_url','mail.example.com','on');
INSERT INTO `wp_options` VALUES (16,'mailserver_login','login@example.com','on');
INSERT INTO `wp_options` VALUES (17,'mailserver_pass','','on');
INSERT INTO `wp_options` VALUES (18,'mailserver_port','110','on');
INSERT INTO `wp_options` VALUES (19,'default_category','1','on');
INSERT INTO `wp_options` VALUES (20,'default_comment_status','open','on');
INSERT INTO `wp_options` VALUES (21,'default_ping_status','open','on');
INSERT INTO `wp_options` VALUES (22,'default_pingback_flag','1','on');
INSERT INTO `wp_options` VALUES (23,'posts_per_page','10','on');
INSERT INTO `wp_options` VALUES (24,'date_format','d.m.Y','on');
INSERT INTO `wp_options` VALUES (25,'time_format','H:i','on');
INSERT INTO `wp_options` VALUES (26,'links_updated_date_format','d.m.Y H:i','on');
INSERT INTO `wp_options` VALUES (27,'comment_moderation','0','on');
INSERT INTO `wp_options` VALUES (28,'moderation_notify','1','on');
INSERT INTO `wp_options` VALUES (29,'permalink_structure','/%postname%/','on');
INSERT INTO `wp_options` VALUES (30,'rewrite_rules','a:145:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:7:\"game/?$\";s:24:\"index.php?post_type=game\";s:37:\"game/feed/(feed|rdf|rss|rss2|atom)/?$\";s:41:\"index.php?post_type=game&feed=$matches[1]\";s:32:\"game/(feed|rdf|rss|rss2|atom)/?$\";s:41:\"index.php?post_type=game&feed=$matches[1]\";s:24:\"game/page/([0-9]{1,})/?$\";s:42:\"index.php?post_type=game&paged=$matches[1]\";s:16:\"pills_service/?$\";s:33:\"index.php?post_type=pills_service\";s:46:\"pills_service/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_type=pills_service&feed=$matches[1]\";s:41:\"pills_service/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_type=pills_service&feed=$matches[1]\";s:33:\"pills_service/page/([0-9]{1,})/?$\";s:51:\"index.php?post_type=pills_service&paged=$matches[1]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:32:\"game/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"game/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"game/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"game/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"game/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"game/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"game/([^/]+)/embed/?$\";s:37:\"index.php?game=$matches[1]&embed=true\";s:25:\"game/([^/]+)/trackback/?$\";s:31:\"index.php?game=$matches[1]&tb=1\";s:45:\"game/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?game=$matches[1]&feed=$matches[2]\";s:40:\"game/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?game=$matches[1]&feed=$matches[2]\";s:33:\"game/([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?game=$matches[1]&paged=$matches[2]\";s:40:\"game/([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?game=$matches[1]&cpage=$matches[2]\";s:29:\"game/([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?game=$matches[1]&page=$matches[2]\";s:21:\"game/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:31:\"game/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:51:\"game/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"game/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"game/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:27:\"game/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:41:\"pills_service/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:51:\"pills_service/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:71:\"pills_service/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"pills_service/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"pills_service/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:47:\"pills_service/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:30:\"pills_service/([^/]+)/embed/?$\";s:46:\"index.php?pills_service=$matches[1]&embed=true\";s:34:\"pills_service/([^/]+)/trackback/?$\";s:40:\"index.php?pills_service=$matches[1]&tb=1\";s:54:\"pills_service/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?pills_service=$matches[1]&feed=$matches[2]\";s:49:\"pills_service/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?pills_service=$matches[1]&feed=$matches[2]\";s:42:\"pills_service/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?pills_service=$matches[1]&paged=$matches[2]\";s:49:\"pills_service/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?pills_service=$matches[1]&cpage=$matches[2]\";s:38:\"pills_service/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?pills_service=$matches[1]&page=$matches[2]\";s:30:\"pills_service/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:40:\"pills_service/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:60:\"pills_service/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"pills_service/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"pills_service/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:36:\"pills_service/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:57:\"service-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?service_cat=$matches[1]&feed=$matches[2]\";s:52:\"service-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?service_cat=$matches[1]&feed=$matches[2]\";s:33:\"service-category/([^/]+)/embed/?$\";s:44:\"index.php?service_cat=$matches[1]&embed=true\";s:45:\"service-category/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?service_cat=$matches[1]&paged=$matches[2]\";s:27:\"service-category/([^/]+)/?$\";s:33:\"index.php?service_cat=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on');
INSERT INTO `wp_options` VALUES (31,'hack_file','0','on');
INSERT INTO `wp_options` VALUES (32,'blog_charset','UTF-8','on');
INSERT INTO `wp_options` VALUES (33,'moderation_keys','','off');
INSERT INTO `wp_options` VALUES (34,'active_plugins','a:1:{i:0;s:33:\"classic-editor/classic-editor.php\";}','on');
INSERT INTO `wp_options` VALUES (35,'category_base','','on');
INSERT INTO `wp_options` VALUES (36,'ping_sites','https://rpc.pingomatic.com/','on');
INSERT INTO `wp_options` VALUES (37,'comment_max_links','2','on');
INSERT INTO `wp_options` VALUES (38,'gmt_offset','3','on');
INSERT INTO `wp_options` VALUES (39,'default_email_category','1','on');
INSERT INTO `wp_options` VALUES (40,'recently_edited','a:4:{i:0;s:93:\"C:\\Users\\ineed\\Desktop\\PillDevStudio\\app\\public/wp-content/themes/pillsneon/page-about-us.php\";i:1;s:85:\"C:\\Users\\ineed\\Desktop\\PillDevStudio\\app\\public/wp-content/themes/pillsneon/style.css\";i:2;s:89:\"C:\\Users\\ineed\\Desktop\\PillDevStudio\\app\\public/wp-content/themes/pillsneon/functions.php\";i:3;s:0:\"\";}','off');
INSERT INTO `wp_options` VALUES (41,'template','pillsneon','on');
INSERT INTO `wp_options` VALUES (42,'stylesheet','pillsneon','on');
INSERT INTO `wp_options` VALUES (43,'comment_registration','0','on');
INSERT INTO `wp_options` VALUES (44,'html_type','text/html','on');
INSERT INTO `wp_options` VALUES (45,'use_trackback','0','on');
INSERT INTO `wp_options` VALUES (46,'default_role','subscriber','on');
INSERT INTO `wp_options` VALUES (47,'db_version','60717','on');
INSERT INTO `wp_options` VALUES (48,'uploads_use_yearmonth_folders','1','on');
INSERT INTO `wp_options` VALUES (49,'upload_path','','on');
INSERT INTO `wp_options` VALUES (50,'blog_public','1','on');
INSERT INTO `wp_options` VALUES (51,'default_link_category','2','on');
INSERT INTO `wp_options` VALUES (52,'show_on_front','posts','on');
INSERT INTO `wp_options` VALUES (53,'tag_base','','on');
INSERT INTO `wp_options` VALUES (54,'show_avatars','1','on');
INSERT INTO `wp_options` VALUES (55,'avatar_rating','G','on');
INSERT INTO `wp_options` VALUES (56,'upload_url_path','','on');
INSERT INTO `wp_options` VALUES (57,'thumbnail_size_w','150','on');
INSERT INTO `wp_options` VALUES (58,'thumbnail_size_h','150','on');
INSERT INTO `wp_options` VALUES (59,'thumbnail_crop','1','on');
INSERT INTO `wp_options` VALUES (60,'medium_size_w','300','on');
INSERT INTO `wp_options` VALUES (61,'medium_size_h','300','on');
INSERT INTO `wp_options` VALUES (62,'avatar_default','mystery','on');
INSERT INTO `wp_options` VALUES (63,'large_size_w','1024','on');
INSERT INTO `wp_options` VALUES (64,'large_size_h','1024','on');
INSERT INTO `wp_options` VALUES (65,'image_default_link_type','none','on');
INSERT INTO `wp_options` VALUES (66,'image_default_size','','on');
INSERT INTO `wp_options` VALUES (67,'image_default_align','','on');
INSERT INTO `wp_options` VALUES (68,'close_comments_for_old_posts','0','on');
INSERT INTO `wp_options` VALUES (69,'close_comments_days_old','14','on');
INSERT INTO `wp_options` VALUES (70,'thread_comments','1','on');
INSERT INTO `wp_options` VALUES (71,'thread_comments_depth','5','on');
INSERT INTO `wp_options` VALUES (72,'page_comments','0','on');
INSERT INTO `wp_options` VALUES (73,'comments_per_page','50','on');
INSERT INTO `wp_options` VALUES (74,'default_comments_page','newest','on');
INSERT INTO `wp_options` VALUES (75,'comment_order','asc','on');
INSERT INTO `wp_options` VALUES (76,'sticky_posts','a:0:{}','on');
INSERT INTO `wp_options` VALUES (77,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (78,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (79,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (80,'uninstall_plugins','a:0:{}','off');
INSERT INTO `wp_options` VALUES (81,'timezone_string','','on');
INSERT INTO `wp_options` VALUES (82,'page_for_posts','0','on');
INSERT INTO `wp_options` VALUES (83,'page_on_front','0','on');
INSERT INTO `wp_options` VALUES (84,'default_post_format','0','on');
INSERT INTO `wp_options` VALUES (85,'link_manager_enabled','0','on');
INSERT INTO `wp_options` VALUES (86,'finished_splitting_shared_terms','1','on');
INSERT INTO `wp_options` VALUES (87,'site_icon','0','on');
INSERT INTO `wp_options` VALUES (88,'medium_large_size_w','768','on');
INSERT INTO `wp_options` VALUES (89,'medium_large_size_h','0','on');
INSERT INTO `wp_options` VALUES (90,'wp_page_for_privacy_policy','3','on');
INSERT INTO `wp_options` VALUES (91,'show_comments_cookies_opt_in','1','on');
INSERT INTO `wp_options` VALUES (92,'admin_email_lifespan','1790945308','on');
INSERT INTO `wp_options` VALUES (93,'disallowed_keys','','off');
INSERT INTO `wp_options` VALUES (94,'comment_previously_approved','1','on');
INSERT INTO `wp_options` VALUES (95,'auto_plugin_theme_update_emails','a:0:{}','off');
INSERT INTO `wp_options` VALUES (96,'auto_update_core_dev','enabled','on');
INSERT INTO `wp_options` VALUES (97,'auto_update_core_minor','enabled','on');
INSERT INTO `wp_options` VALUES (98,'auto_update_core_major','enabled','on');
INSERT INTO `wp_options` VALUES (99,'wp_force_deactivated_plugins','a:0:{}','on');
INSERT INTO `wp_options` VALUES (100,'wp_attachment_pages_enabled','0','on');
INSERT INTO `wp_options` VALUES (101,'wp_notes_notify','1','on');
INSERT INTO `wp_options` VALUES (102,'initial_db_version','60717','on');
INSERT INTO `wp_options` VALUES (103,'wp_user_roles','a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}','on');
INSERT INTO `wp_options` VALUES (104,'fresh_site','0','off');
INSERT INTO `wp_options` VALUES (105,'user_count','1','off');
INSERT INTO `wp_options` VALUES (106,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:167:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Свежие записи</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:247:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Свежие комментарии</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Архивы</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Рубрики</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (107,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto');
INSERT INTO `wp_options` VALUES (108,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (109,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (110,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (111,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (112,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (113,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (114,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (115,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (116,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (117,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (118,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (119,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (120,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (121,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (122,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"6.9.4\";s:5:\"files\";a:584:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:23:\"archives/editor-rtl.css\";i:17;s:27:\"archives/editor-rtl.min.css\";i:18;s:19:\"archives/editor.css\";i:19;s:23:\"archives/editor.min.css\";i:20;s:22:\"archives/style-rtl.css\";i:21;s:26:\"archives/style-rtl.min.css\";i:22;s:18:\"archives/style.css\";i:23;s:22:\"archives/style.min.css\";i:24;s:20:\"audio/editor-rtl.css\";i:25;s:24:\"audio/editor-rtl.min.css\";i:26;s:16:\"audio/editor.css\";i:27;s:20:\"audio/editor.min.css\";i:28;s:19:\"audio/style-rtl.css\";i:29;s:23:\"audio/style-rtl.min.css\";i:30;s:15:\"audio/style.css\";i:31;s:19:\"audio/style.min.css\";i:32;s:19:\"audio/theme-rtl.css\";i:33;s:23:\"audio/theme-rtl.min.css\";i:34;s:15:\"audio/theme.css\";i:35;s:19:\"audio/theme.min.css\";i:36;s:21:\"avatar/editor-rtl.css\";i:37;s:25:\"avatar/editor-rtl.min.css\";i:38;s:17:\"avatar/editor.css\";i:39;s:21:\"avatar/editor.min.css\";i:40;s:20:\"avatar/style-rtl.css\";i:41;s:24:\"avatar/style-rtl.min.css\";i:42;s:16:\"avatar/style.css\";i:43;s:20:\"avatar/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:20:\"image/editor-rtl.css\";i:217;s:24:\"image/editor-rtl.min.css\";i:218;s:16:\"image/editor.css\";i:219;s:20:\"image/editor.min.css\";i:220;s:19:\"image/style-rtl.css\";i:221;s:23:\"image/style-rtl.min.css\";i:222;s:15:\"image/style.css\";i:223;s:19:\"image/style.min.css\";i:224;s:19:\"image/theme-rtl.css\";i:225;s:23:\"image/theme-rtl.min.css\";i:226;s:15:\"image/theme.css\";i:227;s:19:\"image/theme.min.css\";i:228;s:29:\"latest-comments/style-rtl.css\";i:229;s:33:\"latest-comments/style-rtl.min.css\";i:230;s:25:\"latest-comments/style.css\";i:231;s:29:\"latest-comments/style.min.css\";i:232;s:27:\"latest-posts/editor-rtl.css\";i:233;s:31:\"latest-posts/editor-rtl.min.css\";i:234;s:23:\"latest-posts/editor.css\";i:235;s:27:\"latest-posts/editor.min.css\";i:236;s:26:\"latest-posts/style-rtl.css\";i:237;s:30:\"latest-posts/style-rtl.min.css\";i:238;s:22:\"latest-posts/style.css\";i:239;s:26:\"latest-posts/style.min.css\";i:240;s:18:\"list/style-rtl.css\";i:241;s:22:\"list/style-rtl.min.css\";i:242;s:14:\"list/style.css\";i:243;s:18:\"list/style.min.css\";i:244;s:22:\"loginout/style-rtl.css\";i:245;s:26:\"loginout/style-rtl.min.css\";i:246;s:18:\"loginout/style.css\";i:247;s:22:\"loginout/style.min.css\";i:248;s:19:\"math/editor-rtl.css\";i:249;s:23:\"math/editor-rtl.min.css\";i:250;s:15:\"math/editor.css\";i:251;s:19:\"math/editor.min.css\";i:252;s:18:\"math/style-rtl.css\";i:253;s:22:\"math/style-rtl.min.css\";i:254;s:14:\"math/style.css\";i:255;s:18:\"math/style.min.css\";i:256;s:25:\"media-text/editor-rtl.css\";i:257;s:29:\"media-text/editor-rtl.min.css\";i:258;s:21:\"media-text/editor.css\";i:259;s:25:\"media-text/editor.min.css\";i:260;s:24:\"media-text/style-rtl.css\";i:261;s:28:\"media-text/style-rtl.min.css\";i:262;s:20:\"media-text/style.css\";i:263;s:24:\"media-text/style.min.css\";i:264;s:19:\"more/editor-rtl.css\";i:265;s:23:\"more/editor-rtl.min.css\";i:266;s:15:\"more/editor.css\";i:267;s:19:\"more/editor.min.css\";i:268;s:30:\"navigation-link/editor-rtl.css\";i:269;s:34:\"navigation-link/editor-rtl.min.css\";i:270;s:26:\"navigation-link/editor.css\";i:271;s:30:\"navigation-link/editor.min.css\";i:272;s:29:\"navigation-link/style-rtl.css\";i:273;s:33:\"navigation-link/style-rtl.min.css\";i:274;s:25:\"navigation-link/style.css\";i:275;s:29:\"navigation-link/style.min.css\";i:276;s:33:\"navigation-submenu/editor-rtl.css\";i:277;s:37:\"navigation-submenu/editor-rtl.min.css\";i:278;s:29:\"navigation-submenu/editor.css\";i:279;s:33:\"navigation-submenu/editor.min.css\";i:280;s:25:\"navigation/editor-rtl.css\";i:281;s:29:\"navigation/editor-rtl.min.css\";i:282;s:21:\"navigation/editor.css\";i:283;s:25:\"navigation/editor.min.css\";i:284;s:24:\"navigation/style-rtl.css\";i:285;s:28:\"navigation/style-rtl.min.css\";i:286;s:20:\"navigation/style.css\";i:287;s:24:\"navigation/style.min.css\";i:288;s:23:\"nextpage/editor-rtl.css\";i:289;s:27:\"nextpage/editor-rtl.min.css\";i:290;s:19:\"nextpage/editor.css\";i:291;s:23:\"nextpage/editor.min.css\";i:292;s:24:\"page-list/editor-rtl.css\";i:293;s:28:\"page-list/editor-rtl.min.css\";i:294;s:20:\"page-list/editor.css\";i:295;s:24:\"page-list/editor.min.css\";i:296;s:23:\"page-list/style-rtl.css\";i:297;s:27:\"page-list/style-rtl.min.css\";i:298;s:19:\"page-list/style.css\";i:299;s:23:\"page-list/style.min.css\";i:300;s:24:\"paragraph/editor-rtl.css\";i:301;s:28:\"paragraph/editor-rtl.min.css\";i:302;s:20:\"paragraph/editor.css\";i:303;s:24:\"paragraph/editor.min.css\";i:304;s:23:\"paragraph/style-rtl.css\";i:305;s:27:\"paragraph/style-rtl.min.css\";i:306;s:19:\"paragraph/style.css\";i:307;s:23:\"paragraph/style.min.css\";i:308;s:35:\"post-author-biography/style-rtl.css\";i:309;s:39:\"post-author-biography/style-rtl.min.css\";i:310;s:31:\"post-author-biography/style.css\";i:311;s:35:\"post-author-biography/style.min.css\";i:312;s:30:\"post-author-name/style-rtl.css\";i:313;s:34:\"post-author-name/style-rtl.min.css\";i:314;s:26:\"post-author-name/style.css\";i:315;s:30:\"post-author-name/style.min.css\";i:316;s:25:\"post-author/style-rtl.css\";i:317;s:29:\"post-author/style-rtl.min.css\";i:318;s:21:\"post-author/style.css\";i:319;s:25:\"post-author/style.min.css\";i:320;s:33:\"post-comments-count/style-rtl.css\";i:321;s:37:\"post-comments-count/style-rtl.min.css\";i:322;s:29:\"post-comments-count/style.css\";i:323;s:33:\"post-comments-count/style.min.css\";i:324;s:33:\"post-comments-form/editor-rtl.css\";i:325;s:37:\"post-comments-form/editor-rtl.min.css\";i:326;s:29:\"post-comments-form/editor.css\";i:327;s:33:\"post-comments-form/editor.min.css\";i:328;s:32:\"post-comments-form/style-rtl.css\";i:329;s:36:\"post-comments-form/style-rtl.min.css\";i:330;s:28:\"post-comments-form/style.css\";i:331;s:32:\"post-comments-form/style.min.css\";i:332;s:32:\"post-comments-link/style-rtl.css\";i:333;s:36:\"post-comments-link/style-rtl.min.css\";i:334;s:28:\"post-comments-link/style.css\";i:335;s:32:\"post-comments-link/style.min.css\";i:336;s:26:\"post-content/style-rtl.css\";i:337;s:30:\"post-content/style-rtl.min.css\";i:338;s:22:\"post-content/style.css\";i:339;s:26:\"post-content/style.min.css\";i:340;s:23:\"post-date/style-rtl.css\";i:341;s:27:\"post-date/style-rtl.min.css\";i:342;s:19:\"post-date/style.css\";i:343;s:23:\"post-date/style.min.css\";i:344;s:27:\"post-excerpt/editor-rtl.css\";i:345;s:31:\"post-excerpt/editor-rtl.min.css\";i:346;s:23:\"post-excerpt/editor.css\";i:347;s:27:\"post-excerpt/editor.min.css\";i:348;s:26:\"post-excerpt/style-rtl.css\";i:349;s:30:\"post-excerpt/style-rtl.min.css\";i:350;s:22:\"post-excerpt/style.css\";i:351;s:26:\"post-excerpt/style.min.css\";i:352;s:34:\"post-featured-image/editor-rtl.css\";i:353;s:38:\"post-featured-image/editor-rtl.min.css\";i:354;s:30:\"post-featured-image/editor.css\";i:355;s:34:\"post-featured-image/editor.min.css\";i:356;s:33:\"post-featured-image/style-rtl.css\";i:357;s:37:\"post-featured-image/style-rtl.min.css\";i:358;s:29:\"post-featured-image/style.css\";i:359;s:33:\"post-featured-image/style.min.css\";i:360;s:34:\"post-navigation-link/style-rtl.css\";i:361;s:38:\"post-navigation-link/style-rtl.min.css\";i:362;s:30:\"post-navigation-link/style.css\";i:363;s:34:\"post-navigation-link/style.min.css\";i:364;s:27:\"post-template/style-rtl.css\";i:365;s:31:\"post-template/style-rtl.min.css\";i:366;s:23:\"post-template/style.css\";i:367;s:27:\"post-template/style.min.css\";i:368;s:24:\"post-terms/style-rtl.css\";i:369;s:28:\"post-terms/style-rtl.min.css\";i:370;s:20:\"post-terms/style.css\";i:371;s:24:\"post-terms/style.min.css\";i:372;s:31:\"post-time-to-read/style-rtl.css\";i:373;s:35:\"post-time-to-read/style-rtl.min.css\";i:374;s:27:\"post-time-to-read/style.css\";i:375;s:31:\"post-time-to-read/style.min.css\";i:376;s:24:\"post-title/style-rtl.css\";i:377;s:28:\"post-title/style-rtl.min.css\";i:378;s:20:\"post-title/style.css\";i:379;s:24:\"post-title/style.min.css\";i:380;s:26:\"preformatted/style-rtl.css\";i:381;s:30:\"preformatted/style-rtl.min.css\";i:382;s:22:\"preformatted/style.css\";i:383;s:26:\"preformatted/style.min.css\";i:384;s:24:\"pullquote/editor-rtl.css\";i:385;s:28:\"pullquote/editor-rtl.min.css\";i:386;s:20:\"pullquote/editor.css\";i:387;s:24:\"pullquote/editor.min.css\";i:388;s:23:\"pullquote/style-rtl.css\";i:389;s:27:\"pullquote/style-rtl.min.css\";i:390;s:19:\"pullquote/style.css\";i:391;s:23:\"pullquote/style.min.css\";i:392;s:23:\"pullquote/theme-rtl.css\";i:393;s:27:\"pullquote/theme-rtl.min.css\";i:394;s:19:\"pullquote/theme.css\";i:395;s:23:\"pullquote/theme.min.css\";i:396;s:39:\"query-pagination-numbers/editor-rtl.css\";i:397;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:398;s:35:\"query-pagination-numbers/editor.css\";i:399;s:39:\"query-pagination-numbers/editor.min.css\";i:400;s:31:\"query-pagination/editor-rtl.css\";i:401;s:35:\"query-pagination/editor-rtl.min.css\";i:402;s:27:\"query-pagination/editor.css\";i:403;s:31:\"query-pagination/editor.min.css\";i:404;s:30:\"query-pagination/style-rtl.css\";i:405;s:34:\"query-pagination/style-rtl.min.css\";i:406;s:26:\"query-pagination/style.css\";i:407;s:30:\"query-pagination/style.min.css\";i:408;s:25:\"query-title/style-rtl.css\";i:409;s:29:\"query-title/style-rtl.min.css\";i:410;s:21:\"query-title/style.css\";i:411;s:25:\"query-title/style.min.css\";i:412;s:25:\"query-total/style-rtl.css\";i:413;s:29:\"query-total/style-rtl.min.css\";i:414;s:21:\"query-total/style.css\";i:415;s:25:\"query-total/style.min.css\";i:416;s:20:\"query/editor-rtl.css\";i:417;s:24:\"query/editor-rtl.min.css\";i:418;s:16:\"query/editor.css\";i:419;s:20:\"query/editor.min.css\";i:420;s:19:\"quote/style-rtl.css\";i:421;s:23:\"quote/style-rtl.min.css\";i:422;s:15:\"quote/style.css\";i:423;s:19:\"quote/style.min.css\";i:424;s:19:\"quote/theme-rtl.css\";i:425;s:23:\"quote/theme-rtl.min.css\";i:426;s:15:\"quote/theme.css\";i:427;s:19:\"quote/theme.min.css\";i:428;s:23:\"read-more/style-rtl.css\";i:429;s:27:\"read-more/style-rtl.min.css\";i:430;s:19:\"read-more/style.css\";i:431;s:23:\"read-more/style.min.css\";i:432;s:18:\"rss/editor-rtl.css\";i:433;s:22:\"rss/editor-rtl.min.css\";i:434;s:14:\"rss/editor.css\";i:435;s:18:\"rss/editor.min.css\";i:436;s:17:\"rss/style-rtl.css\";i:437;s:21:\"rss/style-rtl.min.css\";i:438;s:13:\"rss/style.css\";i:439;s:17:\"rss/style.min.css\";i:440;s:21:\"search/editor-rtl.css\";i:441;s:25:\"search/editor-rtl.min.css\";i:442;s:17:\"search/editor.css\";i:443;s:21:\"search/editor.min.css\";i:444;s:20:\"search/style-rtl.css\";i:445;s:24:\"search/style-rtl.min.css\";i:446;s:16:\"search/style.css\";i:447;s:20:\"search/style.min.css\";i:448;s:20:\"search/theme-rtl.css\";i:449;s:24:\"search/theme-rtl.min.css\";i:450;s:16:\"search/theme.css\";i:451;s:20:\"search/theme.min.css\";i:452;s:24:\"separator/editor-rtl.css\";i:453;s:28:\"separator/editor-rtl.min.css\";i:454;s:20:\"separator/editor.css\";i:455;s:24:\"separator/editor.min.css\";i:456;s:23:\"separator/style-rtl.css\";i:457;s:27:\"separator/style-rtl.min.css\";i:458;s:19:\"separator/style.css\";i:459;s:23:\"separator/style.min.css\";i:460;s:23:\"separator/theme-rtl.css\";i:461;s:27:\"separator/theme-rtl.min.css\";i:462;s:19:\"separator/theme.css\";i:463;s:23:\"separator/theme.min.css\";i:464;s:24:\"shortcode/editor-rtl.css\";i:465;s:28:\"shortcode/editor-rtl.min.css\";i:466;s:20:\"shortcode/editor.css\";i:467;s:24:\"shortcode/editor.min.css\";i:468;s:24:\"site-logo/editor-rtl.css\";i:469;s:28:\"site-logo/editor-rtl.min.css\";i:470;s:20:\"site-logo/editor.css\";i:471;s:24:\"site-logo/editor.min.css\";i:472;s:23:\"site-logo/style-rtl.css\";i:473;s:27:\"site-logo/style-rtl.min.css\";i:474;s:19:\"site-logo/style.css\";i:475;s:23:\"site-logo/style.min.css\";i:476;s:27:\"site-tagline/editor-rtl.css\";i:477;s:31:\"site-tagline/editor-rtl.min.css\";i:478;s:23:\"site-tagline/editor.css\";i:479;s:27:\"site-tagline/editor.min.css\";i:480;s:26:\"site-tagline/style-rtl.css\";i:481;s:30:\"site-tagline/style-rtl.min.css\";i:482;s:22:\"site-tagline/style.css\";i:483;s:26:\"site-tagline/style.min.css\";i:484;s:25:\"site-title/editor-rtl.css\";i:485;s:29:\"site-title/editor-rtl.min.css\";i:486;s:21:\"site-title/editor.css\";i:487;s:25:\"site-title/editor.min.css\";i:488;s:24:\"site-title/style-rtl.css\";i:489;s:28:\"site-title/style-rtl.min.css\";i:490;s:20:\"site-title/style.css\";i:491;s:24:\"site-title/style.min.css\";i:492;s:26:\"social-link/editor-rtl.css\";i:493;s:30:\"social-link/editor-rtl.min.css\";i:494;s:22:\"social-link/editor.css\";i:495;s:26:\"social-link/editor.min.css\";i:496;s:27:\"social-links/editor-rtl.css\";i:497;s:31:\"social-links/editor-rtl.min.css\";i:498;s:23:\"social-links/editor.css\";i:499;s:27:\"social-links/editor.min.css\";i:500;s:26:\"social-links/style-rtl.css\";i:501;s:30:\"social-links/style-rtl.min.css\";i:502;s:22:\"social-links/style.css\";i:503;s:26:\"social-links/style.min.css\";i:504;s:21:\"spacer/editor-rtl.css\";i:505;s:25:\"spacer/editor-rtl.min.css\";i:506;s:17:\"spacer/editor.css\";i:507;s:21:\"spacer/editor.min.css\";i:508;s:20:\"spacer/style-rtl.css\";i:509;s:24:\"spacer/style-rtl.min.css\";i:510;s:16:\"spacer/style.css\";i:511;s:20:\"spacer/style.min.css\";i:512;s:20:\"table/editor-rtl.css\";i:513;s:24:\"table/editor-rtl.min.css\";i:514;s:16:\"table/editor.css\";i:515;s:20:\"table/editor.min.css\";i:516;s:19:\"table/style-rtl.css\";i:517;s:23:\"table/style-rtl.min.css\";i:518;s:15:\"table/style.css\";i:519;s:19:\"table/style.min.css\";i:520;s:19:\"table/theme-rtl.css\";i:521;s:23:\"table/theme-rtl.min.css\";i:522;s:15:\"table/theme.css\";i:523;s:19:\"table/theme.min.css\";i:524;s:24:\"tag-cloud/editor-rtl.css\";i:525;s:28:\"tag-cloud/editor-rtl.min.css\";i:526;s:20:\"tag-cloud/editor.css\";i:527;s:24:\"tag-cloud/editor.min.css\";i:528;s:23:\"tag-cloud/style-rtl.css\";i:529;s:27:\"tag-cloud/style-rtl.min.css\";i:530;s:19:\"tag-cloud/style.css\";i:531;s:23:\"tag-cloud/style.min.css\";i:532;s:28:\"template-part/editor-rtl.css\";i:533;s:32:\"template-part/editor-rtl.min.css\";i:534;s:24:\"template-part/editor.css\";i:535;s:28:\"template-part/editor.min.css\";i:536;s:27:\"template-part/theme-rtl.css\";i:537;s:31:\"template-part/theme-rtl.min.css\";i:538;s:23:\"template-part/theme.css\";i:539;s:27:\"template-part/theme.min.css\";i:540;s:24:\"term-count/style-rtl.css\";i:541;s:28:\"term-count/style-rtl.min.css\";i:542;s:20:\"term-count/style.css\";i:543;s:24:\"term-count/style.min.css\";i:544;s:30:\"term-description/style-rtl.css\";i:545;s:34:\"term-description/style-rtl.min.css\";i:546;s:26:\"term-description/style.css\";i:547;s:30:\"term-description/style.min.css\";i:548;s:23:\"term-name/style-rtl.css\";i:549;s:27:\"term-name/style-rtl.min.css\";i:550;s:19:\"term-name/style.css\";i:551;s:23:\"term-name/style.min.css\";i:552;s:28:\"term-template/editor-rtl.css\";i:553;s:32:\"term-template/editor-rtl.min.css\";i:554;s:24:\"term-template/editor.css\";i:555;s:28:\"term-template/editor.min.css\";i:556;s:27:\"term-template/style-rtl.css\";i:557;s:31:\"term-template/style-rtl.min.css\";i:558;s:23:\"term-template/style.css\";i:559;s:27:\"term-template/style.min.css\";i:560;s:27:\"text-columns/editor-rtl.css\";i:561;s:31:\"text-columns/editor-rtl.min.css\";i:562;s:23:\"text-columns/editor.css\";i:563;s:27:\"text-columns/editor.min.css\";i:564;s:26:\"text-columns/style-rtl.css\";i:565;s:30:\"text-columns/style-rtl.min.css\";i:566;s:22:\"text-columns/style.css\";i:567;s:26:\"text-columns/style.min.css\";i:568;s:19:\"verse/style-rtl.css\";i:569;s:23:\"verse/style-rtl.min.css\";i:570;s:15:\"verse/style.css\";i:571;s:19:\"verse/style.min.css\";i:572;s:20:\"video/editor-rtl.css\";i:573;s:24:\"video/editor-rtl.min.css\";i:574;s:16:\"video/editor.css\";i:575;s:20:\"video/editor.min.css\";i:576;s:19:\"video/style-rtl.css\";i:577;s:23:\"video/style-rtl.min.css\";i:578;s:15:\"video/style.css\";i:579;s:19:\"video/style.min.css\";i:580;s:19:\"video/theme-rtl.css\";i:581;s:23:\"video/theme-rtl.min.css\";i:582;s:15:\"video/theme.css\";i:583;s:19:\"video/theme.min.css\";}}','on');
INSERT INTO `wp_options` VALUES (126,'recovery_keys','a:0:{}','off');
INSERT INTO `wp_options` VALUES (128,'theme_mods_twentytwentyfive','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1775394842;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (129,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"5ac082ef2c84080273e7b06677963231\";s:6:\"blocks\";a:6:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:18:\"core/term-template\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on');
INSERT INTO `wp_options` VALUES (142,'can_compress_scripts','1','on');
INSERT INTO `wp_options` VALUES (156,'finished_updating_comment_type','1','auto');
INSERT INTO `wp_options` VALUES (157,'current_theme','PillsNeon','auto');
INSERT INTO `wp_options` VALUES (158,'theme_mods_pillsneon','a:7:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:7:\"primary\";i:2;}s:18:\"custom_css_post_id\";i:-1;s:19:\"pillsneon_social_vk\";s:21:\"http://example.com/vk\";s:19:\"pillsneon_social_tg\";s:21:\"http://example.com/tg\";s:22:\"pillsneon_social_steam\";s:24:\"http://example.com/steam\";s:21:\"pillsneon_social_itch\";s:23:\"http://example.com/itch\";}','on');
INSERT INTO `wp_options` VALUES (159,'theme_switched','','auto');
INSERT INTO `wp_options` VALUES (166,'nav_menu_options','a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (183,'category_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (184,'_site_transient_wp_plugin_dependencies_plugin_data','a:0:{}','off');
INSERT INTO `wp_options` VALUES (185,'recently_activated','a:1:{s:51:\"featured-image-from-url/featured-image-from-url.php\";i:1775401202;}','off');
INSERT INTO `wp_options` VALUES (196,'fifu_author','7777777777','off');
INSERT INTO `wp_options` VALUES (197,'fifu_first_activation','','off');
INSERT INTO `wp_options` VALUES (200,'fifu_installed_time','1775396622','auto');
INSERT INTO `wp_options` VALUES (201,'widget_fifu_widget_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (202,'widget_fifu_widget_grid','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (203,'widget_fifu_widget_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (204,'fifu_skip','','auto');
INSERT INTO `wp_options` VALUES (205,'fifu_html_cpt','','auto');
INSERT INTO `wp_options` VALUES (206,'fifu_square_mobile','','auto');
INSERT INTO `wp_options` VALUES (207,'fifu_square_desktop','','auto');
INSERT INTO `wp_options` VALUES (208,'fifu_debug','toggleoff','auto');
INSERT INTO `wp_options` VALUES (209,'fifu_photon','toggleoff','auto');
INSERT INTO `wp_options` VALUES (210,'fifu_cdn_content','toggleoff','auto');
INSERT INTO `wp_options` VALUES (211,'fifu_reset','toggleoff','off');
INSERT INTO `wp_options` VALUES (212,'fifu_enable_default_url','toggleoff','auto');
INSERT INTO `wp_options` VALUES (213,'fifu_fake','toggleoff','off');
INSERT INTO `wp_options` VALUES (214,'fifu_default_url','','auto');
INSERT INTO `wp_options` VALUES (215,'fifu_default_cpt','post,page,product','off');
INSERT INTO `wp_options` VALUES (216,'fifu_pcontent_types','','auto');
INSERT INTO `wp_options` VALUES (217,'fifu_hide_format','','auto');
INSERT INTO `wp_options` VALUES (218,'fifu_hide_type','','auto');
INSERT INTO `wp_options` VALUES (219,'fifu_wc_lbox','toggleon','auto');
INSERT INTO `wp_options` VALUES (220,'fifu_wc_zoom','toggleon','auto');
INSERT INTO `wp_options` VALUES (221,'fifu_hide','toggleoff','auto');
INSERT INTO `wp_options` VALUES (222,'fifu_pcontent_add','toggleoff','auto');
INSERT INTO `wp_options` VALUES (223,'fifu_pcontent_remove','toggleoff','auto');
INSERT INTO `wp_options` VALUES (224,'fifu_get_first','toggleoff','auto');
INSERT INTO `wp_options` VALUES (225,'fifu_ovw_first','toggleoff','auto');
INSERT INTO `wp_options` VALUES (226,'fifu_run_delete_all','toggleoff','off');
INSERT INTO `wp_options` VALUES (227,'fifu_data_clean','toggleoff','off');
INSERT INTO `wp_options` VALUES (228,'fifu_cloud_upload_auto','toggleoff','auto');
INSERT INTO `wp_options` VALUES (229,'fifu_cloud_delete_auto','toggleoff','auto');
INSERT INTO `wp_options` VALUES (230,'fifu_cloud_hotlink','toggleoff','auto');
INSERT INTO `wp_options` VALUES (231,'wp_calendar_block_has_published_posts','','auto');
INSERT INTO `wp_options` VALUES (237,'_site_transient_update_core','O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:65:\"https://downloads.wordpress.org/release/ru_RU/wordpress-6.9.4.zip\";s:6:\"locale\";s:5:\"ru_RU\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:65:\"https://downloads.wordpress.org/release/ru_RU/wordpress-6.9.4.zip\";s:10:\"no_content\";s:0:\"\";s:11:\"new_bundled\";s:0:\"\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.9.4\";s:7:\"version\";s:5:\"6.9.4\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1776285633;s:15:\"version_checked\";s:5:\"6.9.4\";s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (238,'_site_transient_update_plugins','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1776163749;s:8:\"response\";a:0:{}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:2:{s:33:\"classic-editor/classic-editor.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:28:\"w.org/plugins/classic-editor\";s:4:\"slug\";s:14:\"classic-editor\";s:6:\"plugin\";s:33:\"classic-editor/classic-editor.php\";s:11:\"new_version\";s:5:\"1.6.7\";s:3:\"url\";s:45:\"https://wordpress.org/plugins/classic-editor/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/plugin/classic-editor.1.6.7.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-256x256.png?rev=1998671\";s:2:\"1x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-128x128.png?rev=1998671\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:70:\"https://ps.w.org/classic-editor/assets/banner-1544x500.png?rev=1998671\";s:2:\"1x\";s:69:\"https://ps.w.org/classic-editor/assets/banner-772x250.png?rev=1998676\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.9\";}s:51:\"featured-image-from-url/featured-image-from-url.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:37:\"w.org/plugins/featured-image-from-url\";s:4:\"slug\";s:23:\"featured-image-from-url\";s:6:\"plugin\";s:51:\"featured-image-from-url/featured-image-from-url.php\";s:11:\"new_version\";s:5:\"5.3.3\";s:3:\"url\";s:54:\"https://wordpress.org/plugins/featured-image-from-url/\";s:7:\"package\";s:72:\"https://downloads.wordpress.org/plugin/featured-image-from-url.5.3.3.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:76:\"https://ps.w.org/featured-image-from-url/assets/icon-256x256.png?rev=2776609\";s:2:\"1x\";s:76:\"https://ps.w.org/featured-image-from-url/assets/icon-128x128.png?rev=2776609\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:79:\"https://ps.w.org/featured-image-from-url/assets/banner-1544x500.png?rev=2776609\";s:2:\"1x\";s:78:\"https://ps.w.org/featured-image-from-url/assets/banner-772x250.png?rev=2776609\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.6\";}}s:7:\"checked\";a:2:{s:33:\"classic-editor/classic-editor.php\";s:5:\"1.6.7\";s:51:\"featured-image-from-url/featured-image-from-url.php\";s:5:\"5.3.3\";}}','off');
INSERT INTO `wp_options` VALUES (239,'_site_transient_update_themes','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1776163749;s:7:\"checked\";a:5:{s:9:\"pillsneon\";s:5:\"1.1.2\";s:16:\"twentytwentyfive\";s:3:\"1.4\";s:16:\"twentytwentyfour\";s:3:\"1.4\";s:17:\"twentytwentythree\";s:3:\"1.6\";s:15:\"twentytwentytwo\";s:3:\"2.1\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:4:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.4.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.4.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.6.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}s:15:\"twentytwentytwo\";a:6:{s:5:\"theme\";s:15:\"twentytwentytwo\";s:11:\"new_version\";s:3:\"2.1\";s:3:\"url\";s:45:\"https://wordpress.org/themes/twentytwentytwo/\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/theme/twentytwentytwo.2.1.zip\";s:8:\"requires\";s:3:\"5.9\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (240,'service_category_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (242,'fifu_detected_size_266x266x0','a:4:{s:1:\"w\";i:266;s:1:\"h\";i:266;s:1:\"c\";b:0;s:5:\"pages\";a:1:{i:0;s:7:\"unknown\";}}','auto');
INSERT INTO `wp_options` VALUES (243,'fifu_detected_size_full','a:4:{s:1:\"w\";i:0;s:1:\"h\";i:0;s:1:\"c\";b:0;s:5:\"pages\";a:1:{i:0;s:10:\"front page\";}}','auto');
INSERT INTO `wp_options` VALUES (247,'fifu_detected_size_thumbnail','a:4:{s:1:\"w\";i:150;s:1:\"h\";i:150;s:1:\"c\";b:1;s:5:\"pages\";a:2:{i:0;s:7:\"unknown\";i:1;s:10:\"front page\";}}','auto');
INSERT INTO `wp_options` VALUES (251,'fifu_detected_size_medium','a:4:{s:1:\"w\";i:300;s:1:\"h\";i:300;s:1:\"c\";b:0;s:5:\"pages\";a:2:{i:0;s:4:\"page\";i:1;s:7:\"unknown\";}}','auto');
INSERT INTO `wp_options` VALUES (252,'fifu_detected_size_large','a:4:{s:1:\"w\";i:1024;s:1:\"h\";i:1024;s:1:\"c\";b:0;s:5:\"pages\";a:2:{i:0;s:10:\"front page\";i:1;s:7:\"unknown\";}}','auto');
INSERT INTO `wp_options` VALUES (261,'fifu_api_metaout_auth_token','h8ONkRlO','off');
INSERT INTO `wp_options` VALUES (262,'fifu_api_metaout_auth_token_expiration','1775401196','off');
INSERT INTO `wp_options` VALUES (263,'fifu_metadata_counter','6','off');
INSERT INTO `wp_options` VALUES (272,'service_cat_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (279,'_transient_health-check-site-status-result','{\"good\":18,\"recommended\":3,\"critical\":0}','on');
INSERT INTO `wp_options` VALUES (314,'_site_transient_timeout_theme_roots','1776165549','off');
INSERT INTO `wp_options` VALUES (315,'_site_transient_theme_roots','a:5:{s:9:\"pillsneon\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";s:15:\"twentytwentytwo\";s:7:\"/themes\";}','off');
INSERT INTO `wp_options` VALUES (316,'_site_transient_timeout_php_check_79972d1bb4dca8c4422b365acc98fd54','1776768550','off');
INSERT INTO `wp_options` VALUES (317,'_site_transient_php_check_79972d1bb4dca8c4422b365acc98fd54','a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:1;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off');
INSERT INTO `wp_options` VALUES (318,'_transient_doing_cron','1776285632.7921209335327148437500','on');
INSERT INTO `wp_options` VALUES (319,'_site_transient_timeout_wp_theme_files_patterns-917dcf250e44d0d0390b1307b613231b','1776287443','off');
INSERT INTO `wp_options` VALUES (320,'_site_transient_wp_theme_files_patterns-917dcf250e44d0d0390b1307b613231b','a:2:{s:7:\"version\";s:5:\"1.1.2\";s:8:\"patterns\";a:0:{}}','off');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=286 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES (1,2,'_wp_page_template','default');
INSERT INTO `wp_postmeta` VALUES (2,3,'_wp_page_template','default');
INSERT INTO `wp_postmeta` VALUES (3,6,'_edit_lock','1775402096:1');
INSERT INTO `wp_postmeta` VALUES (4,6,'_wp_page_template','page-about-us.php');
INSERT INTO `wp_postmeta` VALUES (5,8,'_edit_lock','1775401236:1');
INSERT INTO `wp_postmeta` VALUES (6,8,'_wp_page_template','page-our-services.php');
INSERT INTO `wp_postmeta` VALUES (7,10,'_edit_lock','1775395024:1');
INSERT INTO `wp_postmeta` VALUES (8,10,'_wp_page_template','page-contacts.php');
INSERT INTO `wp_postmeta` VALUES (9,12,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (10,12,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (11,12,'_menu_item_object_id','12');
INSERT INTO `wp_postmeta` VALUES (12,12,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (13,12,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (14,12,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (15,12,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (16,12,'_menu_item_url','http://pilldevstudio.local/');
INSERT INTO `wp_postmeta` VALUES (18,13,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (19,13,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (20,13,'_menu_item_object_id','10');
INSERT INTO `wp_postmeta` VALUES (21,13,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (22,13,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (23,13,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (24,13,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (25,13,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (27,14,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (28,14,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (29,14,'_menu_item_object_id','8');
INSERT INTO `wp_postmeta` VALUES (30,14,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (31,14,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (32,14,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (33,14,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (34,14,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (36,15,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (37,15,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (38,15,'_menu_item_object_id','6');
INSERT INTO `wp_postmeta` VALUES (39,15,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (40,15,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (41,15,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (42,15,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (43,15,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (45,1,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (46,1,'_wp_trash_meta_time','1775395368');
INSERT INTO `wp_postmeta` VALUES (47,1,'_wp_desired_post_slug','%d0%bf%d1%80%d0%b8%d0%b2%d0%b5%d1%82-%d0%bc%d0%b8%d1%80');
INSERT INTO `wp_postmeta` VALUES (48,1,'_wp_trash_meta_comments_status','a:1:{i:1;s:1:\"1\";}');
INSERT INTO `wp_postmeta` VALUES (50,18,'_wp_attached_file','2026/04/FH3_01-53-56-08-cki6p243.png');
INSERT INTO `wp_postmeta` VALUES (51,18,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:36:\"2026/04/FH3_01-53-56-08-cki6p243.png\";s:8:\"filesize\";i:2589057;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"FH3_01-53-56-08-cki6p243-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:54474;}s:5:\"large\";a:5:{s:4:\"file\";s:37:\"FH3_01-53-56-08-cki6p243-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:560711;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"FH3_01-53-56-08-cki6p243-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:27223;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"FH3_01-53-56-08-cki6p243-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:314031;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:37:\"FH3_01-53-56-08-cki6p243-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1315417;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (52,19,'_wp_attached_file','2026/04/FH3_11-58-14-16-3jvshvrm.png');
INSERT INTO `wp_postmeta` VALUES (53,19,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:36:\"2026/04/FH3_11-58-14-16-3jvshvrm.png\";s:8:\"filesize\";i:3696769;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"FH3_11-58-14-16-3jvshvrm-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:86651;}s:5:\"large\";a:5:{s:4:\"file\";s:37:\"FH3_11-58-14-16-3jvshvrm-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:789408;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"FH3_11-58-14-16-3jvshvrm-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:36956;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"FH3_11-58-14-16-3jvshvrm-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:455517;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:37:\"FH3_11-58-14-16-3jvshvrm-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1775014;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (54,20,'_wp_attached_file','2026/04/FH3_22-00-18-28-27n8gvcm.png');
INSERT INTO `wp_postmeta` VALUES (55,20,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:36:\"2026/04/FH3_22-00-18-28-27n8gvcm.png\";s:8:\"filesize\";i:1648721;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"FH3_22-00-18-28-27n8gvcm-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:29880;}s:5:\"large\";a:5:{s:4:\"file\";s:37:\"FH3_22-00-18-28-27n8gvcm-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:360921;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"FH3_22-00-18-28-27n8gvcm-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20300;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"FH3_22-00-18-28-27n8gvcm-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:187727;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:37:\"FH3_22-00-18-28-27n8gvcm-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:947743;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (56,21,'_wp_attached_file','2026/04/image_day.png');
INSERT INTO `wp_postmeta` VALUES (57,21,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:21:\"2026/04/image_day.png\";s:8:\"filesize\";i:1456729;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"image_day-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:40255;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"image_day-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:391388;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"image_day-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13911;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"image_day-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:227624;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:22:\"image_day-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:872930;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (58,22,'_wp_attached_file','2026/04/image_daywork.png');
INSERT INTO `wp_postmeta` VALUES (59,22,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:25:\"2026/04/image_daywork.png\";s:8:\"filesize\";i:1613969;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"image_daywork-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:48217;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"image_daywork-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:435148;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"image_daywork-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:24920;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"image_daywork-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:253755;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:26:\"image_daywork-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:981127;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (60,23,'_wp_attached_file','2026/04/image_night.png');
INSERT INTO `wp_postmeta` VALUES (61,23,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:23:\"2026/04/image_night.png\";s:8:\"filesize\";i:1554115;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"image_night-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:44424;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"image_night-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:437313;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"image_night-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:24796;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"image_night-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:247380;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:24:\"image_night-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:968418;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (62,24,'_wp_attached_file','2026/04/image_nighthell.png');
INSERT INTO `wp_postmeta` VALUES (63,24,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:27:\"2026/04/image_nighthell.png\";s:8:\"filesize\";i:1619642;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"image_nighthell-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:35328;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"image_nighthell-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:453998;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"image_nighthell-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:17762;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"image_nighthell-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:243998;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:28:\"image_nighthell-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1008779;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (64,25,'_wp_attached_file','2026/04/image_nightwork.png');
INSERT INTO `wp_postmeta` VALUES (65,25,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:27:\"2026/04/image_nightwork.png\";s:8:\"filesize\";i:1362779;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"image_nightwork-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:39779;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"image_nightwork-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:385442;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"image_nightwork-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21535;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"image_nightwork-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:218631;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:28:\"image_nightwork-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:856695;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (66,26,'_wp_attached_file','2026/04/image_nightwork_ntime.png');
INSERT INTO `wp_postmeta` VALUES (67,26,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:33:\"2026/04/image_nightwork_ntime.png\";s:8:\"filesize\";i:1385251;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:33:\"image_nightwork_ntime-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:40905;}s:5:\"large\";a:5:{s:4:\"file\";s:34:\"image_nightwork_ntime-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:395943;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:33:\"image_nightwork_ntime-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22028;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:33:\"image_nightwork_ntime-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:224732;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:34:\"image_nightwork_ntime-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:876040;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (68,27,'_wp_attached_file','2026/04/TWB_0-dsfsdfsdfge-64xfhpbb.png');
INSERT INTO `wp_postmeta` VALUES (69,27,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:2559;s:6:\"height\";i:1439;s:4:\"file\";s:38:\"2026/04/TWB_0-dsfsdfsdfge-64xfhpbb.png\";s:8:\"filesize\";i:2513693;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:38:\"TWB_0-dsfsdfsdfge-64xfhpbb-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:48027;}s:5:\"large\";a:5:{s:4:\"file\";s:39:\"TWB_0-dsfsdfsdfge-64xfhpbb-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:432137;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:38:\"TWB_0-dsfsdfsdfge-64xfhpbb-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:25693;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:38:\"TWB_0-dsfsdfsdfge-64xfhpbb-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:255586;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:39:\"TWB_0-dsfsdfsdfge-64xfhpbb-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:902805;}s:9:\"2048x2048\";a:5:{s:4:\"file\";s:40:\"TWB_0-dsfsdfsdfge-64xfhpbb-2048x1152.png\";s:5:\"width\";i:2048;s:6:\"height\";i:1152;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1523791;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (70,28,'_wp_attached_file','2026/04/TWB_1-dwadaage-ipdhu2rb.png');
INSERT INTO `wp_postmeta` VALUES (71,28,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:2559;s:6:\"height\";i:1439;s:4:\"file\";s:35:\"2026/04/TWB_1-dwadaage-ipdhu2rb.png\";s:8:\"filesize\";i:2019297;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:35:\"TWB_1-dwadaage-ipdhu2rb-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:32542;}s:5:\"large\";a:5:{s:4:\"file\";s:36:\"TWB_1-dwadaage-ipdhu2rb-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:315335;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:35:\"TWB_1-dwadaage-ipdhu2rb-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16608;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:35:\"TWB_1-dwadaage-ipdhu2rb-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:182717;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:36:\"TWB_1-dwadaage-ipdhu2rb-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:684648;}s:9:\"2048x2048\";a:5:{s:4:\"file\";s:37:\"TWB_1-dwadaage-ipdhu2rb-2048x1152.png\";s:5:\"width\";i:2048;s:6:\"height\";i:1152;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1190434;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (72,29,'_wp_attached_file','2026/04/TWB_2-wdadaage-te5pxa24.png');
INSERT INTO `wp_postmeta` VALUES (73,29,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:2559;s:6:\"height\";i:1439;s:4:\"file\";s:35:\"2026/04/TWB_2-wdadaage-te5pxa24.png\";s:8:\"filesize\";i:3798919;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:35:\"TWB_2-wdadaage-te5pxa24-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:55302;}s:5:\"large\";a:5:{s:4:\"file\";s:36:\"TWB_2-wdadaage-te5pxa24-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:593785;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:35:\"TWB_2-wdadaage-te5pxa24-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:27758;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:35:\"TWB_2-wdadaage-te5pxa24-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:346887;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:36:\"TWB_2-wdadaage-te5pxa24-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1265856;}s:9:\"2048x2048\";a:5:{s:4:\"file\";s:37:\"TWB_2-wdadaage-te5pxa24-2048x1152.png\";s:5:\"width\";i:2048;s:6:\"height\";i:1152;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:2171654;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (74,30,'_wp_attached_file','2026/04/YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080.jpg');
INSERT INTO `wp_postmeta` VALUES (75,30,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:68:\"2026/04/YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080.jpg\";s:8:\"filesize\";i:133660;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:68:\"YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4082;}s:5:\"large\";a:5:{s:4:\"file\";s:69:\"YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080-1024x576.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:27881;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:68:\"YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2474;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:68:\"YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17456;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:69:\"YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080-1536x864.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:55111;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (76,31,'_wp_attached_file','2026/04/YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080.jpg');
INSERT INTO `wp_postmeta` VALUES (77,31,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:68:\"2026/04/YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080.jpg\";s:8:\"filesize\";i:109797;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:68:\"YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3202;}s:5:\"large\";a:5:{s:4:\"file\";s:69:\"YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080-1024x576.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21805;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:68:\"YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2027;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:68:\"YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13345;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:69:\"YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080-1536x864.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:45241;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (78,32,'_wp_attached_file','2026/04/YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080.jpg');
INSERT INTO `wp_postmeta` VALUES (79,32,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:68:\"2026/04/YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080.jpg\";s:8:\"filesize\";i:134181;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:68:\"YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3773;}s:5:\"large\";a:5:{s:4:\"file\";s:69:\"YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080-1024x576.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:26162;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:68:\"YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2296;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:68:\"YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16170;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:69:\"YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080-1536x864.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:53972;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (80,33,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (81,33,'_wp_trash_meta_time','1775395816');
INSERT INTO `wp_postmeta` VALUES (82,34,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (83,34,'_wp_trash_meta_time','1775395839');
INSERT INTO `wp_postmeta` VALUES (88,39,'_edit_lock','1775396683:1');
INSERT INTO `wp_postmeta` VALUES (91,39,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (98,39,'fifu_image_url','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (99,39,'_thumbnail_id','44');
INSERT INTO `wp_postmeta` VALUES (100,44,'_wp_attached_file','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (101,44,'_wp_attachment_metadata','a:2:{s:5:\"width\";s:4:\"1920\";s:6:\"height\";s:4:\"1080\";}');
INSERT INTO `wp_postmeta` VALUES (102,45,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (103,45,'_edit_lock','1775396856:1');
INSERT INTO `wp_postmeta` VALUES (106,45,'fifu_image_url','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game2.jpg');
INSERT INTO `wp_postmeta` VALUES (107,45,'_thumbnail_id','46');
INSERT INTO `wp_postmeta` VALUES (108,46,'_wp_attached_file','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game2.jpg');
INSERT INTO `wp_postmeta` VALUES (111,46,'_wp_attachment_metadata','a:2:{s:5:\"width\";s:4:\"1920\";s:6:\"height\";s:4:\"1080\";}');
INSERT INTO `wp_postmeta` VALUES (117,48,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (118,48,'_edit_lock','1775397127:1');
INSERT INTO `wp_postmeta` VALUES (119,51,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (120,51,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (121,51,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (122,51,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (123,51,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (124,51,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (125,51,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (126,51,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (127,51,'_menu_item_orphaned','1775397140');
INSERT INTO `wp_postmeta` VALUES (128,52,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (129,52,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (130,52,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (131,52,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (132,52,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (133,52,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (134,52,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (135,52,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (136,52,'_menu_item_orphaned','1775397193');
INSERT INTO `wp_postmeta` VALUES (137,53,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (138,53,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (139,53,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (140,53,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (141,53,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (142,53,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (143,53,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (144,53,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (145,53,'_menu_item_orphaned','1775397228');
INSERT INTO `wp_postmeta` VALUES (146,54,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (147,54,'_edit_lock','1775675172:1');
INSERT INTO `wp_postmeta` VALUES (148,54,'fifu_image_url','/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (149,54,'_thumbnail_id','30');
INSERT INTO `wp_postmeta` VALUES (150,55,'_wp_attached_file','/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (151,56,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (152,56,'_edit_lock','1775674123:1');
INSERT INTO `wp_postmeta` VALUES (153,56,'fifu_image_url','/wp-content/themes/pillsneon/images/game2.jpg');
INSERT INTO `wp_postmeta` VALUES (154,56,'_thumbnail_id','19');
INSERT INTO `wp_postmeta` VALUES (155,57,'_wp_attached_file','/wp-content/themes/pillsneon/images/game2.jpg');
INSERT INTO `wp_postmeta` VALUES (156,58,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (157,58,'_edit_lock','1775669437:1');
INSERT INTO `wp_postmeta` VALUES (158,58,'fifu_image_url','/wp-content/themes/pillsneon/images/game3.png');
INSERT INTO `wp_postmeta` VALUES (159,58,'_thumbnail_id','19');
INSERT INTO `wp_postmeta` VALUES (160,59,'_wp_attached_file','/wp-content/themes/pillsneon/images/game3.png');
INSERT INTO `wp_postmeta` VALUES (161,60,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (162,60,'_edit_lock','1775669341:1');
INSERT INTO `wp_postmeta` VALUES (163,60,'fifu_image_url','/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (164,60,'_thumbnail_id','30');
INSERT INTO `wp_postmeta` VALUES (165,61,'_wp_attached_file','/wp-content/themes/pillsneon/images/game1.png');
INSERT INTO `wp_postmeta` VALUES (166,62,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (167,62,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (168,62,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (169,62,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (170,62,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (171,62,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (172,62,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (173,62,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (174,62,'_menu_item_orphaned','1775397546');
INSERT INTO `wp_postmeta` VALUES (175,63,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (176,63,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (177,63,'_menu_item_object_id','6');
INSERT INTO `wp_postmeta` VALUES (178,63,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (179,63,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (180,63,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (181,63,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (182,63,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (183,63,'_menu_item_orphaned','1775397583');
INSERT INTO `wp_postmeta` VALUES (184,64,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (185,64,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (186,64,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (187,64,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (188,64,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (189,64,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (190,64,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (191,64,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (192,64,'_menu_item_orphaned','1775397653');
INSERT INTO `wp_postmeta` VALUES (193,65,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (194,65,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (195,65,'_menu_item_object_id','10');
INSERT INTO `wp_postmeta` VALUES (196,65,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (197,65,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (198,65,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (199,65,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (200,65,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (201,65,'_menu_item_orphaned','1775397653');
INSERT INTO `wp_postmeta` VALUES (202,66,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (203,66,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (204,66,'_menu_item_object_id','8');
INSERT INTO `wp_postmeta` VALUES (205,66,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (206,66,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (207,66,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (208,66,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (209,66,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (210,66,'_menu_item_orphaned','1775397654');
INSERT INTO `wp_postmeta` VALUES (211,67,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (212,67,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (213,67,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (214,67,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (215,67,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (216,67,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (217,67,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (218,67,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (219,67,'_menu_item_orphaned','1775397665');
INSERT INTO `wp_postmeta` VALUES (220,68,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (221,68,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (222,68,'_menu_item_object_id','10');
INSERT INTO `wp_postmeta` VALUES (223,68,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (224,68,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (225,68,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (226,68,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (227,68,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (228,68,'_menu_item_orphaned','1775397665');
INSERT INTO `wp_postmeta` VALUES (229,69,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (230,69,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (231,69,'_menu_item_object_id','8');
INSERT INTO `wp_postmeta` VALUES (232,69,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (233,69,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (234,69,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (235,69,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (236,69,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (237,69,'_menu_item_orphaned','1775397665');
INSERT INTO `wp_postmeta` VALUES (238,71,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (239,71,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (240,71,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (241,71,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (242,71,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (243,71,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (244,71,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (245,71,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (246,71,'_menu_item_orphaned','1775397849');
INSERT INTO `wp_postmeta` VALUES (256,73,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (257,73,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (258,73,'_menu_item_object_id','48');
INSERT INTO `wp_postmeta` VALUES (259,73,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (260,73,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (261,73,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (262,73,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (263,73,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (264,73,'_menu_item_orphaned','1775397871');
INSERT INTO `wp_postmeta` VALUES (265,74,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (266,74,'_edit_lock','1775674070:1');
INSERT INTO `wp_postmeta` VALUES (267,75,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (268,75,'_edit_lock','1775673818:1');
INSERT INTO `wp_postmeta` VALUES (269,48,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (270,48,'_wp_trash_meta_time','1775401259');
INSERT INTO `wp_postmeta` VALUES (271,48,'_wp_desired_post_slug','48-2');
INSERT INTO `wp_postmeta` VALUES (272,6,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (273,39,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (274,39,'_wp_trash_meta_time','1775402395');
INSERT INTO `wp_postmeta` VALUES (275,39,'_wp_desired_post_slug','our-first-game');
INSERT INTO `wp_postmeta` VALUES (276,45,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (277,45,'_wp_trash_meta_time','1775402396');
INSERT INTO `wp_postmeta` VALUES (278,45,'_wp_desired_post_slug','game-design');
INSERT INTO `wp_postmeta` VALUES (279,75,'_thumbnail_id','22');
INSERT INTO `wp_postmeta` VALUES (280,74,'_thumbnail_id','27');
INSERT INTO `wp_postmeta` VALUES (281,12,'_wp_old_date','2026-04-05');
INSERT INTO `wp_postmeta` VALUES (282,15,'_wp_old_date','2026-04-05');
INSERT INTO `wp_postmeta` VALUES (283,14,'_wp_old_date','2026-04-05');
INSERT INTO `wp_postmeta` VALUES (284,13,'_wp_old_date','2026-04-05');
INSERT INTO `wp_postmeta` VALUES (285,54,'_wp_old_slug','project-neon-shadows');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES (1,1,'2026-04-05 15:48:28','2026-04-05 12:48:28','<!-- wp:paragraph -->\n<p>Добро пожаловать в WordPress. Это ваша первая запись. Отредактируйте или удалите ее, затем начинайте создавать!</p>\n<!-- /wp:paragraph -->','Привет, мир!','','trash','open','open','','%d0%bf%d1%80%d0%b8%d0%b2%d0%b5%d1%82-%d0%bc%d0%b8%d1%80__trashed','','','2026-04-05 16:22:48','2026-04-05 13:22:48','',0,'http://pilldevstudio.local/?p=1',0,'post','',1);
INSERT INTO `wp_posts` VALUES (2,1,'2026-04-05 15:48:28','2026-04-05 12:48:28','<!-- wp:paragraph -->\n<p>Это пример страницы. От записей в блоге она отличается тем, что остаётся на одном месте и отображается в меню сайта (в большинстве тем). На странице &laquo;Детали&raquo; владельцы сайтов обычно рассказывают о себе потенциальным посетителям. Например, так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>Привет! Днём я курьер, а вечером &#8212; подающий надежды актёр. Это мой блог. Я живу в Ростове-на-Дону, люблю своего пса Джека и пинаколаду. (И ещё попадать под дождь.)</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...или так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>Компания &laquo;Штучки XYZ&raquo; была основана в 1971 году и с тех пор производит качественные штучки. Компания находится в Готэм-сити, имеет штат из более чем 2000 сотрудников и приносит много пользы жителям Готэма.</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>Перейдите <a href=\"http://pilldevstudio.local/wp-admin/\">в консоль</a>, чтобы удалить эту страницу и создать новые. Успехов!</p>\n<!-- /wp:paragraph -->','Пример страницы','','publish','closed','open','','sample-page','','','2026-04-05 15:48:28','2026-04-05 12:48:28','',0,'http://pilldevstudio.local/?page_id=2',0,'page','',0);
INSERT INTO `wp_posts` VALUES (3,1,'2026-04-05 15:48:28','2026-04-05 12:48:28','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Кто мы</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Наш адрес сайта: http://pilldevstudio.local.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Комментарии</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если посетитель оставляет комментарий на сайте, мы собираем данные указанные в форме комментария, а также IP адрес посетителя и данные user-agent браузера с целью определения спама.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Анонимизированная строка создаваемая из вашего адреса email (\"хеш\") может предоставляться сервису Gravatar, чтобы определить используете ли вы его. Политика конфиденциальности Gravatar доступна здесь: https://automattic.com/privacy/ . После одобрения комментария ваше изображение профиля будет видимым публично в контексте вашего комментария.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Медиафайлы</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы зарегистрированный пользователь и загружаете фотографии на сайт, вам возможно следует избегать загрузки изображений с метаданными EXIF, так как они могут содержать данные вашего месторасположения по GPS. Посетители могут извлечь эту информацию скачав изображения с сайта.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Куки</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы оставляете комментарий на нашем сайте, вы можете включить сохранение вашего имени, адреса email и вебсайта в куки. Это делается для вашего удобства, чтобы не заполнять данные снова при повторном комментировании. Эти куки хранятся в течение одного года.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Если у вас есть учетная запись на сайте и вы войдете в неё, мы установим временный куки для определения поддержки куки вашим браузером, куки не содержит никакой личной информации и удаляется при закрытии вашего браузера.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>При входе в учетную запись мы также устанавливаем несколько куки с данными входа и настройками экрана. Куки входа хранятся в течение двух дней, куки с настройками экрана - год. Если вы выберете возможность \"Запомнить меня\", данные о входе будут сохраняться в течение двух недель. При выходе из учетной записи куки входа будут удалены.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>При редактировании или публикации статьи в браузере будет сохранен дополнительный куки, он не содержит персональных данных и содержит только ID записи отредактированной вами, истекает через 1 день.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Встраиваемое содержимое других вебсайтов</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Статьи на этом сайте могут включать встраиваемое содержимое (например видео, изображения, статьи и др.), подобное содержимое ведет себя так же, как если бы посетитель зашел на другой сайт.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Эти сайты могут собирать данные о вас, использовать куки, внедрять дополнительное отслеживание третьей стороной и следить за вашим взаимодействием с внедренным содержимым, включая отслеживание взаимодействия, если у вас есть учетная запись и вы авторизовались на том сайте.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">С кем мы делимся вашими данными</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы запросите сброс пароля, ваш IP будет указан в email-сообщении о сбросе.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Как долго мы храним ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы оставляете комментарий, то сам комментарий и его метаданные сохраняются неопределенно долго. Это делается для того, чтобы определять и одобрять последующие комментарии автоматически, вместо помещения их в очередь на одобрение.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Для пользователей с регистрацией на нашем сайте мы храним ту личную информацию, которую они указывают в своем профиле. Все пользователи могут видеть, редактировать или удалить свою информацию из профиля в любое время (кроме имени пользователя). Администрация вебсайта также может видеть и изменять эту информацию.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Какие у вас права на ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>При наличии учетной записи на сайте или если вы оставляли комментарии, то вы можете запросить файл экспорта персональных данных, которые мы сохранили о вас, включая предоставленные вами данные. Вы также можете запросить удаление этих данных, это не включает данные, которые мы обязаны хранить в административных целях, по закону или целях безопасности.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Куда отправляются ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Комментарии посетителей могут проверяться автоматизированной службой обнаружения спама.</p>\n<!-- /wp:paragraph -->\n','Политика конфиденциальности','','draft','closed','open','','privacy-policy','','','2026-04-05 15:48:28','2026-04-05 12:48:28','',0,'http://pilldevstudio.local/?page_id=3',0,'page','',0);
INSERT INTO `wp_posts` VALUES (4,0,'2026-04-05 15:48:42','2026-04-05 12:48:42','<!-- wp:page-list /-->','Навигация','','publish','closed','closed','','navigation','','','2026-04-05 15:48:42','2026-04-05 12:48:42','',0,'http://pilldevstudio.local/navigation/',0,'wp_navigation','',0);
INSERT INTO `wp_posts` VALUES (6,1,'2026-04-05 16:15:15','2026-04-05 13:15:15','','О нас','','publish','closed','closed','','%d0%be-%d0%bd%d0%b0%d1%81','','','2026-04-05 18:17:17','2026-04-05 15:17:17','',0,'http://pilldevstudio.local/?page_id=6',0,'page','',0);
INSERT INTO `wp_posts` VALUES (7,1,'2026-04-05 16:15:11','2026-04-05 13:15:11','','О нас','','inherit','closed','closed','','6-revision-v1','','','2026-04-05 16:15:11','2026-04-05 13:15:11','',6,'http://pilldevstudio.local/?p=7',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (8,1,'2026-04-05 16:15:56','2026-04-05 13:15:56','','Наши услуги','','publish','closed','closed','','%d0%bd%d0%b0%d1%88%d0%b8-%d1%83%d1%81%d0%bb%d1%83%d0%b3%d0%b8','','','2026-04-05 16:15:56','2026-04-05 13:15:56','',0,'http://pilldevstudio.local/?page_id=8',0,'page','',0);
INSERT INTO `wp_posts` VALUES (9,1,'2026-04-05 16:15:48','2026-04-05 13:15:48','','Наши услуги','','inherit','closed','closed','','8-revision-v1','','','2026-04-05 16:15:48','2026-04-05 13:15:48','',8,'http://pilldevstudio.local/?p=9',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (10,1,'2026-04-05 16:16:36','2026-04-05 13:16:36','','Контакты','','publish','closed','closed','','%d0%ba%d0%be%d0%bd%d1%82%d0%b0%d0%ba%d1%82%d1%8b','','','2026-04-05 16:16:36','2026-04-05 13:16:36','',0,'http://pilldevstudio.local/?page_id=10',0,'page','',0);
INSERT INTO `wp_posts` VALUES (11,1,'2026-04-05 16:16:32','2026-04-05 13:16:32','','Контакты','','inherit','closed','closed','','10-revision-v1','','','2026-04-05 16:16:32','2026-04-05 13:16:32','',10,'http://pilldevstudio.local/?p=11',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (12,1,'2026-04-08 20:26:05','2026-04-05 13:18:43','','Главная','','publish','closed','closed','','%d0%b3%d0%bb%d0%b0%d0%b2%d0%bd%d0%b0%d1%8f','','','2026-04-08 20:26:05','2026-04-08 17:26:05','',0,'http://pilldevstudio.local/?p=12',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (13,1,'2026-04-08 20:26:05','2026-04-05 13:18:43',' ','','','publish','closed','closed','','13','','','2026-04-08 20:26:05','2026-04-08 17:26:05','',0,'http://pilldevstudio.local/?p=13',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (14,1,'2026-04-08 20:26:05','2026-04-05 13:18:43',' ','','','publish','closed','closed','','14','','','2026-04-08 20:26:05','2026-04-08 17:26:05','',0,'http://pilldevstudio.local/?p=14',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (15,1,'2026-04-08 20:26:05','2026-04-05 13:18:43',' ','','','publish','closed','closed','','15','','','2026-04-08 20:26:05','2026-04-08 17:26:05','',0,'http://pilldevstudio.local/?p=15',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (16,1,'2026-04-05 16:22:48','2026-04-05 13:22:48','<!-- wp:paragraph -->\n<p>Добро пожаловать в WordPress. Это ваша первая запись. Отредактируйте или удалите ее, затем начинайте создавать!</p>\n<!-- /wp:paragraph -->','Привет, мир!','','inherit','closed','closed','','1-revision-v1','','','2026-04-05 16:22:48','2026-04-05 13:22:48','',1,'http://pilldevstudio.local/?p=16',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (18,1,'2026-04-05 16:28:32','2026-04-05 13:28:32','','FH3_01-53-56-08-cki6p243','','inherit','open','closed','','fh3_01-53-56-08-cki6p243','','','2026-04-05 17:56:08','2026-04-05 14:56:08','',56,'http://pilldevstudio.local/wp-content/uploads/2026/04/FH3_01-53-56-08-cki6p243.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (19,1,'2026-04-05 16:28:33','2026-04-05 13:28:33','','FH3_11-58-14-16-3jvshvrm','','inherit','open','closed','','fh3_11-58-14-16-3jvshvrm','','','2026-04-05 17:56:08','2026-04-05 14:56:08','',56,'http://pilldevstudio.local/wp-content/uploads/2026/04/FH3_11-58-14-16-3jvshvrm.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (20,1,'2026-04-05 16:28:35','2026-04-05 13:28:35','','FH3_22-00-18-28-27n8gvcm','','inherit','open','closed','','fh3_22-00-18-28-27n8gvcm','','','2026-04-05 17:56:08','2026-04-05 14:56:08','',56,'http://pilldevstudio.local/wp-content/uploads/2026/04/FH3_22-00-18-28-27n8gvcm.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (21,1,'2026-04-05 16:28:36','2026-04-05 13:28:36','','image_day','','inherit','open','closed','','image_day','','','2026-04-05 16:28:36','2026-04-05 13:28:36','',0,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_day.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (22,1,'2026-04-05 16:28:37','2026-04-05 13:28:37','','image_daywork','','inherit','open','closed','','image_daywork','','','2026-04-05 16:28:37','2026-04-05 13:28:37','',0,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_daywork.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (23,1,'2026-04-05 16:28:38','2026-04-05 13:28:38','','image_night','','inherit','open','closed','','image_night','','','2026-04-05 16:28:38','2026-04-05 13:28:38','',0,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_night.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (24,1,'2026-04-05 16:28:39','2026-04-05 13:28:39','','image_nighthell','','inherit','open','closed','','image_nighthell','','','2026-04-05 17:57:27','2026-04-05 14:57:27','',75,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_nighthell.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (25,1,'2026-04-05 16:28:40','2026-04-05 13:28:40','','image_nightwork','','inherit','open','closed','','image_nightwork','','','2026-04-05 17:57:27','2026-04-05 14:57:27','',75,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_nightwork.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (26,1,'2026-04-05 16:28:42','2026-04-05 13:28:42','','image_nightwork_ntime','','inherit','open','closed','','image_nightwork_ntime','','','2026-04-05 17:57:27','2026-04-05 14:57:27','',75,'http://pilldevstudio.local/wp-content/uploads/2026/04/image_nightwork_ntime.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (27,1,'2026-04-05 16:28:43','2026-04-05 13:28:43','','TWB_0 dsfsdfsdfge-64xfhpbb','','inherit','open','closed','','twb_0-dsfsdfsdfge-64xfhpbb','','','2026-04-05 17:57:02','2026-04-05 14:57:02','',74,'http://pilldevstudio.local/wp-content/uploads/2026/04/TWB_0-dsfsdfsdfge-64xfhpbb.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (28,1,'2026-04-05 16:28:45','2026-04-05 13:28:45','','TWB_1 dwadaage-ipdhu2rb','','inherit','open','closed','','twb_1-dwadaage-ipdhu2rb','','','2026-04-05 17:57:02','2026-04-05 14:57:02','',74,'http://pilldevstudio.local/wp-content/uploads/2026/04/TWB_1-dwadaage-ipdhu2rb.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (29,1,'2026-04-05 16:28:47','2026-04-05 13:28:47','','TWB_2 wdadaage-te5pxa24','','inherit','open','closed','','twb_2-wdadaage-te5pxa24','','','2026-04-05 17:57:02','2026-04-05 14:57:02','',74,'http://pilldevstudio.local/wp-content/uploads/2026/04/TWB_2-wdadaage-te5pxa24.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (30,1,'2026-04-05 16:28:50','2026-04-05 13:28:50','','YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080','','inherit','open','closed','','ynh_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f-1920x1080','','','2026-04-05 17:56:35','2026-04-05 14:56:35','',54,'http://pilldevstudio.local/wp-content/uploads/2026/04/YnH_0_0dc2f90f5dcd9daa348a7bb05edecdd167574a4f.1920x1080.jpg',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (31,1,'2026-04-05 16:28:50','2026-04-05 13:28:50','','YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080','','inherit','open','closed','','ynh_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5-1920x1080','','','2026-04-05 17:56:35','2026-04-05 14:56:35','',54,'http://pilldevstudio.local/wp-content/uploads/2026/04/YnH_1_d05fe3f101a07a39fb8327b6302c00bbd9f817e5.1920x1080.jpg',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (32,1,'2026-04-05 16:28:50','2026-04-05 13:28:50','','YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080','','inherit','open','closed','','ynh_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d-1920x1080','','','2026-04-05 17:56:35','2026-04-05 14:56:35','',54,'http://pilldevstudio.local/wp-content/uploads/2026/04/YnH_2_f9da8fd2f3c9b6056b2836ceee03953e87284e0d.1920x1080.jpg',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (33,1,'2026-04-05 16:30:16','2026-04-05 13:30:16','{\n    \"pillsneon::pillsneon_social_vk\": {\n        \"value\": \"http://example.com/vk\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-04-05 13:30:16\"\n    },\n    \"pillsneon::pillsneon_social_tg\": {\n        \"value\": \"http://example.com/tg\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-04-05 13:30:16\"\n    },\n    \"pillsneon::pillsneon_social_steam\": {\n        \"value\": \"http://example.com/steam\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-04-05 13:30:16\"\n    },\n    \"pillsneon::pillsneon_social_itch\": {\n        \"value\": \"http://example.com/itch\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-04-05 13:30:16\"\n    }\n}','','','trash','closed','closed','','297d8ed2-18d6-4d44-be51-04085a403b99','','','2026-04-05 16:30:16','2026-04-05 13:30:16','',0,'http://pilldevstudio.local/297d8ed2-18d6-4d44-be51-04085a403b99/',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (34,1,'2026-04-05 16:30:39','2026-04-05 13:30:39','{\n    \"blogdescription\": {\n        \"value\": \"\\u0414\\u0435\\u043b\\u0430\\u044e \\u0430\\u0442\\u043c\\u043e\\u0441\\u0444\\u0435\\u0440\\u043d\\u044b\\u0435 \\u0438\\u0433\\u0440\\u044b\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-04-05 13:30:39\"\n    }\n}','','','trash','closed','closed','','d0145b71-98d3-45bc-9cbe-1d8eb4ceec0d','','','2026-04-05 16:30:39','2026-04-05 13:30:39','',0,'http://pilldevstudio.local/d0145b71-98d3-45bc-9cbe-1d8eb4ceec0d/',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (39,1,'2026-04-05 16:44:28','2026-04-05 13:44:28','','Our First Game','Our first amazing game.','trash','open','open','','our-first-game__trashed','','','2026-04-05 18:19:55','2026-04-05 15:19:55','',0,'https://pilldevstudio.local/?p=39',0,'post','',0);
INSERT INTO `wp_posts` VALUES (40,1,'2026-04-05 16:44:28','2026-04-05 13:44:28','','Our First Game','Our first amazing game.','inherit','closed','closed','','39-revision-v1','','','2026-04-05 16:44:28','2026-04-05 13:44:28','',39,'https://pilldevstudio.local/?p=40',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (43,1,'2026-04-05 16:47:02','2026-04-05 13:47:02','','Our First Game','Our first amazing game.','inherit','closed','closed','','39-autosave-v1','','','2026-04-05 16:47:02','2026-04-05 13:47:02','',39,'https://pilldevstudio.local/?p=43',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (44,7777777777,'2026-04-05 18:47:04','2026-04-05 18:47:04','','','','inherit','open','open','','','','','2026-04-05 18:47:04','2026-04-05 18:47:04','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game1.png',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (45,1,'2026-04-05 16:47:58','2026-04-05 13:47:58','','Game Design','We create amazing game designs.','trash','open','open','','game-design__trashed','','','2026-04-05 18:19:56','2026-04-05 15:19:56','',0,'https://pilldevstudio.local/?p=45',0,'post','',0);
INSERT INTO `wp_posts` VALUES (46,7777777777,'2026-04-05 18:47:58','2026-04-05 18:47:58','','','','inherit','open','open','','','','','2026-04-05 18:47:58','2026-04-05 18:47:58','http://pilldevstudio.local/wp-content/themes/pillsneon/images/game2.jpg',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (47,1,'2026-04-05 16:47:58','2026-04-05 13:47:58','','Game Design','We create amazing game designs.','inherit','closed','closed','','45-revision-v1','','','2026-04-05 16:47:58','2026-04-05 13:47:58','',45,'https://pilldevstudio.local/?p=47',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (48,1,'2026-04-05 16:51:23','2026-04-05 13:51:23','','Интерьерные студии','','trash','closed','closed','','48-2__trashed','','','2026-04-05 18:00:59','2026-04-05 15:00:59','',0,'https://pilldevstudio.local/?page_id=48',0,'page','',0);
INSERT INTO `wp_posts` VALUES (49,1,'2026-04-05 16:51:23','2026-04-05 13:51:23','','','','inherit','closed','closed','','48-revision-v1','','','2026-04-05 16:51:23','2026-04-05 13:51:23','',48,'https://pilldevstudio.local/?p=49',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (50,1,'2026-04-05 16:52:07','2026-04-05 13:52:07','','Interior Studios','','inherit','closed','closed','','48-revision-v1','','','2026-04-05 16:52:07','2026-04-05 13:52:07','',48,'https://pilldevstudio.local/?p=50',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (51,1,'2026-04-05 16:52:20','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 16:52:20','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=51',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (52,1,'2026-04-05 16:53:13','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 16:53:13','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=52',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (53,1,'2026-04-05 16:53:48','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 16:53:48','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=53',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (54,1,'2026-04-05 16:56:41','2026-04-05 13:56:41','<div class=\"bubbles scrolled-down has-groups has-sticky-dates\">\r\n<div class=\"scrollable scrollable-y\">\r\n<div class=\"bubbles-inner has-rights\"><section class=\"bubbles-date-group\">\r\n<div class=\"bubbles-group bubbles-group-last\">\r\n<div class=\"bubble hide-name is-in can-have-tail is-group-first is-group-last\" data-mid=\"383849\" data-peer-id=\"883116560\" data-timestamp=\"1775673699\">\r\n<div class=\"bubble-content-wrapper\">\r\n<div class=\"bubble-content\">\r\n<div class=\"message spoilers-container\" dir=\"auto\"><span class=\"translatable-message\">Это <strong>survival-horror</strong> от первого лица, где вам нужно выжить, находясь в одном заброшенном колледже с одним из выбранных вами яндере, попутно решая загадки и собирая предметы, что являются уникальными для каждого антагониста. Задача - сбежать из колледжа, либо добиться расположения яндере и выжить.</span></div>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</section></div>\r\n</div>\r\n</div>\r\n<div class=\"chat-input chat-input-main\">\r\n<div class=\"chat-input-container chat-input-main-container\">\r\n<div class=\"rows-wrapper-wrapper\">\r\n<div class=\"rows-wrapper chat-input-wrapper chat-input-main-wrapper chat-rows-wrapper\">\r\n<div class=\"reply-wrapper rows-wrapper-row\">\r\n<div class=\"btn-menu\"><form>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n</form><form>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n</form></div>\r\n<div class=\"btn-menu\"><form>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n</form><form>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n<div class=\"btn-menu-item rp-overflow has-checkbox\">\r\n<div class=\"checkbox-box\"></div>\r\n</div>\r\n</form></div>\r\n</div>\r\n<div class=\"new-message-wrapper rows-wrapper-row\" data-offset=\"commands\">\r\n<div class=\"input-message-container\"></div>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</div>','Yoko no Hanashi','Киберпанк-платформер с захватывающим сюжетом','publish','closed','closed','','yoko-no-hanashi','','','2026-04-08 21:51:16','2026-04-08 18:51:16','',0,'https://pilldevstudio.local/?post_type=game&#038;p=54',0,'game','',0);
INSERT INTO `wp_posts` VALUES (55,7777777777,'2026-04-05 18:57:54','2026-04-05 18:57:54','','','','inherit','open','open','','','','','2026-04-05 18:57:54','2026-04-05 18:57:54','/wp-content/themes/pillsneon/images/game1.png',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (56,1,'2026-04-05 16:58:10','2026-04-05 13:58:10','Фанатский ремейк и полное переосмысление оригинальной игры <em class=\"eujQNb\" data-sfc-root=\"c\" data-sfc-cb=\"\" data-complete=\"true\" data-processed=\"true\">Final Hours 3.</em>','Final Hours 3: REDUX','Фанатский ремейк и полное переосмысление оригинальной игры Final Hours 3','publish','closed','closed','','cyber-pulse','','','2026-04-08 21:46:12','2026-04-08 18:46:12','',0,'https://pilldevstudio.local/?post_type=game&#038;p=56',0,'game','',0);
INSERT INTO `wp_posts` VALUES (57,7777777777,'2026-04-05 18:58:10','2026-04-05 18:58:10','','','','inherit','open','open','','','','','2026-04-05 18:58:10','2026-04-05 18:58:10','/wp-content/themes/pillsneon/images/game2.jpg',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (58,1,'2026-04-05 16:58:32','2026-04-05 13:58:32','','Разработка под ключ','Полный цикл создания игры от идеи до релиза.','publish','closed','closed','','turnkey-development','','','2026-04-08 20:31:55','2026-04-08 17:31:55','',0,'https://pilldevstudio.local/?post_type=pills_service&#038;p=58',0,'pills_service','',0);
INSERT INTO `wp_posts` VALUES (59,7777777777,'2026-04-05 18:58:32','2026-04-05 18:58:32','','','','inherit','open','open','','','','','2026-04-05 18:58:32','2026-04-05 18:58:32','/wp-content/themes/pillsneon/images/game3.png',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (60,1,'2026-04-05 16:58:48','2026-04-05 13:58:48','','Арт и Анимация','Создание персонажей, окружения и спецэффектов.','publish','closed','closed','','art-and-animation','','','2026-04-08 20:31:19','2026-04-08 17:31:19','',0,'https://pilldevstudio.local/?post_type=pills_service&#038;p=60',0,'pills_service','',0);
INSERT INTO `wp_posts` VALUES (61,7777777777,'2026-04-05 18:58:48','2026-04-05 18:58:48','','','','inherit','open','open','','','','','2026-04-05 18:58:48','2026-04-05 18:58:48','/wp-content/themes/pillsneon/images/game1.png',0,'',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (62,1,'2026-04-05 16:59:06','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 16:59:06','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=62',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (63,1,'2026-04-05 16:59:43','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 16:59:43','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=63',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (64,1,'2026-04-05 17:00:53','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:00:53','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=64',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (65,1,'2026-04-05 17:00:53','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:00:53','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=65',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (66,1,'2026-04-05 17:00:53','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:00:53','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=66',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (67,1,'2026-04-05 17:01:05','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:01:05','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=67',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (68,1,'2026-04-05 17:01:05','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:01:05','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=68',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (69,1,'2026-04-05 17:01:05','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:01:05','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=69',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (70,1,'2026-04-05 17:03:44','2026-04-05 14:03:44','','Интерьерные студии','','inherit','closed','closed','','48-revision-v1','','','2026-04-05 17:03:44','2026-04-05 14:03:44','',48,'https://pilldevstudio.local/?p=70',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (71,1,'2026-04-05 17:04:09','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:04:09','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=71',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (73,1,'2026-04-05 17:04:31','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-04-05 17:04:31','0000-00-00 00:00:00','',0,'https://pilldevstudio.local/?p=73',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (74,1,'2026-04-05 17:57:04','2026-04-05 14:57:04','Фан-хоррор по мотивам серии «Five Nights at Freddy\'s», разработанный студией Error 404 в котором игроки управляют персонажем по имени Генри Эмили, стремясь выжить до 6 утра.','The Week Before','Фан-хоррор по мотивам серии «Five Nights at Freddy\'s»','publish','closed','closed','','the-week-before','','','2026-04-08 21:50:08','2026-04-08 18:50:08','',0,'https://pilldevstudio.local/?post_type=game&#038;p=74',0,'game','',0);
INSERT INTO `wp_posts` VALUES (75,1,'2026-04-05 17:57:29','2026-04-05 14:57:29','<div class=\"formatted_description user_formatted\">\r\n\r\n<strong>Почувствуйте, каково это - быть неигровым персонажем</strong>.\r\n\r\n<em>Жизнь неигрового персонажа чем-то напоминает реальную жизнь... они обе <del>отвратительны</del> могут быть скучными и однообразными...</em>\r\n\r\n</div>','Non Playable Character','Почувствуйте, каково это - быть неигровым персонажем','publish','closed','closed','','non-playable-character','','','2026-04-08 21:45:56','2026-04-08 18:45:56','',0,'https://pilldevstudio.local/?post_type=game&#038;p=75',0,'game','',0);
INSERT INTO `wp_posts` VALUES (77,1,'2026-04-08 21:41:07','2026-04-08 18:41:07','','Yoko no Hanashi','Киберпанк-платформер с захватывающим сюжетом.','inherit','closed','closed','','54-autosave-v1','','','2026-04-08 21:41:07','2026-04-08 18:41:07','',54,'http://pilldevstudio.local/?p=77',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (78,1,'2026-04-08 21:45:11','2026-04-08 18:45:11','','Final Hours 3: REDUX','','inherit','closed','closed','','56-autosave-v1','','','2026-04-08 21:45:11','2026-04-08 18:45:11','',56,'http://pilldevstudio.local/?p=78',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (79,1,'2026-04-08 21:49:54','2026-04-08 18:49:54','Фан-хоррор по мотивам серии «Five Nights at Freddy\'s», разработанный студией Error 404 и размещенный на Game Jolt, в котором игроки управляют персонажем по имени Генри Эмили, стремясь выжить до 6 утра.','The Week Before','','inherit','closed','closed','','74-autosave-v1','','','2026-04-08 21:49:54','2026-04-08 18:49:54','',74,'http://pilldevstudio.local/?p=79',0,'revision','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES (1,1,0);
INSERT INTO `wp_term_relationships` VALUES (12,2,0);
INSERT INTO `wp_term_relationships` VALUES (13,2,0);
INSERT INTO `wp_term_relationships` VALUES (14,2,0);
INSERT INTO `wp_term_relationships` VALUES (15,2,0);
INSERT INTO `wp_term_relationships` VALUES (39,1,0);
INSERT INTO `wp_term_relationships` VALUES (39,5,0);
INSERT INTO `wp_term_relationships` VALUES (45,6,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES (1,1,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (2,2,'nav_menu','',0,4);
INSERT INTO `wp_term_taxonomy` VALUES (3,3,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (4,4,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (5,5,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (6,6,'category','',0,0);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES (1,'Гейм-дизайн','%d0%b3%d0%b5%d0%b9%d0%bc-%d0%b4%d0%b8%d0%b7%d0%b0%d0%b9%d0%bd',0);
INSERT INTO `wp_terms` VALUES (2,'Main Menu','main-menu',0);
INSERT INTO `wp_terms` VALUES (3,'Разработка','%d1%80%d0%b0%d0%b7%d1%80%d0%b0%d0%b1%d0%be%d1%82%d0%ba%d0%b0',0);
INSERT INTO `wp_terms` VALUES (4,'Дизайн','%d0%b4%d0%b8%d0%b7%d0%b0%d0%b9%d0%bd',0);
INSERT INTO `wp_terms` VALUES (5,'gallery','gallery',0);
INSERT INTO `wp_terms` VALUES (6,'services','services',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES (1,1,'nickname','ineedmypills');
INSERT INTO `wp_usermeta` VALUES (2,1,'first_name','');
INSERT INTO `wp_usermeta` VALUES (3,1,'last_name','');
INSERT INTO `wp_usermeta` VALUES (4,1,'description','');
INSERT INTO `wp_usermeta` VALUES (5,1,'rich_editing','true');
INSERT INTO `wp_usermeta` VALUES (6,1,'syntax_highlighting','true');
INSERT INTO `wp_usermeta` VALUES (7,1,'comment_shortcuts','false');
INSERT INTO `wp_usermeta` VALUES (8,1,'admin_color','coffee');
INSERT INTO `wp_usermeta` VALUES (9,1,'use_ssl','0');
INSERT INTO `wp_usermeta` VALUES (10,1,'show_admin_bar_front','true');
INSERT INTO `wp_usermeta` VALUES (11,1,'locale','');
INSERT INTO `wp_usermeta` VALUES (12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (13,1,'wp_user_level','10');
INSERT INTO `wp_usermeta` VALUES (14,1,'dismissed_wp_pointers','theme_editor_notice');
INSERT INTO `wp_usermeta` VALUES (15,1,'show_welcome_panel','1');
INSERT INTO `wp_usermeta` VALUES (16,1,'session_tokens','a:1:{s:64:\"b433ebdef70035074d8a17ecd7b90eb4d5c7499b7170a332d26ea18a58ad71df\";a:4:{s:10:\"expiration\";i:1775841560;s:2:\"ip\";s:9:\"127.0.0.1\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36\";s:5:\"login\";i:1775668760;}}');
INSERT INTO `wp_usermeta` VALUES (17,1,'wp_dashboard_quick_press_last_post_id','5');
INSERT INTO `wp_usermeta` VALUES (18,1,'wp_persisted_preferences','a:3:{s:4:\"core\";a:2:{s:26:\"isComplementaryAreaVisible\";b:1;s:10:\"openPanels\";a:1:{i:0;s:11:\"post-status\";}}s:14:\"core/edit-post\";a:1:{s:12:\"welcomeGuide\";b:0;}s:9:\"_modified\";s:24:\"2026-04-05T13:45:11.883Z\";}');
INSERT INTO `wp_usermeta` VALUES (19,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}');
INSERT INTO `wp_usermeta` VALUES (20,1,'metaboxhidden_nav-menus','a:2:{i:0;s:12:\"add-post_tag\";i:1;s:20:\"add-service_category\";}');
INSERT INTO `wp_usermeta` VALUES (21,1,'wp_media_library_mode','list');
INSERT INTO `wp_usermeta` VALUES (22,1,'closedpostboxes_post','a:0:{}');
INSERT INTO `wp_usermeta` VALUES (23,1,'metaboxhidden_post','a:0:{}');
INSERT INTO `wp_usermeta` VALUES (24,1,'nav_menu_recently_edited','2');
INSERT INTO `wp_usermeta` VALUES (25,1,'closedpostboxes_game','a:0:{}');
INSERT INTO `wp_usermeta` VALUES (26,1,'metaboxhidden_game','a:1:{i:0;s:7:\"slugdiv\";}');
INSERT INTO `wp_usermeta` VALUES (27,1,'wp_user-settings','libraryContent=browse');
INSERT INTO `wp_usermeta` VALUES (28,1,'wp_user-settings-time','1775400965');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES (1,'ineedmypills','$wp$2y$12$ZZVdQnbyN3ORlYnE5be7y.jiNHZ.Vu7.4qfCHJc8xsznXqmC1YgD.','ineedmypills','ineedmypills@local.domain','http://pilldevstudio.local','2026-04-05 12:48:28','',0,'ineedmypills');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-16  1:42:25
