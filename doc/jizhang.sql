/*
Navicat MySQL Data Transfer

Source Server         : 49.7.205.140
Source Server Version : 80025
Source Host           : 49.7.205.140:3306
Source Database       : jizhang

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2022-04-12 09:43:36
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_icon` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `class_bg` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `class_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bill_type` int DEFAULT NULL,
  `amount_of_money` double(20,2) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL COMMENT '创建时间',
  `user_id` bigint DEFAULT NULL COMMENT '用户ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1505525822075207682 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES ('1', 'cuIcon-taxi', 'green', '出租车', '', '1', '100.00', '2021-09-03 18:03:39', '3');
INSERT INTO `book` VALUES ('2', 'cuIcon-same', 'red', '买花', '', '1', '50.00', '2021-09-03 18:03:42', '3');
INSERT INTO `book` VALUES ('3', 'cuIcon-taxi', 'green', '出租车', '打车去咖啡厅', '1', '55.00', '2021-09-02 18:03:47', '3');
INSERT INTO `book` VALUES ('4', 'cuIcon-like', 'blue', '兼职', '', '2', '300.00', '2021-09-04 15:01:37', '3');
INSERT INTO `book` VALUES ('5', 'cuIcon-same', 'red', '买花', '', '1', '33.00', '2021-09-04 15:03:56', '1');
INSERT INTO `book` VALUES ('1501504412005920770', 'cuIcon-same', 'red', '买花', '', '1', '25.00', '2022-03-09 18:25:23', '2');
INSERT INTO `book` VALUES ('1501819543516536833', 'cuIcon-taxi', 'green', '出租车', '', '1', '8.00', '2022-03-10 15:17:36', '2');
INSERT INTO `book` VALUES ('1501819592359206913', 'cuIcon-profile', 'orange', '工资收入', '', '2', '553.00', '2022-03-10 15:17:48', '2');
INSERT INTO `book` VALUES ('1505523524779397122', 'cuIcon-same', 'red', '买花', '', '1', '813655.00', '2022-03-20 20:35:54', '4');
INSERT INTO `book` VALUES ('1505523564491067394', 'cuIcon-profile', 'orange', '工资收入', '', '2', '258955.00', '2022-03-20 20:36:04', '4');
INSERT INTO `book` VALUES ('1505525778676744194', 'cuIcon-profile', 'orange', '衣服', '', '1', '652552.00', '2022-03-20 20:44:52', '4');
INSERT INTO `book` VALUES ('1505525822075207681', 'cuIcon-like', 'blue', '兼职2', '', '2', '552452.00', '2022-03-20 20:45:02', '4');

-- ----------------------------
-- Table structure for book_class_t
-- ----------------------------
DROP TABLE IF EXISTS `book_class_t`;
CREATE TABLE `book_class_t` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `icon_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '图标',
  `bg_color` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '背景色',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '名字',
  `bill_type` int DEFAULT NULL COMMENT '账单类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1505724128966721538 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of book_class_t
-- ----------------------------
INSERT INTO `book_class_t` VALUES ('1', 'cuIcon-same', 'red', '买花', '1');
INSERT INTO `book_class_t` VALUES ('2', 'cuIcon-taxi', 'green', '出租车', '1');
INSERT INTO `book_class_t` VALUES ('3', 'cuIcon-like', 'blue', '兼职', '2');
INSERT INTO `book_class_t` VALUES ('5', 'cuIcon-profile', 'orange', '工资收入', '2');
INSERT INTO `book_class_t` VALUES ('6', 'cuIcon-profile', 'orange', '衣服', '1');
INSERT INTO `book_class_t` VALUES ('7', 'cuIcon-like', 'blue', '兼职2', '2');
INSERT INTO `book_class_t` VALUES ('8', 'cuIcon-like', 'blue', '兼职3', '2');
INSERT INTO `book_class_t` VALUES ('1505723730344263681', 'cuIcon-taxi', 'red', '吃饭', '2');
INSERT INTO `book_class_t` VALUES ('1505723928164417537', 'cuIcon-taxi', 'red', '吃饭', '1');
INSERT INTO `book_class_t` VALUES ('1505724128966721537', 'cuIcon-taxi', 'blue', '买菜', '1');

-- ----------------------------
-- Table structure for user_info_t
-- ----------------------------
DROP TABLE IF EXISTS `user_info_t`;
CREATE TABLE `user_info_t` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '昵称',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '头像地址',
  `gender` tinyint DEFAULT NULL COMMENT '性别',
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '省',
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '市',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '电话',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '密码',
  `open_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '微信登录唯一ID',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of user_info_t
-- ----------------------------
INSERT INTO `user_info_t` VALUES ('1', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/POgEwh4mIHO4nibH0KlMECNjjGxQUq24ZEaGT4poC6icRiccVGKSyXwibcPq4BWmiaIGuG1icwxaQX6grC9VemZoJ8rg/132', '0', '', '', '13275001111', '111111', '0211s5ll2TFWz74sQNll26p9C621s5lK', 'user');
INSERT INTO `user_info_t` VALUES ('2', '微信用户', 'https://img0.baidu.com/it/u=1461773104,1813732012&fm=253&fmt=auto&app=138&f=JPG?w=658&h=494', '0', '', '', '333', '333', '071UZ0100b8SfM1ZI5300j2JDH1UZ01o', 'user');
INSERT INTO `user_info_t` VALUES ('3', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/POgEwh4mIHO4nibH0KlMECNjjGxQUq24ZEaGT4poC6icRiccVGKSyXwibcPq4BWmiaIGuG1icwxaQX6grC9VemZoJ8rg/132', '0', '', '', '222', '222', 'o5H4Q6W-pQ5Mz7Mne1XLqbncf5ng', 'admin');
INSERT INTO `user_info_t` VALUES ('4', 'c', 'https://portrait.gitee.com/uploads/avatars/user/2644/7932734_caozhaoqi_1644378860.png!avatar30', '0', null, null, '111', '111', 'pQ5Mz7Mne1XLqbncf5ng', 'admin');

-- ----------------------------
-- Table structure for yusuan
-- ----------------------------
DROP TABLE IF EXISTS `yusuan`;
CREATE TABLE `yusuan` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `money` double(255,2) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of yusuan
-- ----------------------------
INSERT INTO `yusuan` VALUES ('1501815944904396801', '111', '111', '2', '0.00', '2022-03-10 15:03:18');
INSERT INTO `yusuan` VALUES ('1501816265814790145', '驱蚊器无', ' 请问', '2', '0.00', '2022-03-10 15:04:35');
INSERT INTO `yusuan` VALUES ('1501816590462308354', '2121eee', '2121', '0', '12.00', '2022-03-10 15:05:52');
INSERT INTO `yusuan` VALUES ('1505526151382597634', '预算', '支出', '4', '0.00', '2022-03-20 20:46:20');
