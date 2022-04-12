/*
Navicat MySQL Data Transfer

Source Server         : 49.7.205.140
Source Server Version : 80025
Source Host           : 49.7.205.140:3306
Source Database       : rs_user

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2022-04-12 09:44:50
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `rating` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `comment_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES ('2c9f80e57f63578c017f95bba11c0068', '2c9f80e57f63578c017f8d02d5e60047', '1', 'good!', '1', '2022-03-17 02:36:16', null);
INSERT INTO `comment` VALUES ('2c9f80e57f63578c017f95bcd5bb0069', '2c9f80e57f63578c017f8d02d5e60047', '1', 'good', '1', '2022-03-17 02:37:35', null);
INSERT INTO `comment` VALUES ('2c9f80e57f63578c017f95c10b18006b', '2c9f80e57f63578c017f8d02d5e60047', '1', 'nice', '1', '2022-03-17 02:42:11', null);
INSERT INTO `comment` VALUES ('2c9f80e57f63578c017f96620a0c006d', '1', '1', 'goof', '1', '2022-03-17 05:38:02', null);
INSERT INTO `comment` VALUES ('2c9f80e57f63578c017f9663bd54006e', '1', '1', 'good', '1', '2022-03-17 05:39:53', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe43112610000', '1', '3', '1111', '1', '2022-04-01 08:14:55', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe43470f00001', '1', '3', '111', '1', '2022-04-01 08:18:36', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe43692160002', '1', '5', '111', '1', '2022-04-01 08:20:56', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe43998810003', '1', '5', '1111', '1', '2022-04-01 08:24:14', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe9b4afa30004', '1', '5', '11', '1', '2022-04-02 09:56:47', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fe9c68a8f0005', '1', '5', '11', '1', '2022-04-02 10:16:17', null);
INSERT INTO `comment` VALUES ('2c9f80e57fdabbf3017fff65d8080006', '1', '3', '11', '1', '2022-04-06 15:02:19', null);

-- ----------------------------
-- Table structure for deliver_user
-- ----------------------------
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

-- ----------------------------
-- Records of deliver_user
-- ----------------------------
INSERT INTO `deliver_user` VALUES ('402848817cc0c09e017cc0c11bad0000', null, null, null, '张三', '15622222222', '启用', '2022-03-15 17:13:47', '2022-03-15 08:15:12');
INSERT INTO `deliver_user` VALUES ('402848817cc0c09e017cc0d03d0f0002', null, null, null, '李四', '12344444444', '启用', '2022-03-15 17:13:49', '2022-03-15 11:22:31');
INSERT INTO `deliver_user` VALUES ('402848817cc0c09e017cc0d056230003', null, null, null, '王五', '12312121212', '0', '2021-11-14 22:12:56', '2021-10-27 08:14:17');

-- ----------------------------
-- Table structure for fix_user
-- ----------------------------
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

-- ----------------------------
-- Records of fix_user
-- ----------------------------
INSERT INTO `fix_user` VALUES ('402848817d1d6792017d1ea3dee80006', '', '李四', '12121', '1', '0', '1', '2021-11-14 13:29:56', '2022-04-06 15:02:19');
INSERT INTO `fix_user` VALUES ('402848817d1ee52a017d1ee8f1080000', '2c9f80e57fe2c9b5017fe4334f9c0023', '张三', '121321212', '1', '0', '1', '2021-11-14 14:45:22', '2022-04-01 08:17:56');
INSERT INTO `fix_user` VALUES ('402848817d31450b017d330e612c0006', '', '王五', 'ccc', '0', '12', '0', '2021-11-18 12:38:40', '2022-03-17 02:37:35');
INSERT INTO `fix_user` VALUES ('8a8aa5097d79aef0017d7a3661cb0002', '', '赵六', '11', '0', '11', '0', '2021-12-02 08:15:24', '2021-12-02 09:55:57');

-- ----------------------------
-- Table structure for oauth_access_token
-- ----------------------------
DROP TABLE IF EXISTS `oauth_access_token`;
CREATE TABLE `oauth_access_token` (
  `token_id` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `token` blob,
  `authentication_id` varchar(48) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `client_id` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `authentication` blob,
  `refresh_token` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`authentication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_access_token
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_approvals
-- ----------------------------
DROP TABLE IF EXISTS `oauth_approvals`;
CREATE TABLE `oauth_approvals` (
  `userId` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `clientId` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `scope` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `status` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `expiresAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lastModifiedAt` timestamp NOT NULL DEFAULT '2021-01-01 01:01:01'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_approvals
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_client_details
-- ----------------------------
DROP TABLE IF EXISTS `oauth_client_details`;
CREATE TABLE `oauth_client_details` (
  `client_id` varchar(48) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `resource_ids` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `client_secret` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `scope` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `authorized_grant_types` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `web_server_redirect_uri` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `authorities` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `access_token_validity` int DEFAULT NULL,
  `refresh_token_validity` int DEFAULT NULL,
  `additional_information` varchar(4096) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `autoapprove` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_client_details
-- ----------------------------
INSERT INTO `oauth_client_details` VALUES ('app', null, 'app', 'app', 'password,refresh_token', null, null, null, null, null, null);
INSERT INTO `oauth_client_details` VALUES ('RsWebApp', null, '$2a$10$RZcmDGPDaClSxBRQHf0brunLl6Rt7Adab7ZYwQK5jUAAL2ChX0F4O', 'app', 'authorization_code,password,refresh_token,client_credentials', null, null, '43200', '43200', null, null);

-- ----------------------------
-- Table structure for oauth_client_token
-- ----------------------------
DROP TABLE IF EXISTS `oauth_client_token`;
CREATE TABLE `oauth_client_token` (
  `token_id` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `token` blob,
  `authentication_id` varchar(48) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `client_id` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`authentication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_client_token
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_code
-- ----------------------------
DROP TABLE IF EXISTS `oauth_code`;
CREATE TABLE `oauth_code` (
  `code` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `authentication` blob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_code
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_refresh_token
-- ----------------------------
DROP TABLE IF EXISTS `oauth_refresh_token`;
CREATE TABLE `oauth_refresh_token` (
  `token_id` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `token` blob,
  `authentication` blob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of oauth_refresh_token
-- ----------------------------
INSERT INTO `oauth_refresh_token` VALUES ('b96e057b4e1c4920428e833db48d4c15', 0xEFBFBDEFBFBD00057372004C6F72672E737072696E676672616D65776F726B2E73656375726974792E6F61757468322E636F6D6D6F6E2E44656661756C744578706972696E674F417574683252656672657368546F6B656E2FEFBFBD4763EFBFBDEFBFBDC9B70200014C000A65787069726174696F6E7400104C6A6176612F7574696C2F446174653B787200446F72672E737072696E676672616D65776F726B2E73656375726974792E6F61757468322E636F6D6D6F6E2E44656661756C744F417574683252656672657368546F6B656E73EFBFBD0E0A6354EFBFBD5E0200014C000576616C75657400124C6A6176612F6C616E672F537472696E673B787074002462303132643438372D613930382D343361662D613865662D3533633533393963386264367372000E6A6176612E7574696C2E44617465686AEFBFBD014B59741903000078707708000001613B74C98E78, 0xEFBFBDEFBFBD0005737200416F72672E737072696E676672616D65776F726B2E73656375726974792E6F61757468322E70726F76696465722E4F417574683241757468656E7469636174696F6EEFBFBD400B02166252130200024C000D73746F7265645265717565737474003C4C6F72672F737072696E676672616D65776F726B2F73656375726974792F6F61757468322F70726F76696465722F4F4175746832526571756573743B4C00127573657241757468656E7469636174696F6E7400324C6F72672F737072696E676672616D65776F726B2F73656375726974792F636F72652F41757468656E7469636174696F6E3B787200476F72672E737072696E676672616D65776F726B2E73656375726974792E61757468656E7469636174696F6E2E416273747261637441757468656E7469636174696F6E546F6B656ED3AA287E6E47640E0200035A000D61757468656E746963617465644C000B617574686F7269746965737400164C6A6176612F7574696C2F436F6C6C656374696F6E3B4C000764657461696C737400124C6A6176612F6C616E672F4F626A6563743B787000737200266A6176612E7574696C2E436F6C6C656374696F6E7324556E6D6F6469666961626C654C697374EFBFBD0F2531EFBFBDEFBFBD100200014C00046C6973747400104C6A6176612F7574696C2F4C6973743B7872002C6A6176612E7574696C2E436F6C6C656374696F6E7324556E6D6F6469666961626C65436F6C6C656374696F6E194200EFBFBDEFBFBD5EEFBFBD1E0200014C00016371007E00047870737200136A6176612E7574696C2E41727261794C69737478EFBFBDEFBFBD1DEFBFBDEFBFBD61EFBFBD03000149000473697A65787000000009770400000009737200426F72672E737072696E676672616D65776F726B2E73656375726974792E636F72652E617574686F726974792E53696D706C654772616E746564417574686F7269747900000000000001EFBFBD0200014C0004726F6C657400124C6A6176612F6C616E672F537472696E673B787074000A524F4C455F61646D696E7371007E000D740006617069646F637371007E000D74000C64617461626173652F6C6F677371007E000D74000673797374656D7371007E000D740008757365722F6164647371007E000D74000B757365722F64656C6574657371007E000D740009757365722F656469747371007E000D740009757365722F766965777371007E000D740008757365724C6973747871007E000C707372003A6F72672E737072696E676672616D65776F726B2E73656375726974792E6F61757468322E70726F76696465722E4F41757468325265717565737400000000000000010200075A0008617070726F7665644C000B617574686F72697469657371007E00044C000A657874656E73696F6E7374000F4C6A6176612F7574696C2F4D61703B4C000B726564697265637455726971007E000E4C00077265667265736874003B4C6F72672F737072696E676672616D65776F726B2F73656375726974792F6F61757468322F70726F76696465722F546F6B656E526571756573743B4C000B7265736F7572636549647374000F4C6A6176612F7574696C2F5365743B4C000D726573706F6E7365547970657371007E0024787200386F72672E737072696E676672616D65776F726B2E73656375726974792E6F61757468322E70726F76696465722E426173655265717565737436287A3EEFBFBD7169EFBFBD0200034C0008636C69656E74496471007E000E4C001172657175657374506172616D657465727371007E00224C000573636F706571007E00247870740006776562417070737200256A6176612E7574696C2E436F6C6C656374696F6E7324556E6D6F6469666961626C654D6170EFBFBDEFBFBD74EFBFBD07420200014C00016D71007E00227870737200116A6176612E7574696C2E486173684D61700507EFBFBDEFBFBDEFBFBD1660EFBFBD03000246000A6C6F6164466163746F724900097468726573686F6C6478703F400000000000037708000000040000000274000A6772616E745F7479706574000870617373776F7264740008757365726E616D6574000561646D696E78737200256A6176612E7574696C2E436F6C6C656374696F6E7324556E6D6F6469666961626C65536574EFBFBD1DEFBFBDD18FEFBFBDEFBFBD550200007871007E0009737200176A6176612E7574696C2E4C696E6B656448617368536574EFBFBD6CEFBFBD5AEFBFBDEFBFBD2A1E020000787200116A6176612E7574696C2E48617368536574EFBFBD44EFBFBDEFBFBDEFBFBDEFBFBDEFBFBD340300007870770C000000103F4000000000000174000361707078017371007E0033770C000000103F40000000000000787371007E002A3F40000000000000770800000010000000007870707371007E0033770C000000103F40000000000000787371007E0033770C000000103F40000000000000787372004F6F72672E737072696E676672616D65776F726B2E73656375726974792E61757468656E7469636174696F6E2E557365726E616D6550617373776F726441757468656E7469636174696F6E546F6B656E00000000000001EFBFBD0200024C000B63726564656E7469616C7371007E00054C00097072696E636970616C71007E00057871007E0003017371007E00077371007E000B0000000977040000000971007E000F71007E001171007E001371007E001571007E001771007E001971007E001B71007E001D71007E001F7871007E003D737200176A6176612E7574696C2E4C696E6B6564486173684D617034EFBFBD4E5C106CEFBFBDEFBFBD0200015A000B6163636573734F726465727871007E002A3F400000000000067708000000080000000271007E002C71007E002D71007E002E71007E002F780070737200326F72672E737072696E676672616D65776F726B2E73656375726974792E636F72652E7573657264657461696C732E5573657200000000000001EFBFBD0200075A00116163636F756E744E6F6E457870697265645A00106163636F756E744E6F6E4C6F636B65645A001563726564656E7469616C734E6F6E457870697265645A0007656E61626C65644C000B617574686F72697469657371007E00244C000870617373776F726471007E000E4C0008757365726E616D6571007E000E7870010101017371007E0030737200116A6176612E7574696C2E54726565536574DD9850EFBFBDEFBFBDEFBFBD5B0300007870737200466F72672E737072696E676672616D65776F726B2E73656375726974792E636F72652E7573657264657461696C732E5573657224417574686F72697479436F6D70617261746F7200000000000001EFBFBD020000787077040000000971007E000F71007E001171007E001371007E001571007E001771007E001971007E001B71007E001D71007E001F787074000561646D696E);

-- ----------------------------
-- Table structure for rs_menu
-- ----------------------------
DROP TABLE IF EXISTS `rs_menu`;
CREATE TABLE `rs_menu` (
  `id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '菜单编码',
  `p_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '父菜单ID',
  `menu_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '名称',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '请求地址',
  `is_menu` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '是否是菜单',
  `level` int DEFAULT NULL COMMENT '菜单层级',
  `sort` int DEFAULT NULL COMMENT '菜单排序',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `FK_CODE` (`code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of rs_menu
-- ----------------------------
INSERT INTO `rs_menu` VALUES ('1', '1', '', 'test', null, '0', '1', null, '0', null, '2021-11-26 14:50:05', null);
INSERT INTO `rs_menu` VALUES ('10', 'user_address', '3', '用户地址管理', '', '1', '2', null, '1', null, '2021-11-27 16:37:34', null);
INSERT INTO `rs_menu` VALUES ('11', 'user_points', '3', '用户积分管理', '', '1', '2', null, '1', null, '2021-11-27 16:38:02', null);
INSERT INTO `rs_menu` VALUES ('12', 'user_grade', '3', '用户积分等级管理', '', '1', '2', null, '1', null, '2021-11-27 16:38:31', null);
INSERT INTO `rs_menu` VALUES ('13', 'user_comment', '3', '用户评论', null, '1', '2', null, '1', null, '2021-11-27 16:39:07', null);
INSERT INTO `rs_menu` VALUES ('14', 'banner_manage', '4', '轮播图管理', null, '1', '2', null, '1', null, '2021-11-27 16:39:41', null);
INSERT INTO `rs_menu` VALUES ('15', 'recycle_goods', '4', '回收物品列表管理', null, '1', '2', null, '1', null, '2021-11-27 16:40:42', null);
INSERT INTO `rs_menu` VALUES ('16', 'recycle_category_goods', '4', '回收物品分类管理', null, '1', '2', null, '1', null, '2021-11-27 16:41:37', null);
INSERT INTO `rs_menu` VALUES ('17', 'donate_goods', '4', '捐赠物品管理', null, '1', '2', null, '1', null, '2021-11-27 16:42:13', null);
INSERT INTO `rs_menu` VALUES ('18', 'fix_goods', '4', '维修物品管理', null, '1', '2', null, '1', null, '2021-11-27 16:42:40', null);
INSERT INTO `rs_menu` VALUES ('2', 'system', null, '系统首页', null, '1', '1', null, '1', null, '2021-11-27 16:32:50', null);
INSERT INTO `rs_menu` VALUES ('3', 'user_manage', null, '用户管理', null, '1', '1', null, '1', null, '2021-11-27 16:33:20', null);
INSERT INTO `rs_menu` VALUES ('4', 'data_manage', null, '数据管理', null, '1', '1', null, '1', null, '2021-11-27 16:33:50', null);
INSERT INTO `rs_menu` VALUES ('5', 'order_manage', null, '订单管理', null, '1', '1', null, '1', null, '2021-11-27 16:34:17', null);
INSERT INTO `rs_menu` VALUES ('6', 'activity_manage', null, '活动管理', null, '1', '1', null, '1', null, '2021-11-27 16:34:42', null);
INSERT INTO `rs_menu` VALUES ('7', 'points_manage', null, '积分管理', null, '1', '1', null, '1', null, '2021-11-27 16:35:08', null);
INSERT INTO `rs_menu` VALUES ('8', 'deliver_user', '3', '物流人员管理', '', '1', '2', null, '1', null, '2021-11-27 16:36:38', null);
INSERT INTO `rs_menu` VALUES ('9', 'fix_user', '3', '维修人员管理', '', '1', '2', null, '1', null, '2021-11-27 16:37:11', null);

-- ----------------------------
-- Table structure for rs_permission
-- ----------------------------
DROP TABLE IF EXISTS `rs_permission`;
CREATE TABLE `rs_permission` (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `menu_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `xu_permission_unique` (`role_id`,`menu_id`) USING BTREE,
  KEY `fk_xc_permission_menu_id` (`menu_id`) USING BTREE,
  CONSTRAINT `rs_permission_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `rs_menu` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `rs_permission_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `rs_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of rs_permission
-- ----------------------------
INSERT INTO `rs_permission` VALUES ('1', '1', '1', '2021-11-26 14:50:22');
INSERT INTO `rs_permission` VALUES ('10', '1', '10', '2021-11-27 16:46:59');
INSERT INTO `rs_permission` VALUES ('11', '1', '11', '2021-11-27 16:47:06');
INSERT INTO `rs_permission` VALUES ('12', '1', '12', '2021-11-27 16:47:17');
INSERT INTO `rs_permission` VALUES ('13', '1', '13', '2021-11-27 16:47:24');
INSERT INTO `rs_permission` VALUES ('14', '1', '14', '2021-11-27 16:47:32');
INSERT INTO `rs_permission` VALUES ('15', '1', '15', '2021-11-27 16:47:43');
INSERT INTO `rs_permission` VALUES ('16', '1', '16', '2021-11-27 16:47:51');
INSERT INTO `rs_permission` VALUES ('17', '1', '17', '2021-11-27 16:48:02');
INSERT INTO `rs_permission` VALUES ('2', '1', '2', '2021-11-27 16:43:10');
INSERT INTO `rs_permission` VALUES ('3', '1', '3', '2021-11-27 16:43:22');
INSERT INTO `rs_permission` VALUES ('4', '1', '4', '2021-11-27 16:43:35');
INSERT INTO `rs_permission` VALUES ('5', '1', '5', '2021-11-27 16:43:45');
INSERT INTO `rs_permission` VALUES ('6', '1', '6', '2021-11-27 16:46:27');
INSERT INTO `rs_permission` VALUES ('7', '1', '7', '2021-11-27 16:46:35');
INSERT INTO `rs_permission` VALUES ('8', '1', '8', '2021-11-27 16:46:42');
INSERT INTO `rs_permission` VALUES ('9', '1', '9', '2021-11-27 16:46:50');

-- ----------------------------
-- Table structure for rs_role
-- ----------------------------
DROP TABLE IF EXISTS `rs_role`;
CREATE TABLE `rs_role` (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `role_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_name` (`role_name`) USING BTREE,
  UNIQUE KEY `unique_role_value` (`role_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of rs_role
-- ----------------------------
INSERT INTO `rs_role` VALUES ('1', '超级管理员', '1', '1', '2021-11-26 14:46:46', null, '1');
INSERT INTO `rs_role` VALUES ('2', '普通用户', '2', '1', '2021-11-27 16:44:18', null, '1');
INSERT INTO `rs_role` VALUES ('3', '快递员', '3', '1', '2022-03-27 20:08:31', null, '1');
INSERT INTO `rs_role` VALUES ('4', '维修人员', '4', '1', '2022-03-27 20:08:50', null, '1');

-- ----------------------------
-- Table structure for rs_user
-- ----------------------------
DROP TABLE IF EXISTS `rs_user`;
CREATE TABLE `rs_user` (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `username` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(96) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `salt` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `userpic` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '头像',
  `utype` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `birthday` datetime DEFAULT NULL,
  `sex` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `email` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `phone` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `qq` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `status` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户状态',
  `create_time` datetime NOT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of rs_user
-- ----------------------------
INSERT INTO `rs_user` VALUES ('1', '111', '$2a$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2', '', '超管', 'group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '1', '2021-11-27 16:31:58', '1', '12131@qq.com', '12313', null, '1', '2021-11-26 14:45:34', null);
INSERT INTO `rs_user` VALUES ('2', '普信', '$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2', '', '普信', 'group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '1', null, '0', null, null, null, '启用', '2021-11-27 16:45:07', '2021-12-01 14:22:45');
INSERT INTO `rs_user` VALUES ('2c9f80e57f63578c017f8cfdc101001b', '123', '$2a$10$eyISlIwMrbwuOrwxGcQQo.LOFLXEJLA1liGV3IAGWZr5VnYnior1K', null, '123', 'group1/M00/00/02/rB8AQ2IwYZmABhw7AA-67Xw26eg889.jpg', '1', null, '女', '123', '123', null, '1', '2022-03-15 09:51:54', null);
INSERT INTO `rs_user` VALUES ('2c9f80e57f63578c017f8d02d5e60047', '333', '$2a$10$e.jvKNRGHR4AqlS/whACH.DfG2SNbNuOc3hYtGv7qBSOYtP10Bo8q', null, '333', 'group1/M00/00/02/rB8AQ2IwYvCAJbSkAACA_z2k7NU670.jpg', '1', null, '女', '123', '1231', null, '1', '2022-03-15 09:57:28', null);
INSERT INTO `rs_user` VALUES ('2c9f80e57f63578c017fcb3d1c970076', '1115', '$2a$10$XVrvTCUBYyC3pJkzvYfzRO9D23WLGYP7UClHP4it1XUl/t0dj4KjS', null, '1115', 'group1/M00/00/02/rB8AQ2JAUSqAZPttAABLOOn9ZJA866.png', '1', null, '男', '11111111', '111111111', null, '1', '2022-03-27 11:57:34', null);
INSERT INTO `rs_user` VALUES ('3', 'admin', '$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2', null, 'admin', 'group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '1', null, '1', '123123', '213', null, '启用', '2021-11-27 16:45:52', '2021-12-02 08:14:47');
INSERT INTO `rs_user` VALUES ('8a8aa5097d79aef0017d7a35aa620000', 'test', '$2a$10$MWwuAKMsqtd.5seWLkUYou/JAJWF7aeveVarTwEK5cNtNHUDsbvm2', null, 'test', 'group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '1', null, '0', '11', '11', null, '1', '2021-12-02 08:14:37', null);

-- ----------------------------
-- Table structure for rs_user_role
-- ----------------------------
DROP TABLE IF EXISTS `rs_user_role`;
CREATE TABLE `rs_user_role` (
  `id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `role_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `creator` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_xc_user_role_user_id` (`user_id`) USING BTREE,
  KEY `fk_xc_user_role_role_id` (`role_id`) USING BTREE,
  CONSTRAINT `rs_user_role_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `rs_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `rs_user_role_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `rs_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of rs_user_role
-- ----------------------------
INSERT INTO `rs_user_role` VALUES ('1', '1', '1', '2021-11-26 14:46:56', 'admin');
INSERT INTO `rs_user_role` VALUES ('2', '2', '2', '2021-11-27 16:44:41', 'admin');

-- ----------------------------
-- Table structure for user_address
-- ----------------------------
DROP TABLE IF EXISTS `user_address`;
CREATE TABLE `user_address` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `member_id` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '用户id',
  `provinces` int DEFAULT NULL COMMENT '省id',
  `city` int DEFAULT NULL COMMENT '市id',
  `area` int DEFAULT NULL COMMENT '区id',
  `address_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `address_details` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `is_default` tinyint DEFAULT '0' COMMENT '默认地址',
  `zip_code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '邮编',
  `realname` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `home_phone` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '家庭号码',
  `mobile` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '手机号码',
  `address_status` tinyint DEFAULT '1' COMMENT '状态(-1:已删除,0:禁用,1:正常)',
  `email` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '邮箱地址',
  `user_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_address_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='会员收货地址';

-- ----------------------------
-- Records of user_address
-- ----------------------------
INSERT INTO `user_address` VALUES ('2c9f80e57f63578c017f8bb5fa680013', null, '0', '0', '0', '北京市-市辖区-东城区', '111', '1', null, '111', null, '11', '0', null, '8a8aa5097d79aef0017d7a35aa620000', null);
INSERT INTO `user_address` VALUES ('2c9f80e57f63578c017f95b5ce230067', 'null', '0', '0', '0', '福建省-福州市-鼓楼区', '白起q', '1', 'null', '333', 'null', '1231', '0', 'null', '1', null);
INSERT INTO `user_address` VALUES ('2c9f80e57f63578c017f95c02612006a', null, '0', '0', '0', '北京市-市辖区-东城区', 'good', '0', null, 'dfd', null, '1231', '0', null, '1', null);
INSERT INTO `user_address` VALUES ('402848817d7a70b1017d7a71d3d40000', null, '0', '0', '0', '北京市-市辖区-东城区', '123', '0', '123', '231', null, '12313', '1', '2312', '1', null);
INSERT INTO `user_address` VALUES ('402848817d7a70b1017d7aba52ad0008', 'null', '0', '0', '0', '浙江省-金华市-永康市', '0000', '1', 'null', 'test', 'null', '12313', '0', 'null', '1', null);
