-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl91035210
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl91035210`
--

/*!40000 DROP DATABASE IF EXISTS `cl91035210`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl91035210` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl91035210`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussgonggaozixun`
--

DROP TABLE IF EXISTS `discussgonggaozixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussgonggaozixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='公告资讯评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussgonggaozixun`
--

LOCK TABLES `discussgonggaozixun` WRITE;
/*!40000 ALTER TABLE `discussgonggaozixun` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussgonggaozixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussliulangdongwu`
--

DROP TABLE IF EXISTS `discussliulangdongwu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussliulangdongwu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402858579 DEFAULT CHARSET=utf8 COMMENT='流浪动物评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussliulangdongwu`
--

LOCK TABLES `discussliulangdongwu` WRITE;
/*!40000 ALTER TABLE `discussliulangdongwu` DISABLE KEYS */;
INSERT INTO `discussliulangdongwu` VALUES (1712402858578,'2024-04-06 11:27:38',1712402743379,1712402825267,'file/1712402824343.jpg','1','立刻','');
/*!40000 ALTER TABLE `discussliulangdongwu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dongwulingyang`
--

DROP TABLE IF EXISTS `dongwulingyang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dongwulingyang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dongwumingcheng` varchar(200) NOT NULL COMMENT '动物名称',
  `dongwuzhonglei` varchar(200) DEFAULT NULL COMMENT '动物种类',
  `xingbie` varchar(200) NOT NULL COMMENT '性别',
  `shenqingshuoming` varchar(200) DEFAULT NULL COMMENT '申请说明',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `shhf` longtext COMMENT '回复内容',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402850345 DEFAULT CHARSET=utf8 COMMENT='动物领养';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dongwulingyang`
--

LOCK TABLES `dongwulingyang` WRITE;
/*!40000 ALTER TABLE `dongwulingyang` DISABLE KEYS */;
INSERT INTO `dongwulingyang` VALUES (71,'2024-04-06 11:19:28','动物名称1','动物种类1','公','申请说明1','2024-04-06 19:19:28','用户账号1','用户姓名1','19819881111','','是'),(72,'2024-04-06 11:19:28','动物名称2','动物种类2','公','申请说明2','2024-04-06 19:19:28','用户账号2','用户姓名2','19819881112','','是'),(73,'2024-04-06 11:19:28','动物名称3','动物种类3','公','申请说明3','2024-04-06 19:19:28','用户账号3','用户姓名3','19819881113','','是'),(74,'2024-04-06 11:19:28','动物名称4','动物种类4','公','申请说明4','2024-04-06 19:19:28','用户账号4','用户姓名4','19819881114','','是'),(75,'2024-04-06 11:19:28','动物名称5','动物种类5','公','申请说明5','2024-04-06 19:19:28','用户账号5','用户姓名5','19819881115','','是'),(76,'2024-04-06 11:19:28','动物名称6','动物种类6','公','申请说明6','2024-04-06 19:19:28','用户账号6','用户姓名6','19819881116','','是'),(1712402850344,'2024-04-06 11:27:29','波斯猫','猫','公','喜欢','2024-04-06 19:27:12','1','1','13611114444','1','是');
/*!40000 ALTER TABLE `dongwulingyang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dongwuzhonglei`
--

DROP TABLE IF EXISTS `dongwuzhonglei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dongwuzhonglei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhonglei` varchar(200) DEFAULT NULL COMMENT '种类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402678571 DEFAULT CHARSET=utf8 COMMENT='动物种类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dongwuzhonglei`
--

LOCK TABLES `dongwuzhonglei` WRITE;
/*!40000 ALTER TABLE `dongwuzhonglei` DISABLE KEYS */;
INSERT INTO `dongwuzhonglei` VALUES (51,'2024-04-06 11:19:28','种类1'),(52,'2024-04-06 11:19:28','种类2'),(53,'2024-04-06 11:19:28','种类3'),(54,'2024-04-06 11:19:28','种类4'),(55,'2024-04-06 11:19:28','种类5'),(56,'2024-04-06 11:19:28','种类6'),(1712402678570,'2024-04-06 11:24:38','猫');
/*!40000 ALTER TABLE `dongwuzhonglei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) DEFAULT NULL COMMENT '帖子标题',
  `content` longtext NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `isdone` varchar(200) DEFAULT NULL COMMENT '状态',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402896174 DEFAULT CHARSET=utf8 COMMENT='论坛交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (91,'2024-04-06 11:19:28','帖子标题1','帖子内容1',0,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',1),(92,'2024-04-06 11:19:28','帖子标题2','帖子内容2',0,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',2),(93,'2024-04-06 11:19:28','帖子标题3','帖子内容3',0,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',3),(94,'2024-04-06 11:19:28','帖子标题4','帖子内容4',0,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',4),(95,'2024-04-06 11:19:28','帖子标题5','帖子内容5',0,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',5),(96,'2024-04-06 11:19:28','帖子标题6','帖子内容6',0,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',6),(1712402888216,'2024-04-06 11:28:07','1','<p>1鞋材蔡依林未婚妻</p>',0,'',NULL,'开放',1712402825267),(1712402896173,'2024-04-06 11:28:15',NULL,'<p>对手得分</p>',1712402888216,'','file/1712402824343.jpg',NULL,1712402825267);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gonggaozixun`
--

DROP TABLE IF EXISTS `gonggaozixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gonggaozixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `jianjie` varchar(200) DEFAULT NULL COMMENT '简介',
  `tupian` longtext NOT NULL COMMENT '图片',
  `neirong` longtext NOT NULL COMMENT '内容',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='公告资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gonggaozixun`
--

LOCK TABLES `gonggaozixun` WRITE;
/*!40000 ALTER TABLE `gonggaozixun` DISABLE KEYS */;
INSERT INTO `gonggaozixun` VALUES (81,'2024-04-06 11:19:28','标题1','简介1','file/gonggaozixunTupian1.jpg,file/gonggaozixunTupian2.jpg,file/gonggaozixunTupian3.jpg','内容1','2024-04-06',1),(82,'2024-04-06 11:19:28','标题2','简介2','file/gonggaozixunTupian2.jpg,file/gonggaozixunTupian3.jpg,file/gonggaozixunTupian4.jpg','内容2','2024-04-06',2),(83,'2024-04-06 11:19:28','标题3','简介3','file/gonggaozixunTupian3.jpg,file/gonggaozixunTupian4.jpg,file/gonggaozixunTupian5.jpg','内容3','2024-04-06',3),(84,'2024-04-06 11:19:28','标题4','简介4','file/gonggaozixunTupian4.jpg,file/gonggaozixunTupian5.jpg,file/gonggaozixunTupian6.jpg','内容4','2024-04-06',4),(85,'2024-04-06 11:19:28','标题5','简介5','file/gonggaozixunTupian5.jpg,file/gonggaozixunTupian6.jpg,file/gonggaozixunTupian7.jpg','内容5','2024-04-06',5),(86,'2024-04-06 11:19:28','标题6','简介6','file/gonggaozixunTupian6.jpg,file/gonggaozixunTupian7.jpg,file/gonggaozixunTupian8.jpg','内容6','2024-04-06',6);
/*!40000 ALTER TABLE `gonggaozixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `liulangdongwu`
--

DROP TABLE IF EXISTS `liulangdongwu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `liulangdongwu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dongwumingcheng` varchar(200) NOT NULL COMMENT '动物名称',
  `zhaopian` longtext COMMENT '照片',
  `dongwuzhonglei` varchar(200) DEFAULT NULL COMMENT '动物种类',
  `xingbie` varchar(200) NOT NULL COMMENT '性别',
  `nianling` varchar(200) NOT NULL COMMENT '年龄',
  `jingshenzhuangtai` varchar(200) DEFAULT NULL COMMENT '精神状态',
  `shentizhuangkuang` varchar(200) DEFAULT NULL COMMENT '身体状况',
  `shifoujiankang` varchar(200) DEFAULT NULL COMMENT '是否健康',
  `faxiandidian` varchar(200) DEFAULT NULL COMMENT '发现地点',
  `faxianshijian` date DEFAULT NULL COMMENT '发现时间',
  `dongwuxiangqing` longtext COMMENT '动物详情',
  `lingyangzhuangtai` varchar(200) NOT NULL COMMENT '领养状态',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402743380 DEFAULT CHARSET=utf8 COMMENT='流浪动物';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `liulangdongwu`
--

LOCK TABLES `liulangdongwu` WRITE;
/*!40000 ALTER TABLE `liulangdongwu` DISABLE KEYS */;
INSERT INTO `liulangdongwu` VALUES (41,'2024-04-06 11:19:28','动物名称1','file/liulangdongwuZhaopian1.jpg,file/liulangdongwuZhaopian2.jpg,file/liulangdongwuZhaopian3.jpg','动物种类1','公','年龄1','精神状态1','身体状况1','是否健康1','发现地点1','2024-04-06','动物详情1','已领养',1,'2024-04-06 19:19:28',1),(42,'2024-04-06 11:19:28','动物名称2','file/liulangdongwuZhaopian2.jpg,file/liulangdongwuZhaopian3.jpg,file/liulangdongwuZhaopian4.jpg','动物种类2','公','年龄2','精神状态2','身体状况2','是否健康2','发现地点2','2024-04-06','动物详情2','已领养',2,'2024-04-06 19:19:28',2),(43,'2024-04-06 11:19:28','动物名称3','file/liulangdongwuZhaopian3.jpg,file/liulangdongwuZhaopian4.jpg,file/liulangdongwuZhaopian5.jpg','动物种类3','公','年龄3','精神状态3','身体状况3','是否健康3','发现地点3','2024-04-06','动物详情3','已领养',3,'2024-04-06 19:19:28',3),(44,'2024-04-06 11:19:28','动物名称4','file/liulangdongwuZhaopian4.jpg,file/liulangdongwuZhaopian5.jpg,file/liulangdongwuZhaopian6.jpg','动物种类4','公','年龄4','精神状态4','身体状况4','是否健康4','发现地点4','2024-04-06','动物详情4','已领养',4,'2024-04-06 19:19:28',4),(45,'2024-04-06 11:19:28','动物名称5','file/liulangdongwuZhaopian5.jpg,file/liulangdongwuZhaopian6.jpg,file/liulangdongwuZhaopian7.jpg','动物种类5','公','年龄5','精神状态5','身体状况5','是否健康5','发现地点5','2024-04-06','动物详情5','已领养',5,'2024-04-06 19:19:28',5),(46,'2024-04-06 11:19:28','动物名称6','file/liulangdongwuZhaopian6.jpg,file/liulangdongwuZhaopian7.jpg,file/liulangdongwuZhaopian8.jpg','动物种类6','公','年龄6','精神状态6','身体状况6','是否健康6','发现地点6','2024-04-06','动物详情6','已领养',6,'2024-04-06 19:19:28',6),(1712402743379,'2024-04-06 11:25:43','波斯猫','file/1712402738249.jpg','猫','公','1','良好','四肢不残','健康','深圳','2024-04-06','<p>111</p>','已领养',1,'2024-04-06 19:27:31',1);
/*!40000 ALTER TABLE `liulangdongwu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-04-06 11:19:28','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common10\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"公告资讯\",\"menuJump\":\"列表\",\"tableName\":\"gonggaozixun\"}],\"fontClass\":\"icon-common49\",\"menu\":\"公告资讯\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-common32\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"流浪动物\",\"menuJump\":\"列表\",\"tableName\":\"liulangdongwu\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"动物种类\",\"menuJump\":\"列表\",\"tableName\":\"dongwuzhonglei\"}],\"fontClass\":\"icon-common6\",\"menu\":\"流浪动物管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"动物领养\",\"menuJump\":\"列表\",\"tableName\":\"dongwulingyang\"}],\"fontClass\":\"icon-common29\",\"menu\":\"领养申请管理\",\"unicode\":\"&#xee2e;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"论坛交流\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看评论\",\"领养申请\"],\"menu\":\"流浪动物\",\"menuJump\":\"列表\",\"tableName\":\"liulangdongwu\"}],\"menu\":\"流浪动物\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看评论\"],\"menu\":\"公告资讯\",\"menuJump\":\"列表\",\"tableName\":\"gonggaozixun\"}],\"menu\":\"公告资讯\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"menu\":\"动物领养\",\"menuJump\":\"列表\",\"tableName\":\"dongwulingyang\"}],\"fontClass\":\"icon-common29\",\"menu\":\"领养申请管理\",\"unicode\":\"&#xee2e;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common24\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"论坛交流\",\"tableName\":\"forum\"},{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看评论\",\"领养申请\"],\"menu\":\"流浪动物\",\"menuJump\":\"列表\",\"tableName\":\"liulangdongwu\"}],\"menu\":\"流浪动物\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看评论\"],\"menu\":\"公告资讯\",\"menuJump\":\"列表\",\"tableName\":\"gonggaozixun\"}],\"menu\":\"公告资讯\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402839243 DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1712402839242,'2024-04-06 11:27:18',1712402743379,'liulangdongwu','波斯猫','file/1712402738249.jpg','1','波斯猫',NULL,1712402825267);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,31,'用户账号1','yonghu','用户','4ffehamzz46ejveavcbot52aiubmc2fz','2024-04-06 11:23:41','2024-04-06 12:23:41'),(2,1,'admin','users','管理员','f5o7uv2oj8jsvxpclo9zgpalu8lsoifg','2024-04-06 11:24:10','2024-04-06 12:29:12'),(3,1712402825267,'1','yonghu','用户','3879gtwegzuxc4f3if66pr89qetuxw1y','2024-04-06 11:27:11','2024-04-06 12:27:11');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-04-06 11:19:28','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) NOT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) NOT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1712402825268 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-04-06 11:19:28','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-04-06 11:19:28','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-04-06 11:19:28','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-04-06 11:19:28','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-04-06 11:19:28','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-04-06 11:19:28','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116'),(1712402825267,'2024-04-06 11:27:05','1','1','1','file/1712402824343.jpg','男','13611114444');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-07 10:28:00
