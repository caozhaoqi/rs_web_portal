/*
SQLyog Ultimate v11.27 (32 bit)
MySQL - 8.0.34 : Database - rs_user
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`rs_user` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `rs_user`;

/*Table structure for table `comment` */

DROP TABLE IF EXISTS `comment`;

CREATE TABLE `comment` (
  `id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `rating` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `comment_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `comment` */

insert  into `comment`(`id`,`user_id`,`rating`,`content`,`status`,`comment_time`,`update_time`) values ('2c9f80e57f63578c017f95bba11c0068','2c9f80e57f63578c017f8d02d5e60047','1','good!','1','2022-03-17 02:36:16',NULL),('2c9f80e57f63578c017f95bcd5bb0069','2c9f80e57f63578c017f8d02d5e60047','1','good','1','2022-03-17 02:37:35',NULL),('2c9f80e57f63578c017f95c10b18006b','2c9f80e57f63578c017f8d02d5e60047','1','nice','1','2022-03-17 02:42:11',NULL),('2c9f80e57f63578c017f96620a0c006d','1','1','goof','1','2022-03-17 05:38:02',NULL),('2c9f80e57f63578c017f9663bd54006e','1','1','good','1','2022-03-17 05:39:53',NULL),('2c9f80e57fdabbf3017fe43112610000','1','3','1111','1','2022-04-01 08:14:55',NULL),('2c9f80e57fdabbf3017fe43470f00001','1','3','111','1','2022-04-01 08:18:36',NULL),('2c9f80e57fdabbf3017fe43692160002','1','5','111','1','2022-04-01 08:20:56',NULL),('2c9f80e57fdabbf3017fe43998810003','1','5','1111','1','2022-04-01 08:24:14',NULL),('2c9f80e57fdabbf3017fe9b4afa30004','1','5','11','1','2022-04-02 09:56:47',NULL),('2c9f80e57fdabbf3017fe9c68a8f0005','1','5','11','1','2022-04-02 10:16:17',NULL),('2c9f80e57fdabbf3017fff65d8080006','1','3','11','1','2022-04-06 15:02:19',NULL);

/*Table structure for table `deliver_user` */

DROP TABLE IF EXISTS `deliver_user`;

CREATE TABLE `deliver_user` (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `rg_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `register_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `deliver_user` */

insert  into `deliver_user`(`id`,`rg_id`,`order_id`,`user_id`,`name`,`tel`,`status`,`register_time`,`update_time`) values ('402848817cc0c09e017cc0c11bad0000',NULL,NULL,NULL,'张三','15622222222','启用','2022-03-15 17:13:47','2022-03-15 08:15:12'),('402848817cc0c09e017cc0d03d0f0002',NULL,NULL,NULL,'李四','12344444444','启用','2022-03-15 17:13:49','2022-03-15 11:22:31'),('402848817cc0c09e017cc0d056230003',NULL,NULL,NULL,'王五','12312121212','0','2021-11-14 22:12:56','2021-10-27 08:14:17');

/*Table structure for table `fix_user` */

DROP TABLE IF EXISTS `fix_user`;

CREATE TABLE `fix_user` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `fix_goods_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `register_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `fix_user` */

insert  into `fix_user`(`id`,`fix_goods_id`,`name`,`phone`,`sex`,`age`,`status`,`register_time`,`update_time`) values ('402848817d1d6792017d1ea3dee80006','','李四','12121','1',0,'1','2021-11-14 13:29:56','2022-04-06 15:02:19'),('402848817d1ee52a017d1ee8f1080000','2c9f80e57fe2c9b5017fe4334f9c0023','张三','121321212','1',0,'1','2021-11-14 14:45:22','2022-04-01 08:17:56'),('402848817d31450b017d330e612c0006','','王五','ccc','0',12,'0','2021-11-18 12:38:40','2022-03-17 02:37:35'),('8a8aa5097d79aef0017d7a3661cb0002','','赵六','11','0',11,'0','2021-12-02 08:15:24','2021-12-02 09:55:57');

/*Table structure for table `oauth_access_token` */

DROP TABLE IF EXISTS `oauth_access_token`;

CREATE TABLE `oauth_access_token` (
  `token_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `token` blob,
  `authentication_id` varchar(48) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_name` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `client_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `authentication` blob,
  `refresh_token` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`authentication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_access_token` */

/*Table structure for table `oauth_approvals` */

DROP TABLE IF EXISTS `oauth_approvals`;

CREATE TABLE `oauth_approvals` (
  `userId` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `clientId` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `scope` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `status` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `expiresAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lastModifiedAt` timestamp NOT NULL DEFAULT '2021-01-01 01:01:01'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_approvals` */

/*Table structure for table `oauth_client_details` */

DROP TABLE IF EXISTS `oauth_client_details`;

CREATE TABLE `oauth_client_details` (
  `client_id` varchar(48) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `resource_ids` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `client_secret` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `scope` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `authorized_grant_types` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `web_server_redirect_uri` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `authorities` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `access_token_validity` int DEFAULT NULL,
  `refresh_token_validity` int DEFAULT NULL,
  `additional_information` varchar(4096) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `autoapprove` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_client_details` */

insert  into `oauth_client_details`(`client_id`,`resource_ids`,`client_secret`,`scope`,`authorized_grant_types`,`web_server_redirect_uri`,`authorities`,`access_token_validity`,`refresh_token_validity`,`additional_information`,`autoapprove`) values ('app',NULL,'app','app','password,refresh_token',NULL,NULL,NULL,NULL,NULL,NULL),('RsWebApp',NULL,'$2a$10$RZcmDGPDaClSxBRQHf0brunLl6Rt7Adab7ZYwQK5jUAAL2ChX0F4O','app','authorization_code,password,refresh_token,client_credentials',NULL,NULL,43200,43200,NULL,NULL);

/*Table structure for table `oauth_client_token` */

DROP TABLE IF EXISTS `oauth_client_token`;

CREATE TABLE `oauth_client_token` (
  `token_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `token` blob,
  `authentication_id` varchar(48) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_name` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `client_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`authentication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_client_token` */

/*Table structure for table `oauth_code` */

DROP TABLE IF EXISTS `oauth_code`;

CREATE TABLE `oauth_code` (
  `code` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `authentication` blob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_code` */

/*Table structure for table `oauth_refresh_token` */

DROP TABLE IF EXISTS `oauth_refresh_token`;

CREATE TABLE `oauth_refresh_token` (
  `token_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `token` blob,
  `authentication` blob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `oauth_refresh_token` */

insert  into `oauth_refresh_token`(`token_id`,`token`,`authentication`) values ('b96e057b4e1c4920428e833db48d4c15','��\0sr\0Lorg.springframework.security.oauth2.common.DefaultExpiringOAuth2RefreshToken/�Gc��ɷ\0L\0\nexpirationt\0Ljava/util/Date;xr\0Dorg.springframework.security.oauth2.common.DefaultOAuth2RefreshTokens�\ncT�^\0L\0valuet\0Ljava/lang/String;xpt\0$b012d487-a908-43af-a8ef-53c5399c8bd6sr\0java.util.Datehj�KYt\0\0xpw\0\0a;tɎx','��\0sr\0Aorg.springframework.security.oauth2.provider.OAuth2Authentication�@bR\0L\0\rstoredRequestt\0<Lorg/springframework/security/oauth2/provider/OAuth2Request;L\0userAuthenticationt\02Lorg/springframework/security/core/Authentication;xr\0Gorg.springframework.security.authentication.AbstractAuthenticationTokenӪ(~nGd\0Z\0\rauthenticatedL\0authoritiest\0Ljava/util/Collection;L\0detailst\0Ljava/lang/Object;xp\0sr\0&java.util.Collections$UnmodifiableList�%1��\0L\0listt\0Ljava/util/List;xr\0,java.util.Collections$UnmodifiableCollectionB\0��^�\0L\0cq\0~\0xpsr\0java.util.ArrayListx����a�\0I\0sizexp\0\0\0	w\0\0\0	sr\0Borg.springframework.security.core.authority.SimpleGrantedAuthority\0\0\0\0\0\0�\0L\0rolet\0Ljava/lang/String;xpt\0\nROLE_adminsq\0~\0\rt\0apidocsq\0~\0\rt\0database/logsq\0~\0\rt\0systemsq\0~\0\rt\0user/addsq\0~\0\rt\0user/deletesq\0~\0\rt\0	user/editsq\0~\0\rt\0	user/viewsq\0~\0\rt\0userListxq\0~\0psr\0:org.springframework.security.oauth2.provider.OAuth2Request\0\0\0\0\0\0\0\0Z\0approvedL\0authoritiesq\0~\0L\0\nextensionst\0Ljava/util/Map;L\0redirectUriq\0~\0L\0refresht\0;Lorg/springframework/security/oauth2/provider/TokenRequest;L\0resourceIdst\0Ljava/util/Set;L\0\rresponseTypesq\0~\0$xr\08org.springframework.security.oauth2.provider.BaseRequest6(z>�qi�\0L\0clientIdq\0~\0L\0requestParametersq\0~\0\"L\0scopeq\0~\0$xpt\0webAppsr\0%java.util.Collections$UnmodifiableMap��t�B\0L\0mq\0~\0\"xpsr\0java.util.HashMap���`�\0F\0\nloadFactorI\0	thresholdxp?@\0\0\0\0\0w\0\0\0\0\0\0t\0\ngrant_typet\0passwordt\0usernamet\0adminxsr\0%java.util.Collections$UnmodifiableSet��я��U\0\0xq\0~\0	sr\0java.util.LinkedHashSet�l�Z��*\0\0xr\0java.util.HashSet�D�����4\0\0xpw\0\0\0?@\0\0\0\0\0t\0appxsq\0~\03w\0\0\0?@\0\0\0\0\0\0xsq\0~\0*?@\0\0\0\0\0\0w\0\0\0\0\0\0\0xppsq\0~\03w\0\0\0?@\0\0\0\0\0\0xsq\0~\03w\0\0\0?@\0\0\0\0\0\0xsr\0Oorg.springframework.security.authentication.UsernamePasswordAuthenticationToken\0\0\0\0\0\0�\0L\0credentialsq\0~\0L\0	principalq\0~\0xq\0~\0sq\0~\0sq\0~\0\0\0\0	w\0\0\0	q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0xq\0~\0=sr\0java.util.LinkedHashMap4�N\\l��\0Z\0accessOrderxq\0~\0*?@\0\0\0\0\0w\0\0\0\0\0\0q\0~\0,q\0~\0-q\0~\0.q\0~\0/x\0psr\02org.springframework.security.core.userdetails.User\0\0\0\0\0\0�\0Z\0accountNonExpiredZ\0accountNonLockedZ\0credentialsNonExpiredZ\0enabledL\0authoritiesq\0~\0$L\0passwordq\0~\0L\0usernameq\0~\0xpsq\0~\00sr\0java.util.TreeSetݘP���[\0\0xpsr\0Forg.springframework.security.core.userdetails.User$AuthorityComparator\0\0\0\0\0\0�\0\0xpw\0\0\0	q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0q\0~\0xpt\0admin');

/*Table structure for table `rs_menu` */

DROP TABLE IF EXISTS `rs_menu`;

CREATE TABLE `rs_menu` (
  `id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '菜单编码',
  `p_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '父菜单ID',
  `menu_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '名称',
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '请求地址',
  `is_menu` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '是否是菜单',
  `level` int DEFAULT NULL COMMENT '菜单层级',
  `sort` int DEFAULT NULL COMMENT '菜单排序',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `FK_CODE` (`code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `rs_menu` */

insert  into `rs_menu`(`id`,`code`,`p_id`,`menu_name`,`url`,`is_menu`,`level`,`sort`,`status`,`icon`,`create_time`,`update_time`) values ('0','root','-1','root',NULL,'0',0,1,'0',NULL,NULL,NULL),('1','system_index','0','系统首页','/dashboard','1',0,1,'0',NULL,'2021-11-26 14:50:05',NULL),('10','user_address','3','用户地址管理','/UserAddresslist','1',2,1,'1',NULL,'2021-11-27 16:37:34',NULL),('11','user_points','3','用户积分管理','/Pointslist','1',2,1,'1',NULL,'2021-11-27 16:38:02',NULL),('12','user_grade','3','用户积分等级管理','/Gradelist','1',2,1,'1',NULL,'2021-11-27 16:38:31',NULL),('13','user_comment','3','用户评论','/Commentlist','1',2,1,'1',NULL,'2021-11-27 16:39:07',NULL),('14','banner_manage','4','轮播图管理','/Bannerlist','1',2,1,'1',NULL,'2021-11-27 16:39:41',NULL),('15','recycle_goods','4','回收物品列表管理','/RecycleGoodslist','1',2,1,'1',NULL,'2021-11-27 16:40:42',NULL),('16','recycle_category_goods','4','回收物品分类管理','/RecycleGoodslist','1',2,1,'1',NULL,'2021-11-27 16:41:37',NULL),('17','donate_goods','4','捐赠物品管理','/DonateGoodslist','1',2,1,'1',NULL,'2021-11-27 16:42:13',NULL),('18','fix_goods','4','维修物品管理','/FixGoodslist','1',2,1,'1',NULL,'2021-11-27 16:42:40',NULL),('2','system','-1','系统首页','/index','1',1,1,'1',NULL,'2021-11-27 16:32:50',NULL),('21','role_manage','3','角色列表','/RoleList','1',2,1,'1',NULL,NULL,NULL),('22','menu_manage','4','菜单管理','/MenuList','1',1,1,'1',NULL,NULL,NULL),('23','user_list','3','用户数据','/Userlist','1',2,1,'1',NULL,NULL,NULL),('3','user_manage','1','用户管理',NULL,'1',1,1,'1',NULL,'2021-11-27 16:33:20',NULL),('4','data_manage','1','数据管理',NULL,'1',1,1,'1',NULL,'2021-11-27 16:33:50',NULL),('5','order_manage','4','订单管理','/Orderlist','1',2,1,'1',NULL,'2021-11-27 16:34:17',NULL),('6','activity_manage','4','活动管理','/Activitylist','1',2,1,'1',NULL,'2021-11-27 16:34:42',NULL),('7','points_manage','4','积分管理','/GoodsGradelist','1',2,1,'1',NULL,'2021-11-27 16:35:08',NULL),('8','deliver_user','3','物流人员管理','/DeliverUserlist','1',2,1,'1',NULL,'2021-11-27 16:36:38',NULL),('9','fix_user','3','维修人员管理','/FixUserlist','1',2,1,'1',NULL,'2021-11-27 16:37:11',NULL);

/*Table structure for table `rs_permission` */

DROP TABLE IF EXISTS `rs_permission`;

CREATE TABLE `rs_permission` (
  `id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `role_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `menu_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `xu_permission_unique` (`role_id`,`menu_id`) USING BTREE,
  KEY `fk_xc_permission_menu_id` (`menu_id`) USING BTREE,
  CONSTRAINT `rs_permission_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `rs_menu` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `rs_permission_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `rs_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `rs_permission` */

insert  into `rs_permission`(`id`,`role_id`,`menu_id`,`create_time`) values ('1','1','1','2021-11-26 14:50:22'),('10','1','10','2021-11-27 16:46:59'),('11','1','11','2021-11-27 16:47:06'),('12','1','12','2021-11-27 16:47:17'),('13','1','13','2021-11-27 16:47:24'),('14','1','14','2021-11-27 16:47:32'),('15','1','15','2021-11-27 16:47:43'),('16','1','16','2021-11-27 16:47:51'),('17','1','17','2021-11-27 16:48:02'),('2','1','2','2021-11-27 16:43:10'),('3','1','3','2021-11-27 16:43:22'),('4','1','4','2021-11-27 16:43:35'),('5','1','5','2021-11-27 16:43:45'),('6','1','6','2021-11-27 16:46:27'),('7','1','7','2021-11-27 16:46:35'),('8','1','8','2021-11-27 16:46:42'),('9','1','9','2021-11-27 16:46:50');

/*Table structure for table `rs_role` */

DROP TABLE IF EXISTS `rs_role`;

CREATE TABLE `rs_role` (
  `id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `role_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `role_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_name` (`role_name`) USING BTREE,
  UNIQUE KEY `unique_role_value` (`role_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `rs_role` */

insert  into `rs_role`(`id`,`role_name`,`role_code`,`description`,`create_time`,`update_time`,`status`) values ('1','超级管理员','1','1','2021-11-26 14:46:46',NULL,'1'),('2','普通用户','2','1','2021-11-27 16:44:18',NULL,'1'),('3','快递员','3','1','2022-03-27 20:08:31',NULL,'1'),('4','维修人员','4','1','2022-03-27 20:08:50',NULL,'1');

/*Table structure for table `rs_user` */

DROP TABLE IF EXISTS `rs_user`;

CREATE TABLE `rs_user` (
  `id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `username` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `password` varchar(96) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `salt` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `name` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `userpic` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '头像',
  `utype` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `birthday` datetime DEFAULT NULL,
  `sex` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `email` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `qq` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `status` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户状态',
  `create_time` datetime NOT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `rs_user` */

insert  into `rs_user`(`id`,`username`,`password`,`salt`,`name`,`userpic`,`utype`,`birthday`,`sex`,`email`,`phone`,`qq`,`status`,`create_time`,`update_time`) values ('1','111','$2a$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2','','超管','group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg','1','2021-11-27 16:31:58','1','12131@qq.com','12313',NULL,'1','2021-11-26 14:45:34',NULL),('2','普信','$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2','','普信','group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg','1',NULL,'0',NULL,NULL,NULL,'启用','2021-11-27 16:45:07','2021-12-01 14:22:45'),('2c9f80e57f63578c017f8cfdc101001b','123','$2a$10$eyISlIwMrbwuOrwxGcQQo.LOFLXEJLA1liGV3IAGWZr5VnYnior1K',NULL,'123','group1/M00/00/02/rB8AQ2IwYZmABhw7AA-67Xw26eg889.jpg','1',NULL,'女','123','123',NULL,'1','2022-03-15 09:51:54',NULL),('2c9f80e57f63578c017f8d02d5e60047','333','$2a$10$e.jvKNRGHR4AqlS/whACH.DfG2SNbNuOc3hYtGv7qBSOYtP10Bo8q',NULL,'333','group1/M00/00/02/rB8AQ2IwYvCAJbSkAACA_z2k7NU670.jpg','1',NULL,'女','123','1231',NULL,'1','2022-03-15 09:57:28',NULL),('2c9f80e57f63578c017fcb3d1c970076','1115','$2a$10$XVrvTCUBYyC3pJkzvYfzRO9D23WLGYP7UClHP4it1XUl/t0dj4KjS',NULL,'1115','group1/M00/00/02/rB8AQ2JAUSqAZPttAABLOOn9ZJA866.png','1',NULL,'男','11111111','111111111',NULL,'1','2022-03-27 11:57:34',NULL),('3','admin','$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2',NULL,'admin','group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg','1',NULL,'1','123123','213',NULL,'启用','2021-11-27 16:45:52','2021-12-02 08:14:47'),('8a8aa5097d79aef0017d7a35aa620000','test','$2a$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2',NULL,'test','group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg','1',NULL,'0','11','11',NULL,'1','2021-12-02 08:14:37',NULL);

/*Table structure for table `rs_user_role` */

DROP TABLE IF EXISTS `rs_user_role`;

CREATE TABLE `rs_user_role` (
  `id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `role_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `creator` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_xc_user_role_user_id` (`user_id`) USING BTREE,
  KEY `fk_xc_user_role_role_id` (`role_id`) USING BTREE,
  CONSTRAINT `rs_user_role_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `rs_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `rs_user_role_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `rs_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Data for the table `rs_user_role` */

insert  into `rs_user_role`(`id`,`user_id`,`role_id`,`create_time`,`creator`) values ('1','1','1','2021-11-26 14:46:56','admin'),('2','2','2','2021-11-27 16:44:41','admin'),('3','8a8aa5097d79aef0017d7a35aa620000','1','2023-08-02 11:38:42','admin');

/*Table structure for table `user_address` */

DROP TABLE IF EXISTS `user_address`;

CREATE TABLE `user_address` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `member_id` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '用户id',
  `provinces` int DEFAULT NULL COMMENT '省id',
  `city` int DEFAULT NULL COMMENT '市id',
  `area` int DEFAULT NULL COMMENT '区id',
  `address_name` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `address_details` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `is_default` tinyint DEFAULT '0' COMMENT '默认地址',
  `zip_code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '邮编',
  `realname` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `home_phone` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '家庭号码',
  `mobile` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '手机号码',
  `address_status` tinyint DEFAULT '1' COMMENT '状态(-1:已删除,0:禁用,1:正常)',
  `email` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '邮箱地址',
  `user_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_address_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='会员收货地址';

/*Data for the table `user_address` */

insert  into `user_address`(`id`,`member_id`,`provinces`,`city`,`area`,`address_name`,`address_details`,`is_default`,`zip_code`,`realname`,`home_phone`,`mobile`,`address_status`,`email`,`user_id`,`status`) values ('2c9f80e57f63578c017f8bb5fa680013',NULL,0,0,0,'北京市-市辖区-东城区','111',1,NULL,'111',NULL,'11',0,NULL,'8a8aa5097d79aef0017d7a35aa620000',NULL),('2c9f80e57f63578c017f95b5ce230067','null',0,0,0,'福建省-福州市-鼓楼区','白起q',1,'null','333','null','1231',0,'null','1',NULL),('2c9f80e57f63578c017f95c02612006a',NULL,0,0,0,'北京市-市辖区-东城区','good',0,NULL,'dfd',NULL,'1231',0,NULL,'1',NULL),('402848817d7a70b1017d7a71d3d40000',NULL,0,0,0,'北京市-市辖区-东城区','123',0,'123','231',NULL,'12313',1,'2312','1',NULL),('402848817d7a70b1017d7aba52ad0008','null',0,0,0,'浙江省-金华市-永康市','0000',1,'null','test','null','12313',0,'null','1',NULL);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
