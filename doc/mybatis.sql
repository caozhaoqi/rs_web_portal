/*
Navicat MySQL Data Transfer

Source Server         : 49.7.205.140
Source Server Version : 80025
Source Host           : 49.7.205.140:3306
Source Database       : mybatis

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2022-04-12 09:44:15
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner` (
  `id` varchar(255) NOT NULL,
  `src` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `create_time` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES ('8a8084858012c67801801920c67b0002', '123', '1234', '孙玥月', '2022-04-11 14:56:59.933000');

-- ----------------------------
-- Table structure for canlendar
-- ----------------------------
DROP TABLE IF EXISTS `canlendar`;
CREATE TABLE `canlendar` (
  `id` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `dater` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of canlendar
-- ----------------------------
INSERT INTO `canlendar` VALUES ('8a8084857fdff655017fdff802770000', '111', '111', '111', '111', '2022-03-31 12:34:07');
INSERT INTO `canlendar` VALUES ('8a808485800709a501800f4d7b770014', 'e', 'w', 'w', 'w', '2022-04-09 17:09:38');
INSERT INTO `canlendar` VALUES ('8a808485800709a501800f4de84a0015', '', 'dgg', 'dg', '', '2022-04-09 17:10:06');
INSERT INTO `canlendar` VALUES ('8a8084858012c678018019354bf20004', '1rh', 'fjj', '123', '', '2022-04-11 15:19:25');

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department` (
  `id` int NOT NULL,
  `departmentName` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of department
-- ----------------------------

-- ----------------------------
-- Table structure for dept
-- ----------------------------
DROP TABLE IF EXISTS `dept`;
CREATE TABLE `dept` (
  `deptno` int NOT NULL,
  `dname` varchar(255) DEFAULT NULL,
  `db_source` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of dept
-- ----------------------------

-- ----------------------------
-- Table structure for dict
-- ----------------------------
DROP TABLE IF EXISTS `dict`;
CREATE TABLE `dict` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of dict
-- ----------------------------
INSERT INTO `dict` VALUES ('1', '文章类型', '101', '百年征程', '101', '2022-03-31 10:23:04', '2022-03-31 10:23:08');
INSERT INTO `dict` VALUES ('2', '文章类型', '102', '伟大精神', '102', '2022-03-31 10:23:04', '2022-03-31 10:23:08');
INSERT INTO `dict` VALUES ('3', '文章类型', '103', '先锋故事', '103', '2022-03-31 10:23:04', '2022-03-31 10:23:08');
INSERT INTO `dict` VALUES ('8a8084857fdff655017fdff898e70002', 'string', 'string', 'string', 'string', '2022-03-31 12:34:46', '2022-04-06 03:51:25');
INSERT INTO `dict` VALUES ('8a8084857ff54157017ff54499e80000', '用户权限', '2001', '普通用户', 'user', '2022-04-04 15:49:48', null);
INSERT INTO `dict` VALUES ('8a8084857ff54157017ff544dd930001', '用户权限', '2002', '管理员', 'admin', '2022-04-04 15:50:05', null);

-- ----------------------------
-- Table structure for heartsay
-- ----------------------------
DROP TABLE IF EXISTS `heartsay`;
CREATE TABLE `heartsay` (
  `id` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of heartsay
-- ----------------------------
INSERT INTO `heartsay` VALUES ('8a8084857fdde4e7017fdde6619a0001', '1', '1111', '1', '2022-03-31 02:55:37', null);

-- ----------------------------
-- Table structure for history
-- ----------------------------
DROP TABLE IF EXISTS `history`;
CREATE TABLE `history` (
  `id` varchar(255) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of history
-- ----------------------------
INSERT INTO `history` VALUES ('8a8084857fdffaf7017fdffb16ff0000', '1', 'string', '2022-03-31 12:37:29', 'string');

-- ----------------------------
-- Table structure for message
-- ----------------------------
DROP TABLE IF EXISTS `message`;
CREATE TABLE `message` (
  `id` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `source` varchar(255) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of message
-- ----------------------------
INSERT INTO `message` VALUES ('8a808485800709a501800ed6215a0003', '0000', '66', '', '2022-04-09 14:59:15', '11', '11', '11', '2022-04-09 14:59:23');
INSERT INTO `message` VALUES ('8a808485800709a501800ed889760004', 'dgf', 'dgfd', '', '2022-04-09 15:01:51', 'ddfghjhk', 'dgf', '11', '2022-04-10 07:36:14');
INSERT INTO `message` VALUES ('8a808485800709a501800f091888000a', 'ww', 'ww', '', '2022-04-09 15:54:53', 'ww', 'ww', '11', '2022-04-09 15:54:53');
INSERT INTO `message` VALUES ('8a808485800709a501800f28297d000d', '333', '33', '33', null, '33', '33', '33', null);
INSERT INTO `message` VALUES ('8a808485800709a501801223f088001c', 'FDSSDF', 'SDFDSF', '', '2022-04-10 06:23:06', 'DSFDSFDS', 'SDFDSF', 'FDSFfjjk', '2022-04-11 14:56:24');
INSERT INTO `message` VALUES ('8a8084858012c67801801920a3230001', '孙玥', '孙玥', '', '2022-04-11 14:56:47', '123456', '1234567', '11', '2022-04-11 14:56:47');

-- ----------------------------
-- Table structure for question
-- ----------------------------
DROP TABLE IF EXISTS `question`;
CREATE TABLE `question` (
  `id` varchar(255) NOT NULL,
  `question` varchar(255) DEFAULT NULL,
  `items` varchar(255) DEFAULT NULL,
  `answer` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of question
-- ----------------------------
INSERT INTO `question` VALUES ('8a8084857ffd03ef017fff573a960006', null, null, null, '2022-04-06 14:46:21', '1', null);
INSERT INTO `question` VALUES ('8a808485800709a501800f3694f2000f', 'dfg', 'dfg', 'fg', '2022-04-09 16:44:37', '', null);
INSERT INTO `question` VALUES ('8a8084858012c67801801932ba680003', '1341', '1323', '413', '2022-04-11 15:16:37', '', null);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student` (
  `sno` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `sname` varchar(255) DEFAULT NULL,
  `ssex` varchar(255) DEFAULT NULL,
  `sphone` varchar(255) DEFAULT NULL,
  `saddress` varchar(255) DEFAULT NULL,
  `sbirthday` date DEFAULT NULL,
  `sdept` varchar(255) DEFAULT NULL,
  `sphoto` varchar(255) DEFAULT NULL,
  `speciality` varchar(255) DEFAULT NULL,
  `classno` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`sno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of student
-- ----------------------------

-- ----------------------------
-- Table structure for subscrible
-- ----------------------------
DROP TABLE IF EXISTS `subscrible`;
CREATE TABLE `subscrible` (
  `id` varchar(255) NOT NULL,
  `message_id` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of subscrible
-- ----------------------------
INSERT INTO `subscrible` VALUES ('8a8084857fe002f6017fe00355f80000', '111', '111', 'string', 'string', '2022-03-31 12:46:29');
INSERT INTO `subscrible` VALUES ('8a8084857fe002f6017fe003674f0001', '111', '111', '110000', null, '2022-03-31 12:46:34');
INSERT INTO `subscrible` VALUES ('8a8084857fe002f6017fe0036fb80002', '111', '112', '110000000', null, '2022-03-31 12:46:36');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('11111', '698d51a19d8a121ce581499d7b701668', '8a8084857ffcfda7017ffd02ef1f0000', '1', '1', '1', 'user', null, null);
INSERT INTO `user` VALUES ('22', 'c81e728d9d4c2f636f067f89cc14862c', '8a808485800709a50180123fd2620024', '2', '2', '2', '2', null, null);
INSERT INTO `user` VALUES ('dfg', '2bc0257402ab25ced03a309d5bb7de59', '8a808485800709a501801255b1850025', 'dd', '12', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('dfghjk', 'e807f1fcf82d132f9bb018ca6738a19f', '8a808485800709a5018012577dfe0026', '23456789', '12', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('dfghjk', 'e807f1fcf82d132f9bb018ca6738a19f', '8a808485800709a501801257ac180027', '23456789', '15', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('234567890-', 'e807f1fcf82d132f9bb018ca6738a19f', '8a808485800709a5018012584c5b0029', '23456789', '15', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('34566', '32e84a5d7c7c24f5e42ad370f74ca631', '8a808485800709a501801258fa5f002a', '23456789', '34', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('34566', '32e84a5d7c7c24f5e42ad370f74ca631', '8a808485800709a5018012592e80002b', '23456', '34', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('34567', '5cfdfc4baee5eeb241b9bd85bf379e9d', '8a808485800709a50180125edb42002c', '34567', '24', '986088875@qq.com', '', null, null);
INSERT INTO `user` VALUES ('111', '698d51a19d8a121ce581499d7b701668', '8a808485800709a501801274bf37002d', null, null, null, null, null, null);
