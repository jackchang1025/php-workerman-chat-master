-- MySQL dump 10.13  Distrib 5.7.44, for Linux (x86_64)
--
-- Host: localhost    Database: kefu
-- ------------------------------------------------------
-- Server version	5.7.44-log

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
-- Table structure for table `v2_admin`
--

DROP TABLE IF EXISTS `v2_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_admin` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(55) NOT NULL,
  `admin_password` varchar(155) NOT NULL,
  `last_login_time` datetime DEFAULT NULL COMMENT '上次登录时间',
  PRIMARY KEY (`admin_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_admin`
--

LOCK TABLES `v2_admin` WRITE;
/*!40000 ALTER TABLE `v2_admin` DISABLE KEYS */;
INSERT INTO `v2_admin` VALUES (1,'admin','e91eb955d83ea1b023777a897ae62f79','2025-11-21 14:31:53');
/*!40000 ALTER TABLE `v2_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_black_list`
--

DROP TABLE IF EXISTS `v2_black_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_black_list` (
  `list_id` int(11) NOT NULL AUTO_INCREMENT,
  `seller_code` varchar(32) NOT NULL COMMENT '商户标识',
  `ip` varchar(15) NOT NULL COMMENT '黑名单ip',
  `oper_kefu_id` int(11) NOT NULL COMMENT '操作者id',
  `customer_name` varchar(55) DEFAULT NULL,
  `customer_id` varchar(32) DEFAULT NULL,
  `customer_real_name` varchar(55) DEFAULT NULL,
  `add_time` datetime DEFAULT NULL COMMENT '添加时间',
  PRIMARY KEY (`list_id`) USING BTREE,
  KEY `seller_code,ip` (`seller_code`,`ip`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_black_list`
--

LOCK TABLES `v2_black_list` WRITE;
/*!40000 ALTER TABLE `v2_black_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_black_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_chat_log`
--

DROP TABLE IF EXISTS `v2_chat_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_chat_log` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志id',
  `from_id` varchar(32) NOT NULL COMMENT '网页用户随机编号(仅为记录参考记录)',
  `from_name` varchar(55) NOT NULL COMMENT '发送者名称',
  `from_avatar` varchar(155) NOT NULL COMMENT '发送者头像',
  `to_id` varchar(55) NOT NULL COMMENT '接收方',
  `to_name` varchar(55) NOT NULL COMMENT '接受者名称',
  `seller_code` varchar(32) NOT NULL COMMENT '所属 商户标识',
  `content` text NOT NULL COMMENT '发送的内容',
  `read_flag` tinyint(1) DEFAULT '1' COMMENT '是否已读 1 未读 2 已读 3 发送失败',
  `valid` tinyint(1) DEFAULT '1' COMMENT '是否有效 0 无效  1 有效',
  `create_time` datetime NOT NULL COMMENT '记录时间',
  PRIMARY KEY (`log_id`) USING BTREE,
  KEY `from_id` (`from_id`) USING BTREE,
  KEY `to_id` (`to_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7457 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_chat_log`
--

LOCK TABLES `v2_chat_log` WRITE;
/*!40000 ALTER TABLE `v2_chat_log` DISABLE KEYS */;
INSERT INTO `v2_chat_log` VALUES (7394,'ict4th3b0rk','访客ict4th3b0rk','http://kefu.kefu666.fun/static/common/images/customer.png','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','你好',2,1,'2025-10-23 16:02:52'),(7395,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','ict4th3b0rk','访客ict4th3b0rk','64bdf594c2f60','1',2,1,'2025-10-23 17:28:30'),(7396,'6','张太辉','https://daikuan.uugozlok.cn/uploads/20251020/17612774706.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','nihao ',2,1,'2025-10-24 11:45:19'),(7397,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','、',2,1,'2025-10-24 12:36:18'),(7398,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','您是',2,1,'2025-10-24 12:36:35'),(7399,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','在啊',2,1,'2025-10-24 12:36:55'),(7400,'6','张太辉','https://daikuan.uugozlok.cn/uploads/20251020/17612774706.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','你好呀',2,1,'2025-10-24 13:32:19'),(7401,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','6','张太辉','64bdf594c2f60','你好',2,1,'2025-10-24 13:33:10'),(7402,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612865798.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','111',2,1,'2025-10-24 14:16:49'),(7403,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','ninhao ',2,1,'2025-10-24 14:16:55'),(7404,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612865798.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','haode ',2,1,'2025-10-24 14:17:00'),(7405,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','有什么可以绑定',2,1,'2025-10-24 14:17:08'),(7406,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612865798.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','号的',2,1,'2025-10-24 14:17:13'),(7407,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612865798.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[微笑] ',2,1,'2025-10-24 14:20:52'),(7408,'f98zfd8cncw','访客f98zfd8cncw','undefined','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','nih',1,1,'2025-10-24 14:36:56'),(7409,'i7hpwxqxl9s','访客i7hpwxqxl9s','undefined','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','nihao',1,1,'2025-10-24 14:40:14'),(7410,'famlyha2kco','访客famlyha2kco','undefined','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','nihao ',2,1,'2025-10-24 14:48:16'),(7411,'csxdu97fvlc','访客csxdu97fvlc','undefined','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','nihao',2,1,'2025-10-24 14:52:09'),(7412,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612887518.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[嘻嘻] ',2,1,'2025-10-24 14:52:42'),(7413,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','csxdu97fvlc','访客csxdu97fvlc','64bdf594c2f60','nihap ',2,1,'2025-10-24 14:52:45'),(7414,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','你好',2,1,'2025-10-24 14:52:51'),(7415,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612887518.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[ok] ',2,1,'2025-10-24 14:53:00'),(7416,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612887868.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[抓狂] ',2,1,'2025-10-24 14:53:18'),(7417,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612887868.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[嘻嘻] ',2,1,'2025-10-24 14:53:27'),(7418,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60',' face[馋嘴] ',2,1,'2025-10-24 14:53:31'),(7419,'csxdu97fvlc','访客csxdu97fvlc','undefined','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','2',1,1,'2025-10-24 14:56:33'),(7420,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17612889338.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60',' face[嘻嘻] ',2,1,'2025-10-24 15:54:19'),(7421,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60',' face[悲伤] ',2,1,'2025-10-24 15:54:44'),(7422,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','哈拉',2,1,'2025-10-26 00:47:46'),(7423,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17614108588.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','啊啊',2,1,'2025-10-26 00:47:54'),(7424,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','啊啊',2,1,'2025-10-26 00:47:57'),(7425,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17614108588.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','我是下可爱',2,1,'2025-10-26 00:48:03'),(7426,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','我知道呢',2,1,'2025-10-26 00:48:08'),(7427,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60',' face[可怜] ',2,1,'2025-10-26 00:49:22'),(7428,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17614108588.svg','KF_68f889d32e5b5','平安贷金融','64bdf594c2f60','您吃饭了吗',2,1,'2025-10-26 00:49:30'),(7429,'KF_68f889d32e5b5','平安贷金融','/static/common/images/kefu/1.png','8','丁玉荣','64bdf594c2f60','吃了的',2,1,'2025-10-26 00:49:35'),(7430,'KF_6914b25fcd5c6','在线客服','/static/common/images/kefu/1.png','kdrrd7gokgw','访客kdrrd7gokgw','69120105222c8',' face[微笑] ',2,1,'2025-11-13 00:24:42'),(7431,'kdrrd7gokgw','访客kdrrd7gokgw','http://www.phpkefu.com/static/common/images/customer.png','KF_6914b25fcd5c6','在线客服','69120105222c8',' face[太开心] ',2,1,'2025-11-13 00:26:46'),(7432,'edci0opq7ao','访客edci0opq7ao','https://kefu.kefu666.fun/static/common/images/customer.png','KF_6914b25fcd5c6','在线客服','69120105222c8','你好',2,1,'2025-11-13 00:44:01'),(7433,'edci0opq7ao','访客edci0opq7ao','https://kefu.kefu666.fun/static/common/images/customer.png','KF_6914b25fcd5c6','在线客服','69120105222c8','我想充值',2,1,'2025-11-13 00:45:10'),(7434,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17633719127.svg','KF_691ae1e8dcb4c','平安贷金融','64bdf594c2f60','您好，我的宝宝 ',2,1,'2025-11-17 17:32:05'),(7435,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17633722067.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','img[/uploads/20251117/b16b6cfd373d22d949387006d0c7aec1.png]',2,1,'2025-11-17 17:37:46'),(7436,'KF_691ae1e8dcb4c','平安贷金融','https://daikuan.uugozlok.cn/uploads/20251030/fd7565dbc72b96071418172c6e3ea4d0.png','7','张三疯','64bdf594c2f60','收到了',2,1,'2025-11-17 17:37:53'),(7437,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17633725727.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','你号 ',2,1,'2025-11-17 17:42:56'),(7438,'KF_691ae1e8dcb4c','平安贷金融','https://daikuan.uugozlok.cn/uploads/20251030/fd7565dbc72b96071418172c6e3ea4d0.png','7','张三疯','64bdf594c2f60','在的',2,1,'2025-11-17 17:43:07'),(7439,'KF_691ae1e8dcb4c','平安贷金融','https://daikuan.uugozlok.cn/uploads/20251030/fd7565dbc72b96071418172c6e3ea4d0.png','7','张三疯','64bdf594c2f60','11',2,1,'2025-11-17 17:43:18'),(7440,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17633725727.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','好的',2,1,'2025-11-17 17:43:25'),(7441,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17633726968.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','你的',2,1,'2025-11-17 17:45:04'),(7442,'KF_691ae1e8dcb4c','平安贷金融','https://daikuan.uugozlok.cn/uploads/20251030/fd7565dbc72b96071418172c6e3ea4d0.png','8','丁玉荣','64bdf594c2f60','我在的',2,1,'2025-11-17 17:45:19'),(7443,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17633726968.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','你在哪啦',2,1,'2025-11-17 17:45:30'),(7444,'ep5v59s941s','访客ep5v59s941s','https://kefu.kefu666.fun/static/common/images/customer.png','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','您号啊',2,1,'2025-11-17 23:03:05'),(7445,'ep5v59s941s','访客ep5v59s941s','https://kefu.kefu666.fun/static/common/images/customer.png','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','我帅吗',2,1,'2025-11-17 23:03:16'),(7446,'KF_691ae1e8dcb4c','平安金融-在线客服','https://daikuan.uugozlok.cn/uploads/20250919/c00f53066cba23390d62822d7f54a954.png','ep5v59s941s','访客ep5v59s941s','64bdf594c2f60','是的',2,1,'2025-11-17 23:03:30'),(7447,'8','丁玉荣','https://daikuan.padk.fun/uploads/20251020/17634486098.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60',' face[嘻嘻] ',2,1,'2025-11-18 14:50:14'),(7448,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17638810788.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','账 ',2,1,'2025-11-23 14:58:05'),(7449,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17638811047.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','1',2,1,'2025-11-23 14:58:32'),(7450,'KF_691ae1e8dcb4c','平安金融-在线客服','/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png','7','张三疯','64bdf594c2f60','1',2,1,'2025-11-23 14:58:38'),(7451,'7','张三疯','https://daikuan.uugozlok.cn/uploads/20251020/17638811047.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','1',2,1,'2025-11-23 14:58:51'),(7452,'KF_691ae1e8dcb4c','平安金融-在线客服','/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png','7','张三疯','64bdf594c2f60','111',2,1,'2025-11-23 14:58:54'),(7453,'9','尚建','https://daikuan.uugozlok.cn/uploads/20251020/17639661759.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','1',2,1,'2025-11-24 14:36:18'),(7454,'KF_691ae1e8dcb4c','平安金融-在线客服','/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png','9','尚建','64bdf594c2f60','11',2,1,'2025-11-24 14:36:24'),(7455,'7','张三疯','https://www.1826.fun/uploads/20251020/17639710087.svg','KF_691ae1e8dcb4c','平安金融-在线客服','64bdf594c2f60','121',2,1,'2025-11-24 15:58:06'),(7456,'KF_691ae1e8dcb4c','平安金融-在线客服','/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png','7','张三疯','64bdf594c2f60','111',2,1,'2025-11-24 15:58:14');
/*!40000 ALTER TABLE `v2_chat_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_customer`
--

DROP TABLE IF EXISTS `v2_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_customer` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` varchar(32) NOT NULL COMMENT '访客id',
  `customer_name` varchar(55) NOT NULL COMMENT '访客名称',
  `customer_avatar` varchar(155) NOT NULL COMMENT '访客头像',
  `customer_ip` varchar(15) NOT NULL COMMENT '访客ip',
  `seller_code` varchar(32) NOT NULL COMMENT '咨询商家的标识',
  `pre_kefu_code` varchar(32) DEFAULT NULL COMMENT '上次服务的客服标识',
  `client_id` varchar(32) NOT NULL COMMENT '客户端标识',
  `online_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0 离线 1 在线',
  `create_time` datetime NOT NULL COMMENT '访问时间',
  `protocol` varchar(15) DEFAULT 'ws' COMMENT '接入协议',
  `province` varchar(55) DEFAULT NULL COMMENT '访客所在省份',
  `city` varchar(55) DEFAULT NULL COMMENT '访客所在城市',
  PRIMARY KEY (`cid`) USING BTREE,
  KEY `visiter` (`customer_id`) USING BTREE,
  KEY `time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=714 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_customer`
--

LOCK TABLES `v2_customer` WRITE;
/*!40000 ALTER TABLE `v2_customer` DISABLE KEYS */;
INSERT INTO `v2_customer` VALUES (698,'ict4th3b0rk','访客ict4th3b0rk','http://kefu.kefu666.fun/static/common/images/customer.png','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b5400000005',0,'2025-10-23 17:28:05','ws','山西省','太原市'),(700,'6','张太辉','https://daikuan.uugozlok.cn/uploads/20251020/17633725346.svg','59.49.55.214','64bdf594c2f60','691ae1e8dcb4c','7f0000010b5400000013',0,'2025-11-17 17:42:15','ws','山西省','太原市'),(701,'garil76c22o','访客garil76c22o','https://kefu.kefu666.fun/static/common/images/customer.png','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b5400000160',0,'2025-10-24 14:33:16','ws','山西省','太原市'),(702,'8','丁玉荣','https://daikuan.uugozlok.cn/uploads/20251020/17638810788.svg','103.214.23.40','64bdf594c2f60','691ae1e8dcb4c','7f0000010b55000000bc',0,'2025-11-23 14:57:59','ws','新南威尔士','悉尼'),(703,'f98zfd8cncw','访客f98zfd8cncw','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b5500000178',0,'2025-10-24 14:37:09','ws','山西省','太原市'),(704,'3qf58k0rvyq','访客3qf58k0rvyq','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b550000017d',0,'2025-10-24 14:38:19','ws','山西省','太原市'),(705,'6jqn9aousoc','访客6jqn9aousoc','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b5500000182',0,'2025-10-24 14:39:55','ws','山西省','太原市'),(706,'i7hpwxqxl9s','访客i7hpwxqxl9s','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b540000017f',0,'2025-10-24 14:47:59','ws','山西省','太原市'),(707,'famlyha2kco','访客famlyha2kco','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b5400000186',0,'2025-10-24 14:51:57','ws','山西省','太原市'),(708,'csxdu97fvlc','访客csxdu97fvlc','undefined','59.49.55.214','64bdf594c2f60','68f889d32e5b5','7f0000010b55000001a2',0,'2025-10-24 14:52:06','ws','山西省','太原市'),(709,'7','张三疯','https://www.1826.fun/uploads/20251020/17639710087.svg','103.214.23.40','64bdf594c2f60','691ae1e8dcb4c','7f0000010b55000000d6',0,'2025-11-24 15:57:43','ws','新南威尔士','悉尼'),(710,'kdrrd7gokgw','访客kdrrd7gokgw','http://www.phpkefu.com/static/common/images/customer.png','103.214.23.40','69120105222c8','6914b25fcd5c6','7f0000010b5400000500',0,'2025-11-13 00:26:10','ws','新南威尔士','悉尼'),(711,'edci0opq7ao','访客edci0opq7ao','https://kefu.kefu666.fun/static/common/images/customer.png','101.44.82.230','69120105222c8','6914b25fcd5c6','7f0000010b55000004d6',0,'2025-11-13 09:07:53','ws','上海','上海市'),(712,'ep5v59s941s','访客ep5v59s941s','https://kefu.kefu666.fun/static/common/images/customer.png','103.214.23.40','64bdf594c2f60','691ae1e8dcb4c','7f0000010b5400000030',0,'2025-11-17 23:02:58','ws','新南威尔士','悉尼'),(713,'9','尚建','https://www.1826.fun/uploads/20251020/17639717709.svg','103.214.23.40','64bdf594c2f60','691ae1e8dcb4c','7f0000010b54000000f2',0,'2025-11-24 16:09:32','ws','新南威尔士','悉尼');
/*!40000 ALTER TABLE `v2_customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_customer_info`
--

DROP TABLE IF EXISTS `v2_customer_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_customer_info` (
  `info_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` varchar(32) NOT NULL,
  `seller_code` varchar(32) NOT NULL,
  `search_engines` varchar(55) DEFAULT NULL COMMENT '搜索引擎',
  `from_url` varchar(255) DEFAULT NULL,
  `real_name` varchar(55) DEFAULT NULL COMMENT '真实名称',
  `email` varchar(55) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(11) DEFAULT NULL COMMENT '手机号',
  `remark` text,
  `user_agent` varchar(255) DEFAULT NULL COMMENT '访客的设备头信息',
  PRIMARY KEY (`info_id`) USING BTREE,
  KEY `customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=647 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_customer_info`
--

LOCK TABLES `v2_customer_info` WRITE;
/*!40000 ALTER TABLE `v2_customer_info` DISABLE KEYS */;
INSERT INTO `v2_customer_info` VALUES (631,'ict4th3b0rk','64bdf594c2f60','http://kefu.kefu666.fun/kefu/64bdf594c2f60','http://kefu.kefu666.fun/kefu/64bdf594c2f60',NULL,NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1'),(632,'xxx','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(633,'6','64bdf594c2f60','https://daikuan.uugozlok.cn/','https://daikuan.uugozlok.cn/',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(634,'8','64bdf594c2f60','https://daikuan.uugozlok.cn/','https://daikuan.uugozlok.cn/',NULL,NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1'),(635,'garil76c22o','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(636,'f98zfd8cncw','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(637,'3qf58k0rvyq','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(638,'6jqn9aousoc','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(639,'i7hpwxqxl9s','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(640,'famlyha2kco','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(641,'csxdu97fvlc','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),(642,'7','64bdf594c2f60','https://www.1826.fun/','https://www.1826.fun/',NULL,NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1'),(643,'kdrrd7gokgw','69120105222c8','直接访问','','新南威尔士悉尼#710',NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1'),(644,'edci0opq7ao','69120105222c8','https://www.yiqikan.vip/','https://www.yiqikan.vip/','上海上海市#711',NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1'),(645,'ep5v59s941s','64bdf594c2f60','直接访问','',NULL,NULL,NULL,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36'),(646,'9','64bdf594c2f60','https://www.1826.fun/','https://www.1826.fun/',NULL,NULL,NULL,NULL,'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1');
/*!40000 ALTER TABLE `v2_customer_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_customer_queue`
--

DROP TABLE IF EXISTS `v2_customer_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_customer_queue` (
  `qid` int(11) NOT NULL AUTO_INCREMENT COMMENT '队列id',
  `customer_id` varchar(32) NOT NULL COMMENT '访客id',
  `customer_name` varchar(55) NOT NULL COMMENT '访客名称',
  `customer_avatar` varchar(155) NOT NULL COMMENT '访客头像',
  `customer_ip` varchar(15) NOT NULL COMMENT '访客ip',
  `seller_code` varchar(32) NOT NULL COMMENT '咨询商家的标识',
  `client_id` varchar(32) NOT NULL COMMENT '客户端标识',
  `create_time` datetime NOT NULL COMMENT '访问时间',
  PRIMARY KEY (`qid`) USING BTREE,
  UNIQUE KEY `id` (`customer_id`) USING BTREE,
  KEY `visiter` (`customer_id`) USING BTREE,
  KEY `time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_customer_queue`
--

LOCK TABLES `v2_customer_queue` WRITE;
/*!40000 ALTER TABLE `v2_customer_queue` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_customer_queue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_customer_service_log`
--

DROP TABLE IF EXISTS `v2_customer_service_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_customer_service_log` (
  `service_log_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '服务编号',
  `customer_id` varchar(55) NOT NULL COMMENT '访客id',
  `client_id` varchar(32) NOT NULL COMMENT '访客的客户端标识',
  `customer_name` varchar(55) NOT NULL COMMENT '访客名称',
  `customer_avatar` varchar(155) NOT NULL COMMENT '访客头像',
  `customer_ip` varchar(15) NOT NULL COMMENT '访客的ip',
  `kefu_code` varchar(32) NOT NULL DEFAULT '0' COMMENT '接待的客服标识',
  `seller_code` varchar(32) NOT NULL COMMENT '客服所属的商户标识',
  `start_time` datetime NOT NULL COMMENT '开始服务时间',
  `end_time` datetime NOT NULL COMMENT '结束服务时间',
  `protocol` varchar(5) NOT NULL DEFAULT 'ws' COMMENT '来自什么类型的连接',
  PRIMARY KEY (`service_log_id`) USING BTREE,
  KEY `user_id,client_id` (`customer_id`,`client_id`) USING BTREE,
  KEY `kf_id,start_time,end_time` (`kefu_code`,`start_time`,`end_time`) USING BTREE,
  KEY `idx_search` (`seller_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_customer_service_log`
--

LOCK TABLES `v2_customer_service_log` WRITE;
/*!40000 ALTER TABLE `v2_customer_service_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_customer_service_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_group`
--

DROP TABLE IF EXISTS `v2_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_group` (
  `group_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '业务组id',
  `group_name` varchar(55) NOT NULL COMMENT '业务组名称',
  `group_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '业务组状态 0 禁用 1 激活',
  `first_service` tinyint(1) NOT NULL DEFAULT '0' COMMENT '会否前置服务组 0 不是 1 是',
  `seller_id` int(11) NOT NULL COMMENT '所属商户id',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_group`
--

LOCK TABLES `v2_group` WRITE;
/*!40000 ALTER TABLE `v2_group` DISABLE KEYS */;
INSERT INTO `v2_group` VALUES (12,'fe',1,1,12,'2025-10-22 15:37:44','2025-10-22 15:37:44'),(13,'在线客服1组',1,1,13,'2025-11-13 00:14:06','2025-11-21 15:24:35');
/*!40000 ALTER TABLE `v2_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_kefu`
--

DROP TABLE IF EXISTS `v2_kefu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_kefu` (
  `kefu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '客服id',
  `kefu_code` varchar(255) NOT NULL COMMENT '客服唯一标识',
  `kefu_name` varchar(255) NOT NULL COMMENT '客服名称',
  `kefu_avatar` varchar(255) NOT NULL COMMENT '客服头像',
  `kefu_password` varchar(32) NOT NULL COMMENT '客服密码',
  `seller_id` int(11) NOT NULL COMMENT '所属商家id',
  `seller_code` varchar(32) NOT NULL COMMENT '所属商家标识',
  `group_id` int(11) NOT NULL COMMENT '所属业务组id',
  `max_service_num` int(11) NOT NULL DEFAULT '10' COMMENT '最大服务人数',
  `kefu_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '客服状态 0 禁用 1 激活',
  `online_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '在线状态 0 离线 1 在线',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `last_login_time` datetime DEFAULT NULL COMMENT '最近登录时间',
  PRIMARY KEY (`kefu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_kefu`
--

LOCK TABLES `v2_kefu` WRITE;
/*!40000 ALTER TABLE `v2_kefu` DISABLE KEYS */;
INSERT INTO `v2_kefu` VALUES (13,'6914b25fcd5c6','在线客服','/static/common/images/kefu/1.png','d8c8236293df15ed6bc96e0361d5c6bc',13,'69120105222c8',13,100,1,0,'2025-11-13 00:14:24','2025-11-13 00:14:24','2025-11-14 16:46:21'),(18,'691ae1e8dcb4c','平安金融-在线客服','/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png','e91eb955d83ea1b023777a897ae62f79',12,'64bdf594c2f60',12,10,1,1,'2025-11-17 16:50:48','2025-11-18 14:52:32','2025-11-24 16:09:23');
/*!40000 ALTER TABLE `v2_kefu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_kefu_distribution`
--

DROP TABLE IF EXISTS `v2_kefu_distribution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_kefu_distribution` (
  `distribute_id` int(11) NOT NULL AUTO_INCREMENT,
  `seller_id` int(11) NOT NULL COMMENT '商户的id',
  `kefu_map` longtext COMMENT '待分配的客服数组',
  PRIMARY KEY (`distribute_id`) USING BTREE,
  KEY `idx_seller_id` (`seller_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_kefu_distribution`
--

LOCK TABLES `v2_kefu_distribution` WRITE;
/*!40000 ALTER TABLE `v2_kefu_distribution` DISABLE KEYS */;
INSERT INTO `v2_kefu_distribution` VALUES (9,12,'[{\"kefu_id\":18,\"kefu_code\":\"691ae1e8dcb4c\",\"kefu_name\":\"平安金融-在线客服\",\"kefu_avatar\":\"/uploads/20251118/3e4e07a47435e929d386934f97ed7ccb.png\",\"max_service_num\":10,\"seller_id\":12}]'),(10,13,'[{\"kefu_id\":13,\"kefu_code\":\"6914b25fcd5c6\",\"kefu_name\":\"在线客服\",\"kefu_avatar\":\"/static/common/images/kefu/1.png\",\"max_service_num\":100,\"seller_id\":13}]');
/*!40000 ALTER TABLE `v2_kefu_distribution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_kefu_word`
--

DROP TABLE IF EXISTS `v2_kefu_word`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_kefu_word` (
  `word_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(155) NOT NULL COMMENT '简略标题',
  `word` text NOT NULL COMMENT '常用语内容',
  `kefu_id` int(11) NOT NULL COMMENT '所属客服的id',
  `cate_id` int(11) NOT NULL COMMENT '所属分类id',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`word_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_kefu_word`
--

LOCK TABLES `v2_kefu_word` WRITE;
/*!40000 ALTER TABLE `v2_kefu_word` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_kefu_word` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_kefu_word_cate`
--

DROP TABLE IF EXISTS `v2_kefu_word_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_kefu_word_cate` (
  `cate_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `cate_name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `kefu_id` int(11) DEFAULT NULL COMMENT '所属客服的id',
  `seller_id` int(11) DEFAULT NULL COMMENT '所属商户的id',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`cate_id`) USING BTREE,
  KEY `idx_kf_seller` (`kefu_id`,`seller_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_kefu_word_cate`
--

LOCK TABLES `v2_kefu_word_cate` WRITE;
/*!40000 ALTER TABLE `v2_kefu_word_cate` DISABLE KEYS */;
INSERT INTO `v2_kefu_word_cate` VALUES (1,'1',18,12,'2025-11-17 17:07:12');
/*!40000 ALTER TABLE `v2_kefu_word_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_knowledge_store`
--

DROP TABLE IF EXISTS `v2_knowledge_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_knowledge_store` (
  `knowledge_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '知识库id',
  `question` varchar(155) NOT NULL COMMENT '问题',
  `answer` varchar(255) NOT NULL COMMENT '答案',
  `cate_id` int(11) DEFAULT '1' COMMENT '所属业务分类id',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 1 启用  2 禁用',
  `seller_id` int(11) NOT NULL COMMENT '所属商户id',
  `useful_num` int(11) DEFAULT '0' COMMENT '被标记有用数量',
  `useless_num` int(11) DEFAULT '0' COMMENT '被标记无用次数',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`knowledge_id`) USING BTREE,
  KEY `sellerid` (`seller_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_knowledge_store`
--

LOCK TABLES `v2_knowledge_store` WRITE;
/*!40000 ALTER TABLE `v2_knowledge_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_knowledge_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_leave_msg`
--

DROP TABLE IF EXISTS `v2_leave_msg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_leave_msg` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(155) NOT NULL COMMENT '留言人名称',
  `phone` char(11) NOT NULL COMMENT '留言人手机号',
  `content` varchar(255) NOT NULL COMMENT '留言内容',
  `seller_code` varchar(32) NOT NULL COMMENT '所属商户',
  `add_time` int(10) NOT NULL COMMENT '留言时间',
  `status` tinyint(1) DEFAULT '1' COMMENT '留言是否已读 1 未读 2 已读',
  `update_time` datetime DEFAULT NULL COMMENT '已读处理时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_leave_msg`
--

LOCK TABLES `v2_leave_msg` WRITE;
/*!40000 ALTER TABLE `v2_leave_msg` DISABLE KEYS */;
INSERT INTO `v2_leave_msg` VALUES (26,'张','13888888888','11','64bdf594c2f60',1761900969,2,'2025-11-17 23:47:00'),(27,'123','16696988544','123','69120105222c8',1763208854,1,NULL);
/*!40000 ALTER TABLE `v2_leave_msg` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_login_log`
--

DROP TABLE IF EXISTS `v2_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_login_log` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '日志id',
  `login_user` varchar(55) NOT NULL COMMENT '登录用户',
  `login_ip` varchar(15) NOT NULL COMMENT '登录ip',
  `login_area` varchar(55) DEFAULT NULL COMMENT '登录地区',
  `login_user_agent` varchar(155) DEFAULT NULL COMMENT '登录设备头',
  `login_time` datetime DEFAULT NULL COMMENT '登录时间',
  `login_status` tinyint(1) DEFAULT '1' COMMENT '登录状态 1 成功 2 失败',
  PRIMARY KEY (`log_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_login_log`
--

LOCK TABLES `v2_login_log` WRITE;
/*!40000 ALTER TABLE `v2_login_log` DISABLE KEYS */;
INSERT INTO `v2_login_log` VALUES (9,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-22 15:35:53',1),(10,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-23 15:41:57',1),(11,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-23 17:36:37',2),(12,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-23 17:40:17',2),(13,'平安贷金融','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 00:43:40',2),(14,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 00:43:53',2),(15,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 00:45:49',1),(16,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','2025-11-10 23:10:05',1),(17,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-11 09:56:35',2),(18,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-11 09:56:58',2),(19,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-11 09:57:04',2),(20,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-11 09:57:32',1),(21,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','2025-11-11 10:01:33',1),(22,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-11 10:01:53',1),(23,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','2025-11-13 00:11:36',1),(24,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-14 17:33:42',2),(25,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-14 17:33:50',1),(26,'admin','171.120.6.138','中国-山西省-太原市-联通','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36','2025-11-14 22:33:51',1),(27,'admin','59.49.55.214','中国-山西省-太原市-电信','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-11-17 13:58:42',1),(28,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','2025-11-17 17:46:04',1),(29,'admin','103.214.23.40','澳大利亚-新南威尔士-悉尼','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','2025-11-21 14:31:53',1);
/*!40000 ALTER TABLE `v2_login_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_now_service`
--

DROP TABLE IF EXISTS `v2_now_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_now_service` (
  `service_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kefu_code` varchar(32) NOT NULL COMMENT '客服标识',
  `customer_id` varchar(32) NOT NULL COMMENT '访客id',
  `client_id` varchar(32) NOT NULL COMMENT '访客的客户端id',
  `create_time` int(10) NOT NULL COMMENT '记录添加时间',
  `service_log_id` int(11) DEFAULT '0' COMMENT '当前服务的日志id',
  PRIMARY KEY (`service_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_now_service`
--

LOCK TABLES `v2_now_service` WRITE;
/*!40000 ALTER TABLE `v2_now_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_now_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_operate_log`
--

DROP TABLE IF EXISTS `v2_operate_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_operate_log` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '操作日志id',
  `operator` varchar(55) NOT NULL COMMENT '操作用户',
  `operator_ip` varchar(15) NOT NULL COMMENT '操作者ip',
  `operate_method` varchar(100) NOT NULL COMMENT '操作方法',
  `operate_title` varchar(55) NOT NULL COMMENT '操作简述',
  `operate_desc` varchar(255) DEFAULT NULL COMMENT '操作描述',
  `operate_time` datetime NOT NULL COMMENT '操作时间',
  PRIMARY KEY (`log_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_operate_log`
--

LOCK TABLES `v2_operate_log` WRITE;
/*!40000 ALTER TABLE `v2_operate_log` DISABLE KEYS */;
INSERT INTO `v2_operate_log` VALUES (17,'admin','59.49.55.214','seller/editSeller','编辑商户','编辑商户： kefu2 , 商户状态改为： 1 , ','2025-10-23 15:42:33'),(18,'admin','103.214.23.40','validate/editSeller','编辑商户坐席','编辑kefu2 最大分组数为： 1 , 最大客服数为： 10000','2025-10-26 00:50:31'),(19,'admin','103.214.23.40','seller/editSeller','编辑商户','编辑商户： kefu2 , 商户状态改为： 1 , ','2025-10-26 00:51:52'),(20,'admin','103.214.23.40','seller/editSeller','编辑商户','编辑商户： 平安贷在线客服 , 商户状态改为： 1 , ','2025-10-26 00:52:18'),(21,'admin','103.214.23.40','seller/addSeller','添加商户','添加商户： 安易贷在线客服 , 商户id： 69120105222c8 , 商户默认状态为： 1','2025-11-10 23:13:09'),(22,'admin','103.214.23.40','validate/editSeller','编辑商户坐席','编辑安易贷在线客服 最大分组数为： 1 , 最大客服数为： 9999','2025-11-10 23:13:59'),(23,'admin','103.214.23.40','seller/editSeller','编辑商户','编辑商户： zaixiankefu01 , 商户状态改为： 1 , 修改了密码','2025-11-13 00:13:04'),(24,'admin','103.214.23.40','seller/editSeller','编辑商户','编辑商户： 平安贷在线客服 , 商户状态改为： 1 , 修改了密码','2025-11-17 17:47:12');
/*!40000 ALTER TABLE `v2_operate_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_praise`
--

DROP TABLE IF EXISTS `v2_praise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_praise` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` varchar(32) NOT NULL COMMENT '访客标识',
  `kefu_code` varchar(32) NOT NULL COMMENT '客服标识',
  `seller_code` varchar(32) NOT NULL COMMENT '商户的标识',
  `service_log_id` varchar(20) NOT NULL COMMENT '本次会话标识',
  `star` int(2) NOT NULL DEFAULT '0' COMMENT '分数',
  `add_time` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `seller` (`seller_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_praise`
--

LOCK TABLES `v2_praise` WRITE;
/*!40000 ALTER TABLE `v2_praise` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_praise` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_question`
--

DROP TABLE IF EXISTS `v2_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_question` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT,
  `seller_code` varchar(32) NOT NULL COMMENT '所属商户的标识',
  `question` varchar(55) NOT NULL COMMENT '常见问题',
  `answer` varchar(255) NOT NULL COMMENT '答案',
  `add_time` datetime NOT NULL COMMENT '添加时间',
  PRIMARY KEY (`question_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_question`
--

LOCK TABLES `v2_question` WRITE;
/*!40000 ALTER TABLE `v2_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_question_conf`
--

DROP TABLE IF EXISTS `v2_question_conf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_question_conf` (
  `question_conf_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '常见问题设置id',
  `question_title` varchar(55) NOT NULL DEFAULT '猜您想问：' COMMENT '常见问题标题',
  `seller_code` varchar(32) NOT NULL COMMENT '所属商户标识',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1 启动 0 禁用',
  PRIMARY KEY (`question_conf_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_question_conf`
--

LOCK TABLES `v2_question_conf` WRITE;
/*!40000 ALTER TABLE `v2_question_conf` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_question_conf` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_seller`
--

DROP TABLE IF EXISTS `v2_seller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_seller` (
  `seller_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '商户id',
  `seller_code` varchar(32) NOT NULL COMMENT '商户唯一标识',
  `seller_name` varchar(55) NOT NULL COMMENT '商户名',
  `seller_password` varchar(32) NOT NULL COMMENT '商户登录密码',
  `seller_avatar` varchar(55) DEFAULT NULL COMMENT '商户头像',
  `seller_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '商户状态 0 禁用 1 激活',
  `access_url` text NOT NULL COMMENT '接入域名',
  `valid_time` datetime DEFAULT NULL COMMENT '有效期',
  `max_kefu_num` int(5) DEFAULT '1' COMMENT '最大客服数',
  `max_group_num` int(5) DEFAULT '1' COMMENT '最大分组数',
  `create_index_flag` tinyint(1) DEFAULT '1' COMMENT '是否创建了 es索引 1:未创建 2:已创建',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`seller_id`) USING BTREE,
  UNIQUE KEY `seller_code` (`seller_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_seller`
--

LOCK TABLES `v2_seller` WRITE;
/*!40000 ALTER TABLE `v2_seller` DISABLE KEYS */;
INSERT INTO `v2_seller` VALUES (12,'64bdf594c2f60','平安贷在线客服','e91eb955d83ea1b023777a897ae62f79',NULL,1,'https://kefu.kefu666.fun','2029-08-23 11:52:52',10000,1,1,'2023-07-24 11:52:52','2025-11-17 17:47:13'),(13,'69120105222c8','zaixiankefu01','e09036372ac66def8a154a2b50880318',NULL,1,'https://kefu.kefu666.fun/','2025-12-10 23:13:09',9999,1,1,'2025-11-10 23:13:09','2025-11-13 00:13:04');
/*!40000 ALTER TABLE `v2_seller` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_seller_box_style`
--

DROP TABLE IF EXISTS `v2_seller_box_style`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_seller_box_style` (
  `box_style_id` int(11) NOT NULL AUTO_INCREMENT,
  `style_type` tinyint(1) DEFAULT '1' COMMENT '按钮样式 1 底部 2 侧边',
  `box_color` varchar(55) DEFAULT NULL COMMENT '弹层和按钮的颜色',
  `box_icon` int(3) DEFAULT '1' COMMENT '按钮图标',
  `box_title` varchar(155) DEFAULT NULL COMMENT '按钮显示咨询字样',
  `box_margin` int(4) DEFAULT NULL COMMENT '按钮边距',
  `seller_id` int(11) DEFAULT NULL COMMENT '关联的商户id',
  `create_time` datetime DEFAULT NULL COMMENT '创建 时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`box_style_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_seller_box_style`
--

LOCK TABLES `v2_seller_box_style` WRITE;
/*!40000 ALTER TABLE `v2_seller_box_style` DISABLE KEYS */;
INSERT INTO `v2_seller_box_style` VALUES (10,1,'#1e9fff',1,'咨询客服',20,12,'2025-10-22 17:47:13',NULL),(11,1,'#1e9fff',1,'咨询客服',20,13,'2025-11-11 10:04:05',NULL);
/*!40000 ALTER TABLE `v2_seller_box_style` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_system`
--

DROP TABLE IF EXISTS `v2_system`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_system` (
  `sys_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '系统设置id',
  `hello_word` text NOT NULL COMMENT '欢迎语',
  `seller_id` int(11) NOT NULL COMMENT '所属商家',
  `seller_code` varchar(32) NOT NULL COMMENT '商户标识',
  `hello_status` tinyint(1) NOT NULL COMMENT '是否启用欢迎语 0 不启用 1 启用',
  `relink_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否转接 0 不启用 1 启用',
  `auto_link` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否自动接待 0 否 1 是',
  `auto_link_time` int(5) NOT NULL DEFAULT '30' COMMENT '自动接待间隔 单位s',
  `robot_open` tinyint(1) DEFAULT '0' COMMENT '是否开启机器人 0:关闭  1:开启',
  `pre_input` tinyint(1) DEFAULT '0' COMMENT '咨询前输入个人信息 0:否 1:是',
  `auto_remark` tinyint(1) DEFAULT '1' COMMENT '自动备注 0 关闭 1 打开',
  PRIMARY KEY (`sys_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_system`
--

LOCK TABLES `v2_system` WRITE;
/*!40000 ALTER TABLE `v2_system` DISABLE KEYS */;
INSERT INTO `v2_system` VALUES (1,'<p style=\"box-sizing: border-box; border-color: rgba(0, 0, 0, 0.1); border-style: solid; border-width: 0px; border-image: none 100% / 1 / 0 stretch; margin-top: 0px; margin-bottom: 0px; padding: 0px; --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-offset-shadow: 0 0 #0000; --tw-ring-shadow: 0 0 #0000; --tw-shadow: 0 0 #0000; --tw-shadow-colored: 0 0 #0000; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgb(59 130 246 / 0.5); --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; --tw-contain-size: ; --tw-contain-layout: ; --tw-contain-paint: ; --tw-contain-style: ; color: rgba(0, 0, 0, 0.85); font-family: \">【系统提示】您好，我是平安金融的人工客服，请输入您的问题，我会尽快为您解答哦。</p><p style=\"box-sizing: border-box; border-color: rgba(0, 0, 0, 0.1); border-style: solid; border-width: 0px; border-image: none 100% / 1 / 0 stretch; margin-top: 0px; margin-bottom: 0px; padding: 0px; --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-offset-shadow: 0 0 #0000; --tw-ring-shadow: 0 0 #0000; --tw-shadow: 0 0 #0000; --tw-shadow-colored: 0 0 #0000; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgb(59 130 246 / 0.5); --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; --tw-contain-size: ; --tw-contain-layout: ; --tw-contain-paint: ; --tw-contain-style: ; color: rgba(0, 0, 0, 0.85); font-family: \">咨询期间请勿关闭对话窗口，否则无法及时收到我的回复呢。</p><p><br/></p>',12,'64bdf594c2f60',0,1,1,5,0,0,0),(7,'<p>测试欢迎他妈的测试成功666</p>',7,'643159f27f6df',0,0,1,0,0,0,1),(12,'<p>您好，请问有什么可以帮助您？</p>',13,'69120105222c8',0,1,0,30,0,0,1);
/*!40000 ALTER TABLE `v2_system` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_unknown_question`
--

DROP TABLE IF EXISTS `v2_unknown_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_unknown_question` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '位置问题id',
  `seller_id` int(11) NOT NULL COMMENT '关联的商户id',
  `question` varchar(255) NOT NULL COMMENT '未知问题',
  `customer_name` varchar(155) NOT NULL COMMENT '提问的访客',
  `create_time` datetime NOT NULL COMMENT '提问时间',
  PRIMARY KEY (`question_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_unknown_question`
--

LOCK TABLES `v2_unknown_question` WRITE;
/*!40000 ALTER TABLE `v2_unknown_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_unknown_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_word`
--

DROP TABLE IF EXISTS `v2_word`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_word` (
  `word_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(155) NOT NULL COMMENT '简略标题',
  `word` text NOT NULL COMMENT '常用语内容',
  `seller_code` varchar(32) NOT NULL COMMENT '所属商户的标识',
  `cate_id` int(11) NOT NULL COMMENT '所属分类id',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`word_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_word`
--

LOCK TABLES `v2_word` WRITE;
/*!40000 ALTER TABLE `v2_word` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_word` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `v2_word_cate`
--

DROP TABLE IF EXISTS `v2_word_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `v2_word_cate` (
  `cate_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '问题分类id',
  `cate_name` varchar(55) NOT NULL COMMENT '问题分类名称',
  `seller_id` int(11) NOT NULL COMMENT '所属商户id',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1 启用 2 禁用',
  PRIMARY KEY (`cate_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v2_word_cate`
--

LOCK TABLES `v2_word_cate` WRITE;
/*!40000 ALTER TABLE `v2_word_cate` DISABLE KEYS */;
/*!40000 ALTER TABLE `v2_word_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'kefu'
--

--
-- Dumping routines for database 'kefu'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-24  8:21:05
