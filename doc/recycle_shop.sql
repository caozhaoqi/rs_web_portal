/*
Navicat MySQL Data Transfer

Source Server         : 49.7.205.140
Source Server Version : 80025
Source Host           : 49.7.205.140:3306
Source Database       : recycle_shop

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2022-04-12 09:44:36
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for activity
-- ----------------------------
DROP TABLE IF EXISTS `activity`;
CREATE TABLE `activity` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `submit_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `activity_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of activity
-- ----------------------------
INSERT INTO `activity` VALUES ('2c9f80e57f635810017f8bcb34d50018', '111', '圣诞优惠活动', '2022-03-07 00:00:00_2022-04-21 00:00:00', '12.25-12.26：圣诞优惠活动', '1', '疫情期间，注意安全，佩戴口罩，有序浏览。', '2022-03-15 04:17:05', '2022-03-15 16:52:38');
INSERT INTO `activity` VALUES ('2c9f80e57f635810017f8ccfd6320029', '111', '五一优惠', '2022-03-07 00:00:00_2022-04-29 00:00:00', '五一优惠', '1', '五一', '2022-03-15 09:01:45', null);

-- ----------------------------
-- Table structure for adsense
-- ----------------------------
DROP TABLE IF EXISTS `adsense`;
CREATE TABLE `adsense` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `src` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0' COMMENT '0 动态轮播图 1个人中心',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of adsense
-- ----------------------------
INSERT INTO `adsense` VALUES ('1', 'https://tangzhe123-com.oss-cn-shenzhen.aliyuncs.com/Appstatic/qsbk/demo/banner1.jpg', '#', '0', null);
INSERT INTO `adsense` VALUES ('2', 'https://tangzhe123-com.oss-cn-shenzhen.aliyuncs.com/Appstatic/qsbk/demo/banner2.jpg', 'json', '1211', '2021-10-20 07:20:49');
INSERT INTO `adsense` VALUES ('3', 'https://tangzhe123-com.oss-cn-shenzhen.aliyuncs.com/Appstatic/qsbk/demo/banner3.jpg', 'json', '000000000000000', '2021-10-20 07:20:11');
INSERT INTO `adsense` VALUES ('402848817d32c97a017d33206c63000c', 'https://i1.wp.com/corporate.indiamart.com/wp-content/uploads/2017/12/advertising-banner-100.jpg?fit=980%2C344&ssl=1', '测试', '测试', null);

-- ----------------------------
-- Table structure for dict
-- ----------------------------
DROP TABLE IF EXISTS `dict`;
CREATE TABLE `dict` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of dict
-- ----------------------------
INSERT INTO `dict` VALUES ('1', '10001', '待付款', 'order', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('2', '10002', '待发货', 'order', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('3', '10003', '待收货', 'order', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('4', '10004', '待评价', 'order', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('402848817cd9e400017cd9e59b310000', '10005', '已发布', 'order', '1', '2021-11-01 05:07:56', null);
INSERT INTO `dict` VALUES ('5', '20001', '待取货', 'donate', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('6', '20002', '待发货', 'donate', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('7', '20003', '已结束', 'donate', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('8', '20004', '待评价', 'order', '1', '2021-10-31 19:19:28', null);
INSERT INTO `dict` VALUES ('9', '10006', '已付款', 'order', '1', '2021-11-17 14:36:17', null);

-- ----------------------------
-- Table structure for donate_goods
-- ----------------------------
DROP TABLE IF EXISTS `donate_goods`;
CREATE TABLE `donate_goods` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `goods_category_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `count` int DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of donate_goods
-- ----------------------------
INSERT INTO `donate_goods` VALUES ('8a8aa5097ccfe122017ccfe2f9320002', '402848817ca1d92b017ca1dc69c00003', '1', '娃娃', '333', '0', '2021-10-30 06:28:51', '2021-12-02 09:30:35');
INSERT INTO `donate_goods` VALUES ('8a8aa5097ccfe122017ccfe393b20003', '402848817ca1d92b017ca1dc3a580001', '1', '玩具', '333', '0', '2021-10-30 06:29:31', null);
INSERT INTO `donate_goods` VALUES ('8a8aa5097ccfe122017ccfe397510004', '402848817ca1d92b017ca1dc3a580001', '1', '衣服', '333', '0', '2021-10-30 06:29:32', null);
INSERT INTO `donate_goods` VALUES ('8a8aa5097ccfe122017ccfe4d85a0005', '402848817ca1d92b017ca1dc3a580001', '1', '皮鞋', '2', '0', '2021-10-30 06:30:54', null);
INSERT INTO `donate_goods` VALUES ('8a8aa5097ccfe122017ccfe501bc0006', '402848817ca1d92b017ca1dc3a580001', '1', '戒指', '2', '0', '2021-10-30 06:31:04', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f8c453300001e', '402848817ca1d92b017ca1dc3a580001', '1', '贵重物品', '11', '0', '2022-03-15 06:30:20', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f8c4771830020', '402848817ca1d92b017ca1dc69c00003', '1', '手环', '1', '0', '2022-03-15 06:32:47', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f8c49b7f50021', '402848817ce96bf9017ce99a21680002', '1', '手表', '3', '0', '2022-03-15 06:35:16', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f94852ada002d', '402848817ca1d92b017ca1dc3a580001', '1', '水杯', '1', '0', '2022-03-16 20:57:10', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f95bb1b6f0030', '402848817ca1d92b017ca1dc3a580001', '2c9f80e57f63578c017f8d02d5e60047', '耳环', '5', '0', '2022-03-17 02:35:42', null);
INSERT INTO `donate_goods` VALUES ('2c9f80e57f635810017f9661abbe0037', '402848817ca72d90017ca832fcf90004', '1', '首饰', '5', '0', '2022-03-17 05:37:38', null);

-- ----------------------------
-- Table structure for express
-- ----------------------------
DROP TABLE IF EXISTS `express`;
CREATE TABLE `express` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `order_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `user_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `goodsid` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `deliver_user_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `delivey_time` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `is_express` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `express_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `express_no` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '发货类型',
  PRIMARY KEY (`id`),
  KEY `order_express_id` (`order_id`) USING BTREE,
  KEY `express_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of express
-- ----------------------------
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8b8fe2f40000', null, '1', '2c9f80e57f635810017f8b8fa916000a', '402848817cc0c09e017cc0c11bad0000', '2022-03-15 16:12:10', '1', '111', '1', '2022-03-15 03:12:17', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8b9aa1700001', null, '1', '2c9f80e57f635810017f8b9a6ea7000b', '402848817cc0c09e017cc0c11bad0000', '2022-03-15 11:23:56', '11', '111', '11', '2022-03-15 03:24:01', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8b9ca1810002', '2c9f80e57f6357ed017f8b9ca1cf0003', '1', '2c9f80e57f635810017f8b9c0713000c', '402848817cc0c09e017cc0c11bad0000', '2022-03-15 11:25:53', '快递', '圆通快递', '111', '2022-03-15 03:26:12', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8ba02a7e0005', '2c9f80e57f6357ed017f8ba02a5f0004', '1', '2c9f80e57f635810017f8ba009c6000d', '402848817d1eccb1017d1ecd3d8e0000', '2022-03-15 11:35:00', '1', '圆通快递', '1', '2022-03-15 03:30:04', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8ba3ca2f0006', '2c9f80e57f6357ed017f8ba3ca2f0007', '1', '2c9f80e57f635810017f8ba3a1c7000e', '402848817cc0c09e017cc0d03d0f0002', '2022-03-15 14:33:56', '11', '圆通快递', '11', '2022-03-15 03:34:01', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8ba51cc70008', '2c9f80e57f6357ed017f8ba51e2e0009', '1', '2c9f80e57f635810017f8ba4f121000f', '402848817cc0c09e017cc0d03d0f0002', '2022-03-15 17:35:21', '123', '圆通快递', '123', '2022-03-15 03:35:28', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57f6357ed017f8ba7e1c2000b', '2c9f80e57f6357ed017f8ba7e1c2000a', '1', '2c9f80e57f635810017f8ba7c5510010', '402848817d611dd2017d6121c32e0001', '2022-03-25 11:38:25', '111', '圆通快递', '11', '2022-03-15 03:38:30', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fdf6b67fa0004', null, '1', '2c9f80e57fdabb1c017fdf6b3f820001', '402848817cc0c09e017cc0c11bad0000', '2022-03-31T10:00:29.000Z', '111', '11', '111', '2022-03-31 10:00:32', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fdf6e78730006', null, '1', '2c9f80e57fdabb1c017fdf6e00430002', '402848817cc0c09e017cc0c11bad0000', '2022-03-31T10:03:50.000Z', '111', '11', '111', '2022-03-31 10:03:53', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2b5709a000a', null, '1', '2c9f80e57fdabb1c017fe2b327790003', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T01:20:09.000Z', '111', '111', '111', '2022-04-01 01:20:16', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2b8a382000b', null, '1', '2c9f80e57fdabb1c017fe2b7bb700004', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T01:23:43.000Z', '11', '11', '11', '2022-04-01 01:23:46', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2cb7f95000d', null, '1', '2c9f80e57fe2c9b5017fe2cb02340000', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T01:44:18.000Z', '11', '11', '11', '2022-04-01 01:44:22', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2d937d8000e', null, '1', '2c9f80e57fe2c9b5017fe2d7bd450001', '402848817cc0c09e017cc0c11bad0000', '2022-04-01T01:59:16.000Z', '111', '11', '111', '2022-04-01 01:59:21', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2da91b1000f', null, '1', '2c9f80e57fe2c9b5017fe2da65900003', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T02:00:46.000Z', '1111', '111', '111', '2022-04-01 02:00:49', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2e7fae80010', null, '1', '2c9f80e57fe2c9b5017fe2e7cd7e0005', '402848817cc0c09e017cc0c11bad0000', '2022-04-01T02:15:25.000Z', '111', '11', '111', '2022-04-01 02:15:28', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2f255190011', null, '1', null, '402848817cc0c09e017cc0c11bad0000', '2022-04-01  10:26', '3213', '12312', '12312', '2022-04-01 02:26:47', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2f888700013', null, '1', '2c9f80e57fe2c9b5017fe2f85fd90009', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01  10:33', '111', '111', '111', '2022-04-01 02:33:33', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2fac07a0015', null, '1', '2c9f80e57fe2c9b5017fe2fa9969000b', '402848817cc0c09e017cc0c11bad0000', '2022-04-01  10:35', '111', '11', '11', '2022-04-01 02:35:58', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe2ff43b80018', '2c9f80e57fdabc61017fe2ff4c050019', '1', '2c9f80e57fe2c9b5017fe2ff18cf000d', '402848817cc0c09e017cc0d056230003', '2022-04-01  10:40', '22222', '222', '2222', '2022-04-01 02:40:54', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e436cd001a', null, '1', null, '', '', '', '1111', '', '2022-04-01 06:50:58', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e54238001d', null, '1', null, '', '', '', '11', '', '2022-04-01 06:52:07', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e614fd001e', null, '1', null, '', '', '', '111', '', '2022-04-01 06:53:01', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e733a20020', null, '1', null, '', '', '', '111', '', '2022-04-01 06:54:14', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e7c49a0022', null, '1', null, '', '', '', '111', '', '2022-04-01 06:54:51', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e830a50024', null, '1', null, '', '', '', '11', '', '2022-04-01 06:55:19', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3e988d80026', null, '1', null, '', '', '', '111', '', '2022-04-01 06:56:47', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3eb54300028', null, '1', null, '', '', '', '11', '', '2022-04-01 06:58:45', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3fce10c002a', '2c9f80e57fdabc61017fe3fce11c002b', '1', '2c9f80e57fe2c9b5017fe3fca191001a', '402848817cc0c09e017cc0c11bad0000', '', '', '11', '', '2022-04-01 07:17:55', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe3ff9184002c', '2c9f80e57fdabc61017fe3ff91a4002d', '1', '2c9f80e57fe2c9b5017fe3fef61c001b', null, '', '', '11', '', '2022-04-01 07:20:51', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe4023fea002f', '2c9f80e57fdabc61017fe4023fca002e', '1', '2c9f80e57fe2c9b5017fe401e2e3001c', '402848817cc0c09e017cc0d03d0f0002', '', '', '11', '', '2022-04-01 07:23:47', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe40582b10031', null, '1', '2c9f80e57fe2c9b5017fe4054b16001d', '402848817cc0c09e017cc0d03d0f0002', '', '', '11', '', '2022-04-01 07:27:21', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe407f45b0032', '2c9f80e57fdabc61017fe407f46a0033', '1', '2c9f80e57fe2c9b5017fe407d1ee001e', '402848817cc0c09e017cc0d03d0f0002', '', '111', '11', '11', '2022-04-01 07:30:01', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe408dfaa0034', '2c9f80e57fdabc61017fe408dfc90035', '1', '2c9f80e57fe2c9b5017fe408a1c5001f', '402848817cc0c09e017cc0c11bad0000', '2022-04-01T07:30:57.000Z', '111', '11', '111', '2022-04-01 07:31:01', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe41f641d0037', '2c9f80e57fdabc61017fe41f641d0036', '1', '2c9f80e57fe2c9b5017fe41f41420020', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T07:55:33.000Z', '11', '11', '111', '2022-04-01 07:55:37', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe42fae650038', '2c9f80e57fdabc61017fe42fae650039', '1', '2c9f80e57fe2c9b5017fe42f8a040021', '402848817cc0c09e017cc0c11bad0000', '2022-04-01T08:13:22.000Z', '11', '11', '11', '2022-04-01 08:13:24', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe430eb03003a', '2c9f80e57fdabc61017fe430eb41003b', '1', '2c9f80e57fe2c9b5017fe430ca890022', '402848817cc0c09e017cc0c11bad0000', '2022-04-01T08:14:43.000Z', '11', '11', '11', '2022-04-01 08:14:45', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe4338310003d', null, '1', '2c9f80e57fe2c9b5017fe4334f9c0023', null, '', '111', '111', '111', '2022-04-01 08:17:35', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe433d113003e', null, '1', '2c9f80e57fe2c9b5017fe4334f9c0023', null, '2022-04-01T08:17:52.000Z', '111', '111', '111', '2022-04-01 08:17:55', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe4343a7d0040', '2c9f80e57fdabc61017fe4343aac0041', '1', '2c9f80e57fe2c9b5017fe434187d0024', '402848817cc0c09e017cc0d03d0f0002', '2022-04-01T08:18:19.000Z', '111', '11', '11', '2022-04-01 08:18:22', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe4364e930043', '2c9f80e57fdabc61017fe4364e930042', '1', '2c9f80e57fe2c9b5017fe43603500025', '402848817cc0c09e017cc0d056230003', '2022-04-01T08:20:30.000Z', '111', '11', '111', '2022-04-01 08:20:39', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fdabc61017fe438f8c20045', '2c9f80e57fdabc61017fe438f8930044', '1', '2c9f80e57fe2c9b5017fe438ce270026', '402848817cc0c09e017cc0c11bad0000', '2022-04-24T16:00:00.000Z', '11', '11', '11', '2022-04-01 08:23:33', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fe9b49fe30000', null, '1', '2c9f80e57fe2c9b5017fe9b47e120032', '402848817cc0c09e017cc0d03d0f0002', '2022-04-02  17:56:41', '111', '11', '111', '2022-04-02 09:56:43', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fe9b5c9660001', null, '1', '2c9f80e57fe2c9b5017fe9b5a0420033', '402848817cc0c09e017cc0d03d0f0002', '2022-04-02  17:57:56', '111', '11', '11', '2022-04-02 09:57:59', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fe9c5b7e90003', '2c9f80e57fe9b0fb017fe9c5d3be0005', '1', '2c9f80e57fe2c9b5017fe9c57ab00034', '402848817cc0c09e017cc0c11bad0000', '2022-04-02  18:15:22', '1111', '11', '111', '2022-04-02 10:15:23', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fe9c6639e0008', '2c9f80e57fe9b0fb017fe9c6639e0007', '1', '2c9f80e57fe2c9b5017fe9c638660036', '402848817cc0c09e017cc0d03d0f0002', '2022-04-02T10:16:06.000Z', '111', '11', '111', '2022-04-02 10:16:07', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fe9c6f16a0009', null, '1', '2c9f80e57fe2c9b5017fe9c6b3d30037', '402848817cc0c09e017cc0d056230003', '2022-04-02  18:16:42', '11', '11', '11', '2022-04-02 10:16:44', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017ffd22ef6f000a', null, '1', '2c9f80e57fe2c9b5017ffd2293240038', '402848817cc0c09e017cc0c11bad0000', '2022-04-06  12:29:42', '11', '11', '11', '2022-04-06 04:30:00', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017ffd22ef7e000b', null, '1', '2c9f80e57fe2c9b5017ffd2293240038', '402848817cc0c09e017cc0c11bad0000', '2022-04-06  12:29:42', '11', '11', '11', '2022-04-06 04:30:00', null, 'donate_goods');
INSERT INTO `express` VALUES ('2c9f80e57fe9b0fb017fff4ca2dd000c', '2c9f80e57fe9b0fb017fff4cae18000d', '1', '2c9f80e57fe2c9b5017fff4c6de10039', '402848817cc0c09e017cc0c11bad0000', '2022-04-06  22:34:40', '111', '111', '111', '2022-04-06 14:34:47', null, 'recycle_goods');
INSERT INTO `express` VALUES ('2c9f80e57fff5cb8017fff65ab2b0005', '2c9f80e57fff5cb8017fff65ab1b0004', '1', '2c9f80e57fe2c9b5017fff650b1f003b', null, '2022-04-06T15:01:46.000Z', '11', '11', '11', '2022-04-06 15:02:07', null, 'fix_goods');
INSERT INTO `express` VALUES ('2c9f80e57fff6824018007d8dab70002', null, '1', '402848817d36c1ad017d371d8d940005', null, null, '11', '11', null, '2022-04-08 06:24:54', null, 'goods_grade');
INSERT INTO `express` VALUES ('402848817cc4bf7d017cc5a3b5100001', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc59de7b0000c', '402848817cc0c09e017cc0d056230003', '2021-10-28 14:41:17', '1', '百世快递', '011001011', '2021-10-28 06:43:33', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc4bf7d017cc5a9d3d70002', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc59de7b0000c', '402848817cc0c09e017cc0d03d0f0002', '2021-10-28 14:50:08', '1', '百世快递', '011001011', '2021-10-28 06:50:13', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc4bf7d017cc66e75d10003', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc5e89fa0000f', '402848817cc0c09e017cc0c11bad0000', '2021-10-28 18:24:56', '1', '百世快递', '011001011', '2021-10-28 10:25:00', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc6f348170005', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc6f301d70010', '402848817cc4bf1e017cc595e7010001', '2021-10-28 20:49:52', '1', '百世快递', '011001011', '2021-10-28 12:50:00', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc70010930011', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc6fff12a0011', '402848817cc0c09e017cc0d03d0f0002', '2021-10-28 21:03:58', '1', '百世快递', '011001011', '2021-10-28 13:04:03', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc7004d930013', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc7002abf0012', '402848817cc0c09e017cc0d03d0f0002', '2021-10-28 22:04:13', '1', '百世快递', '011001011', '2021-10-28 13:04:18', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc702d52c0017', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc702b6ab0013', '402848817cc0c09e017cc0d056230003', '2021-10-28 21:07:00', '1', '百世快递', '011001011', '2021-10-28 13:07:04', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc718990c0019', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc7186d840014', '402848817cc0c09e017cc0d03d0f0002', '2021-10-28 21:30:44', '1', '百世快递', '011001011', '2021-10-28 13:30:49', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cc6e6c4017cc7385d5a001b', null, '402848817cb6ed16017cb6eee9200000', '402848817cc4ca55017cc7382e72001b', '402848817cc0c09e017cc0d03d0f0002', '2021-10-28 22:05:27', '1', '百世快递', '011001011', '2021-10-28 14:05:31', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817cde45a4017cde9dc8230000', '402848817cdea231017cdea309680000', '402848817cb6ed16017cb6eee9200000', '402848817cddfd16017cde9da5c00001', '402848817cc4bf1e017cc595e7010001', '2021-11-02 20:07:29', '1', '百世快递', '011001011', '2021-11-02 03:07:35', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817ce8df53017ce8e71cbf0000', '402848817ce8df53017ce8e72dd20001', '402848817cb6ed16017cb6eee9200000', '402848817ce8a169017ce8e6daaa0002', '402848817cc0c09e017cc0c11bad0000', '2021-11-04 11:03:40', '1', '百世快递', '011001011', '2021-11-04 03:03:53', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817ce8df53017ce8e7997b0002', null, '402848817cb6ed16017cb6eee9200000', '402848817ce8a169017ce8e761910004', '402848817cc0c09e017cc0d03d0f0002', '2021-11-04 11:10:14', '1', '百世快递', '011001011', '2021-11-04 03:04:25', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817ce9a4d1017ce9cf25ed0000', null, '402848817cb6ed16017cb6eee9200000', '402848817ce9a508017ce9cee2c70000', '402848817cc0c09e017cc0c11bad0000', '2021-11-04 15:17:08', '1', '百世快递', '011001011', '2021-11-04 07:17:19', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817ce9a4d1017ce9cf83d00001', '402848817ce9a4d1017ce9cf8ab10002', '402848817cb6ed16017cb6eee9200000', '402848817ce9a508017ce9cf667d0001', '402848817cc0c09e017cc0d03d0f0002', '2021-11-04 15:18:39', '1', '百世快递', '011001011', '2021-11-04 07:17:43', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1d99f62a0008', null, '', '402848817d1d8832017d1d99d44a0002', '402848817cc0c09e017cc0c11bad0000', '2021-11-14 16:39:26', '1', '百世快递', '011001011', '2021-11-14 08:39:29', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1d9be2970009', null, '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1d9bc51d0003', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 16:41:31', '1', '百世快递', '011001011', '2021-11-14 08:41:35', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1da26dfb000a', '402848817d1d677b017d1da273ba000b', '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1da242830005', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 16:48:37', '1', '百世快递', '011001011', '2021-11-14 08:48:44', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1da5b9c4000c', '402848817d1d677b017d1da5c259000d', '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1da5961c0007', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 16:52:16', '1', '百世快递', '011001011', '2021-11-14 08:52:20', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1da99e5c000e', '402848817d1d677b017d1da9a5ff000f', '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1da9768d0009', '402848817cc4bf1e017cc595e7010001', '2021-11-14 23:56:25', '1', '百世快递', '011001011', '2021-11-14 08:56:35', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1daa28630010', '402848817d1d677b017d1daa2fef0011', '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1daa0f88000b', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 16:57:07', '1', '百世快递', '011001011', '2021-11-14 08:57:10', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1daa84130012', '402848817d1d677b017d1daa89a40013', '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1daa6c2c000d', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 16:57:31', '1', '百世快递', '011001011', '2021-11-14 08:57:34', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d1d677b017d1db298080014', null, '402848817cb6ed16017cb6eee9200000', '402848817d1d8832017d1db27a0c001f', '402848817cc0c09e017cc0d03d0f0002', '2021-11-14 18:06:19', '1', '百世快递', '011001011', '2021-11-14 09:06:23', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817d274662017d275323020006', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0c11bad0000', '2021-11-16 13:58:16', '1', '百世快递', '011001011', '2021-11-16 05:58:20', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d274662017d275415ff0009', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0c11bad0000', '2021-11-16 13:58:16', '1', '百世快递', '011001011', '2021-11-16 05:59:22', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d274662017d27559106000a', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:00:54', '1', '百世快递', '011001011', '2021-11-16 06:00:59', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2757af017d275a079d0001', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:05:45', '1', '百世快递', '011001011', '2021-11-16 06:05:51', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d275b5c017d275bbfe80000', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:05:45', '1', '百世快递', '011001011', '2021-11-16 06:07:44', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d275b5c017d275c49990002', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:05:45', '1', '百世快递', '011001011', '2021-11-16 06:08:19', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d275b5c017d277e5dab0004', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:05:45', '1', '百世快递', '011001011', '2021-11-16 06:45:31', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d275b5c017d277ef1f00006', null, '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d26b16aa70002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-16 14:05:45', '1', '百世快递', '011001011', '2021-11-16 06:46:11', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d275b5c017d277f84790008', '402848817d275b5c017d277f85ab0009', '402848817cb6ed16017cb6eee9200000', '402848817d265b42017d277f64980003', '402848817d1eccb1017d1ecd3d8e0000', '2021-11-16 14:46:44', '1', '百世快递', '011001011', '2021-11-16 06:46:48', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2c6964017d2c8a11f80000', '402848817d2c6964017d2c8a160d0001', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2c89e54f0000', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 14:16:17', '1', '百世快递', '011001011', '2021-11-17 06:16:24', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2c8c06017d2c8ebca50001', '402848817d2c8c06017d2c8ebca50000', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2c8e88260001', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 14:24:25', '1', '百世快递', '011001011', '2021-11-17 06:21:32', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2c8c06017d2c90c3850002', '402848817d2c8c06017d2c90c4ae0003', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2c90a1c60002', '402848817cc0c09e017cc0d03d0f0002', '2021-11-17 14:23:39', '1', '百世快递', '011001011', '2021-11-17 06:23:44', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2cabaa017d2ccab9330000', '402848817d2cabaa017d2ccabd6b0001', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2cc97b6f0003', '402848817cc4bf1e017cc595e7010001', '2021-11-17 15:26:56', '1', '百世快递', '011001011', '2021-11-17 07:27:01', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2cabaa017d2ce0f4130002', '402848817d2cabaa017d2ce0f54a0003', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2ce0aee30004', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 18:51:10', '1', '百世快递', '011001011', '2021-11-17 07:51:20', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2cea5a110000', '402848817d2ce94c017d2cea5a110001', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2cea35eb0005', '402848817d1d6792017d1ec94ddd0009', '2021-11-17 16:01:30', '1', '百世快递', '011001011', '2021-11-17 08:01:36', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d15428b0002', '402848817d2ce94c017d2d15467c0003', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2cf493dd0006', '402848817cc0c09e017cc0d03d0f0002', '2021-11-17 16:48:21', '1', '百世快递', '011001011', '2021-11-17 08:48:26', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d182bec0004', '402848817d2ce94c017d2d182cff0005', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1811ce0007', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 16:51:35', '1', '百世快递', '011001011', '2021-11-17 08:51:39', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d1a87f00007', null, '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1a26d20008', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 16:54:05', '1', '百世快递', '011001011', '2021-11-17 08:54:12', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d1b30bd0009', null, '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1a26d20008', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 16:54:05', '1', '百世快递', '011001011', '2021-11-17 08:54:56', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d1b62ff000a', null, '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1a26d20008', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 16:54:05', '1', '百世快递', '011001011', '2021-11-17 08:55:09', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d1c1565000d', '402848817d2ce94c017d2d1c154e000c', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1be8b50009', '402848817cc4bf1e017cc595e7010001', '2021-11-17 22:55:49', '1', '百世快递', '011001011', '2021-11-17 08:55:55', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d1e4dce000f', '402848817d2ce94c017d2d1e4dcb000e', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d1e2c18000a', '402848817cc4bf1e017cc58e42eb0000', '2021-11-17 19:58:17', '1', '百世快递', '011001011', '2021-11-17 08:58:20', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d380f380011', null, '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d35eed1000b', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 17:26:17', '1', '百世快递', '011001011', '2021-11-17 09:26:26', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d3927d30012', null, '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d35eed1000b', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 17:27:36', '1', '百世快递', '011001011', '2021-11-17 09:27:40', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d3a242d0015', '402848817d2ce94c017d2d3a24280014', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d39fbd5000c', '402848817cc4bf1e017cc595e7010001', '2021-11-17 17:28:39', '1', '百世快递', '011001011', '2021-11-17 09:28:45', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d3b7ae20017', '402848817d2ce94c017d2d3b7ad20016', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d3b5f11000d', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 17:30:09', '1', '百世快递', '011001011', '2021-11-17 09:30:13', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d2ce94c017d2d3cd2f80018', '402848817d2ce94c017d2d3cd3000019', '402848817cb6ed16017cb6eee9200000', '402848817d2c68e3017d2d3cabb5000e', '402848817cc0c09e017cc0c11bad0000', '2021-11-17 17:31:36', '1', '百世快递', '011001011', '2021-11-17 09:31:41', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d3b12b2017d3c2c7a640000', null, '402848817cb6ed16017cb6eee9200000', '402848817d3bae5b017d3c2c405a0000', '402848817d1d6792017d1ec94ddd0009', '2021-11-20 23:07:56', '1', '百世快递', '011001011', '2021-11-20 07:08:07', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d3b12b2017d3c2d0adb0002', null, '402848817cb6ed16017cb6eee9200000', '402848817d3bae5b017d3c2c405a0000', '402848817d1eccb1017d1ecd3d8e0000', '2021-11-20 23:07:56', '1', '百世快递', '011001011', '2021-11-20 07:08:45', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d3b12b2017d3c2eef620005', '402848817d3b12b2017d3c2eef620004', '402848817cb6ed16017cb6eee9200000', '402848817d3bae5b017d3c2ed23e0001', '402848817d1d6792017d1ec94ddd0009', '2021-11-20 15:10:44', '1', '百世快递', '011001011', '2021-11-20 07:10:49', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d506379017d50672d6c0000', null, '402848817cb6ed16017cb6eee9200000', '402848817d50636d017d506703c70001', '402848817cc0c09e017cc0d03d0f0002', '2021-11-24 13:24:34', '1', '百世快递', '011001011', '2021-11-24 05:24:39', '1', 'donate_goods');
INSERT INTO `express` VALUES ('402848817d506379017d507877600002', '402848817d506379017d50787c370003', '402848817cb6ed16017cb6eee9200000', '402848817d50636d017d50749f880002', '402848817d1d6792017d1ec5ac3e0008', '2021-11-24 13:42:39', '1', '百世快递', '011001011', '2021-11-24 05:43:32', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d506379017d50798ca10004', '402848817d506379017d50798ca70005', '402848817cb6ed16017cb6eee9200000', '402848817d50636d017d5078ae640004', '402848817cc0c09e017cc0d03d0f0002', '2021-11-24 13:44:29', '1', '百世快递', '011001011', '2021-11-24 05:44:43', '1', 'fix_goods');
INSERT INTO `express` VALUES ('402848817d65ba80017d6616189f0000', null, '1', '402848817d6507bb017d66146c820003', '402848817d1d6792017d1ec94ddd0009', '2021-11-30 18:26:44', '1321', '111', '12312312312', '2021-11-28 10:27:44', null, 'donate_goods');
INSERT INTO `express` VALUES ('402848817d65ba80017d66196e0a0001', null, '1', '402848817d6507bb017d66194ca00004', '402848817d611dd2017d6121c32e0001', '2021-11-30 18:31:18', '4234', '111', '234', '2021-11-28 10:31:22', null, 'donate_goods');
INSERT INTO `express` VALUES ('402848817d6694c9017d66a03db00000', '402848817d6694c9017d66a3ee7a0002', '1', '402848817d6507bb017d669c2a2a0005', '402848817d1eccb1017d1ecd3d8e0000', '2021-11-30 20:58:26', '表达式的', '111', '423432432', '2021-11-28 12:58:35', null, 'recycle_goods');
INSERT INTO `express` VALUES ('402848817d6694c9017d66b47a170003', '402848817d6694c9017d66b47f1f0004', '1', '402848817d6507bb017d66af15700007', '402848817cc0c09e017cc0d03d0f0002', '2021-11-28 23:14:59', '12321', '圆通快递', '12312', '2021-11-28 13:20:41', null, 'fix_goods');
INSERT INTO `express` VALUES ('8a8aa5097ccfabe3017ccffdb44c0000', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017ccffc95880002', '402848817cc0c09e017cc0d03d0f0002', '2021-10-30 14:57:46', '1', '百世快递', '011001011', '2021-10-30 06:58:01', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097ccfabe3017ccfff57f30001', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017ccffc95880002', '402848817cc0c09e017cc0d03d0f0002', '2021-10-30 21:59:46', '1', '百世快递', '011001011', '2021-10-30 06:59:50', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097cd0530e017cd0541f870001', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017ccffc95880002', '402848817cc0c09e017cc0d03d0f0002', '2021-10-30 21:59:46', '1', '百世快递', '011001011', '2021-10-30 08:32:26', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097cd05f17017cd17185410000', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017cd167f4510003', '402848817cc4bf1e017cc595e7010001', '2021-10-30 23:44:00', '1', '百世快递', '011001011', '2021-10-30 13:44:10', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097cd05f17017cd18271080001', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017cd18239ed0004', '402848817cc0c09e017cc0d03d0f0002', '2021-10-30 22:02:32', '1', '百世快递', '011001011', '2021-10-30 14:02:39', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097cd05f17017cd1842b6d0002', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017cd184026a0005', '402848817cc0c09e017cc0d03d0f0002', '2021-10-30 22:04:28', '1', '百世快递', '011001011', '2021-10-30 14:04:32', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097cd05f17017cd189855d0003', null, '402848817cb6ed16017cb6eee9200000', '8a8aa5097ccff998017cd189453a0006', '402848817cc4bf1e017cc595e7010001', '2021-10-30 22:10:13', '1', '百世快递', '011001011', '2021-10-30 14:10:23', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097d79ae4f017d7a8e690f0000', null, '1', '8a8aa5097d7a1457017d7a8e33a00016', '402848817d1d6792017d1ec94ddd0009', '2021-12-04 17:51:24', 'dw', '111', '11111', '2021-12-02 09:51:33', null, 'donate_goods');
INSERT INTO `express` VALUES ('8a8aa5097d79ae4f017d7a8f2c480001', '8a8aa5097d79ae4f017d7a8f45570002', '1', '8a8aa5097d7a1457017d7a8ef0150017', '402848817cc0c09e017cc0c11bad0000', '2021-12-04 17:52:15', 'cs', '111', '11111', '2021-12-02 09:52:23', null, 'recycle_goods');
INSERT INTO `express` VALUES ('8a8aa5097d79ae4f017d7a923ced0004', '8a8aa5097d79ae4f017d7a923d2b0005', '1', '8a8aa5097d7a1457017d7a91f2d10019', '402848817d1d6792017d1ec94ddd0009', '2021-12-02 23:55:38', 'cs', '圆通快递', '1241234', '2021-12-02 09:55:44', null, 'fix_goods');
INSERT INTO `express` VALUES ('8a8aa5097d79ae4f017d7a9876de0006', '8a8aa5097d79ae4f017d7a98785e0007', '1', '8a8aa5097d7a1457017d7a981240001a', '402848817d1d6792017d1ec5ac3e0008', '2021-12-12 18:02:24', 'vcscs', '圆通快递', '42312412', '2021-12-02 10:02:31', null, 'fix_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd3ee11017cd3f02e5e0000', '8a8ad3f27cd3f62a017cd3f6b5c70000', '402848817cb6ed16017cb6eee9200000', '8a8ad3f27cd3c6b8017cd3eafc730000', '402848817cc0c09e017cc0d03d0f0002', '2021-10-31 09:21:12', '1', '百世快递', '011001011', '2021-10-31 01:21:45', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd3f62a017cd3f80e490001', null, '402848817cb6ed16017cb6eee9200000', '8a8ad3f27cd3c6b8017cd3f7c6810001', '402848817cc0c09e017cc0c11bad0000', '2021-10-31 09:30:07', '1', '百世快递', '011001011', '2021-10-31 01:30:22', '1', 'donate_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd4ec41400000', '8a8ad3f27cd43fe8017cd4ec48590001', '402848817cb6ed16017cb6eee9200000', '8a8ad3f27cd3c6b8017cd4e51f4c0002', '402848817cc0c09e017cc0c11bad0000', '2021-10-31 13:59:58', '1', '百世快递', '011001011', '2021-10-31 05:57:05', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd4ff72860002', '8a8ad3f27cd43fe8017cd4ff78950003', '402848817cb6ed16017cb6eee9200000', '402848817cd4ed92017cd4fea2c90001', '402848817cc0c09e017cc0d03d0f0002', '2021-10-31 23:17:58', '1', '百世快递', '011001011', '2021-10-31 06:18:02', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd503269f0004', '8a8ad3f27cd43fe8017cd5032e0b0005', '402848817cb6ed16017cb6eee9200000', '402848817cd4ed92017cd502c7220003', '402848817cc4bf1e017cc595e7010001', '2021-10-31 14:21:55', '1', '百世快递', '011001011', '2021-10-31 06:22:06', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd5fb4b520006', '8a8ad3f27cd43fe8017cd5fb4fb70007', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd5fad0580000', '402848817cc4bf1e017cc595e7010001', '2021-10-31 23:53:03', '1', '百世快递', '011001011', '2021-10-31 10:53:08', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd6018ff60008', '8a8ad3f27cd43fe8017cd60197370009', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd6008ae50004', '402848817cc0c09e017cc0d03d0f0002', '2021-10-31 18:59:53', '1', '百世快递', '011001011', '2021-10-31 10:59:58', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd6030ffa000a', '8a8ad3f27cd43fe8017cd60314a8000b', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd602e20c000a', '402848817cc4bf1e017cc595e7010001', '2021-10-31 23:01:32', '1', '百世快递', '011001011', '2021-10-31 11:01:37', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd6056fd1000c', '8a8ad3f27cd43fe8017cd6057503000d', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd60548e80010', '402848817cc0c09e017cc0d056230003', '2021-10-31 19:04:10', '1', '百世快递', '011001011', '2021-10-31 11:04:13', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd60daeeb000e', '8a8ad3f27cd43fe8017cd60db3a1000f', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd60d88240014', '402848817cc0c09e017cc0d056230003', '2021-10-31 19:13:09', '1', '百世快递', '011001011', '2021-10-31 11:13:12', '1', 'recycle_goods');
INSERT INTO `express` VALUES ('8a8ad3f27cd43fe8017cd60e68fc0010', '8a8ad3f27cd43fe8017cd60e6eff0011', '402848817cb6ed16017cb6eee9200000', '402848817cd5fa43017cd60e50780016', '402848817cc0c09e017cc0d03d0f0002', '2021-10-31 23:13:58', '1', '百世快递', '011001011', '2021-10-31 11:14:01', '1', 'recycle_goods');

-- ----------------------------
-- Table structure for fix_goods
-- ----------------------------
DROP TABLE IF EXISTS `fix_goods`;
CREATE TABLE `fix_goods` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `submit_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `goods_order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `comment_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '暂时不用',
  `fix_function` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `deliver_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fix_goods
-- ----------------------------
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8b9c0713000c', '电脑', '1', null, null, '线上寄修', 'test', '无', '12312121212', '2022-03-15 11:25:18', '2022-03-15 03:25:33', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8ba009c6000d', '电脑', '1', null, null, '线上寄修', 'test', '11', '121212121', '2022-03-15 20:29:40', '2022-03-15 03:29:56', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8ba3a1c7000e', '电脑', '1', null, null, '到点维修', 'test', '11', '11', '2022-03-15 19:33:43', '2022-03-15 03:33:51', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8ba4f121000f', '电脑', '1', null, null, '线上寄修', 'test', '123', '132', '2022-03-15 11:35:11', '2022-03-15 03:35:17', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8ba7c5510010', '电脑', '1', null, null, '线上寄修', 'test', '11', '111', '2022-03-15 11:38:16', '2022-03-15 03:38:22', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8c45f8f4001f', '电脑', '1', null, null, '线上寄修', 'test', '11', '111', '2022-03-15 23:30:52', '2022-03-15 06:31:10', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f8c4d64c60022', '电脑', '1', null, null, '线上寄修', 'test', '11', '11', '2022-03-15 14:55:09', '2022-03-15 06:39:17', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f95bc20520031', 'old', '2c9f80e57f63578c017f8d02d5e60047', null, null, '线上寄修', '333', 'bo', '3324533', '2022-03-17 10:36:29', '2022-03-17 02:36:49', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57f635810017f9662827c0038', 'phone', '1', null, null, '线上寄修', 'test', 'gon', '455464634', '2022-03-30 13:41:18', '2022-03-17 05:38:33', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3165bce000f', '111', '', null, null, null, '', '11', '111', '2022-04-01  11:06', '2022-04-01 03:06:08', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe31f89910010', '111', '1', null, null, null, null, '11', '11', '2022-04-01  11:16', '2022-04-01 03:16:09', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3252b4b0011', '111', '1', null, null, null, null, '111', '111', '2022-04-01  11:22:15', '2022-04-01 03:22:18', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe34f10990012', '111', '1', null, null, '到店维修', null, '111', '111', '2022-04-01  12:07:17', '2022-04-01 04:08:02', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe350593d0013', '1111', '1', null, null, '线上寄修', null, '111', '111', '2022-04-01  12:09:21', '2022-04-01 04:09:28', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe35158430014', '1111', '1', null, null, '线上寄修', null, '11', '111', '2022-04-01  12:10:30', '2022-04-01 04:10:33', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3543f4d0015', '111', '1', null, null, '到店维修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  12:13:38', '2022-04-01 04:13:44', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3eaea460016', '1111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  14:58:15', '2022-04-01 06:58:18', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3f84ff30017', '111', '1', null, null, '到店维修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  15:12:52', '2022-04-01 07:12:56', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3f9b2a70018', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  15:14:23', '2022-04-01 07:14:27', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3fa25b60019', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  15:14:52', '2022-04-01 07:14:56', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3fca191001a', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '111', '111', '2022-04-01  15:17:35', '2022-04-01 07:17:39', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe3fef61c001b', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  15:20:07', '2022-04-01 07:20:12', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe401e2e3001c', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  15:23:20', '2022-04-01 07:23:23', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe4054b16001d', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  15:26:53', '2022-04-01 07:27:06', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe407d1ee001e', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  15:29:48', '2022-04-01 07:29:52', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe408a1c5001f', '1111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  15:30:43', '2022-04-01 07:30:45', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe41f41420020', '111', '1', null, null, '线上寄修', '福建省-福州市-鼓楼区', '11', '111', '2022-04-01  15:55:24', '2022-04-01 07:55:28', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe42f8a040021', '111', '1', null, null, '线上寄修', '浙江省-金华市-永康市', '11', '111', '2022-04-01  16:13:11', '2022-04-01 08:13:15', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe430ca890022', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  16:14:31', '2022-04-01 08:14:37', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe4334f9c0023', '1111', '1', null, null, '到店维修', '福建省-福州市-鼓楼区', '11', '111', '2022-04-01  16:17:18', '2022-04-01 08:17:22', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe434187d0024', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '111', '2022-04-01  16:18:11', '2022-04-01 08:18:14', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe43603500025', '111', '1', null, null, '线上寄修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  16:20:15', '2022-04-01 08:20:19', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe438ce270026', '111', '1', null, null, '到店维修', '北京市-市辖区-东城区', '11', '11', '2022-04-01  16:23:20', '2022-04-01 08:23:22', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fe9c638660036', '111', '1', null, null, '到店维修', '北京市-市辖区-东城区', '11', '11', '2022-04-02  18:15:55', '2022-04-02 10:15:56', null);
INSERT INTO `fix_goods` VALUES ('2c9f80e57fe2c9b5017fff650b1f003b', '11', '1', null, null, '线上寄修', '福建省-福州市-鼓楼区', '11', '11', '2022-04-06  23:01:22', '2022-04-06 15:01:26', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d23670d830000', '电脑', '1', null, null, '线上寄修', '11', '11', '111', '2021-11-15 22:41:21', '2021-11-15 11:41:34', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d236759cc0001', '电脑', '1', null, null, '线上寄修', '11', '11', '111', '2021-11-15 22:41:21', '2021-11-15 11:41:56', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d2367ca750002', '电脑', '1', null, null, '线上寄修', '11', '11', '111', '2021-11-15 22:41:21', '2021-11-15 11:42:24', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d2368919e0003', '电脑', '1', null, null, '线上寄修', '11', '11', '111', '2021-11-15 22:41:21', '2021-11-15 11:43:15', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d2369b8000004', '电脑', '1', null, null, '线上寄修', '11', '111', '111', '2021-11-15 19:44:21', '2021-11-15 11:44:31', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d236a569a0005', '电脑', '1', null, null, '线上寄修', '11', '14', '14', '2021-11-15 22:45:04', '2021-11-15 11:45:11', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d236b29720007', '电脑', '1', null, null, '到点维修', '曹', '425', '244', '2021-11-15 19:45:59', '2021-11-15 11:46:05', null);
INSERT INTO `fix_goods` VALUES ('402848817d236279017d236df6dc0008', '电脑', '1', null, null, '线上寄修', '曹', '4245', '4254', '2021-11-15 19:49:03', '2021-11-15 11:49:09', null);
INSERT INTO `fix_goods` VALUES ('402848817d265b42017d267c28610000', '电脑', '1', null, null, '线上寄修', '曹', '11', '1111', '2021-11-16 18:03:23', '2021-11-16 02:03:31', null);
INSERT INTO `fix_goods` VALUES ('402848817d265b42017d26af84d30001', '电脑', '1', null, null, '线上寄修', 'ddd', '阿萨德', '奥德赛', '2021-11-16 10:59:28', '2021-11-16 02:59:37', null);
INSERT INTO `fix_goods` VALUES ('402848817d265b42017d26b16aa70002', '电脑', '1', null, null, '线上寄修', 'ddd', 'sdv', 'dsv', '2021-11-16 16:01:29', '2021-11-16 03:01:41', null);
INSERT INTO `fix_goods` VALUES ('402848817d265b42017d277f64980003', '电脑', '1', null, null, '线上寄修', '曹', '11', '11', '2021-11-16 14:46:33', '2021-11-16 06:46:40', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2c89e54f0000', '电脑', '1', null, null, '线上寄修', 'ddd', 'vds', 'dvs', '2021-11-17 14:16:08', '2021-11-17 06:16:14', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2c8e88260001', '电脑', '1', null, null, '线上寄修', '曹', 'cxvcx', 'xcvcx', '2021-11-17 14:21:09', '2021-11-17 06:21:16', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2c90a1c60002', '电脑', '1', null, null, '线上寄修', '曹', 'dfb', 'dbf', '2021-11-17 14:23:30', '2021-11-17 06:23:36', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2cc97b6f0003', '电脑', '1', null, null, '线上寄修', '曹', '123', '123', '2021-11-17 15:25:36', '2021-11-17 07:25:42', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2ce0aee30004', '电脑', '1', null, null, '线上寄修', '曹', '123', '123', '2021-11-17 15:50:57', '2021-11-17 07:51:02', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2cea35eb0005', '电脑', '1', null, null, '线上寄修', '11', '123', '132123', '2021-11-17 16:01:18', '2021-11-17 08:01:24', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2cf493dd0006', '电脑', '1', null, null, '线上寄修', '曹', '31', '132', '2021-11-17 22:12:39', '2021-11-17 08:12:46', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d1811ce0007', '电脑', '1', null, null, '到点维修', '123', '123', '123', '2021-11-17 16:51:20', '2021-11-17 08:51:30', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d1a26d20008', '电脑', '1', null, null, '线上寄修', '曹', '123', '123', '2021-11-17 19:53:42', '2021-11-17 08:53:48', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d1be8b50009', '电脑', '1', null, null, '线上寄修', '曹', '123', '213', '2021-12-17 16:55:38', '2021-11-17 08:55:44', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d1e2c18000a', '电脑', '1', null, null, '线上寄修', '兆祺曹', '123', '123', '2021-11-17 16:58:06', '2021-11-17 08:58:12', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d35eed1000b', '电脑', '1', null, null, '线上寄修', '兆祺曹', '123', '123', '2021-11-17 23:23:42', '2021-11-17 09:24:07', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d39fbd5000c', '电脑', '1', null, null, '线上寄修', '123', '123', '123', '2021-11-17 17:28:26', '2021-11-17 09:28:32', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d3b5f11000d', '电脑', '1', null, null, '到点维修', '11', 'qwe', 'qwe', '2021-11-17 20:29:59', '2021-11-17 09:30:05', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d3cabb5000e', '电脑', '1', null, null, '线上寄修', '兆祺曹', '132', '132', '2021-11-17 22:31:16', '2021-11-17 09:31:31', null);
INSERT INTO `fix_goods` VALUES ('402848817d2c68e3017d2d3e3ae1000f', '电脑', '1', null, null, '线上寄修', 'Light', '123', '123', '2021-11-17 17:33:04', '2021-11-17 09:33:13', null);
INSERT INTO `fix_goods` VALUES ('402848817d3bae5b017d3c2c405a0000', '电脑', '1', null, null, '线上寄修', '111', '11', '111', '2021-11-20 15:07:45', '2021-11-20 07:07:53', null);
INSERT INTO `fix_goods` VALUES ('402848817d3bae5b017d3c2ed23e0001', '电脑', '1', null, null, '线上寄修', 'ddd', 'ss', 'sss', '2021-11-20 23:10:35', '2021-11-20 07:10:41', null);
INSERT INTO `fix_goods` VALUES ('402848817d50636d017d5078ae640004', '电脑', '1', null, null, '线上寄修', '曹', '123', '1321', '2021-11-24 13:43:40', '2021-11-24 05:43:46', null);
INSERT INTO `fix_goods` VALUES ('402848817d6507bb017d66af15700007', '电脑', '1', null, null, '线上寄修', '123123', '12312', '12312', '2024-11-28 23:14:41', '2021-11-28 13:14:49', null);
INSERT INTO `fix_goods` VALUES ('8a8aa5097d7a1457017d7a91f2d10019', '电脑', '1', null, null, '线上寄修', '231', '321', 'cs', '2021-12-02 23:55:17', '2021-12-02 09:55:25', null);
INSERT INTO `fix_goods` VALUES ('8a8aa5097d7a1457017d7a981240001a', '电脑', '1', null, null, '线上寄修', 'cs', '32112', '213123', '2025-12-02 18:05:54', '2021-12-02 10:02:06', null);

-- ----------------------------
-- Table structure for goods_comment
-- ----------------------------
DROP TABLE IF EXISTS `goods_comment`;
CREATE TABLE `goods_comment` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `goods_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `parent_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `content_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `all_reply` int DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `like_num` int DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of goods_comment
-- ----------------------------
INSERT INTO `goods_comment` VALUES ('2', '2c9f80e57fe2c9b5017fe2ff18cf000d', null, '111', 'rrrr', null, 'goods', null, '2022-04-11 13:32:07', null);
INSERT INTO `goods_comment` VALUES ('2c9f80e57f635810017f8bb35f6b0014', '402848817d1d8832017d1daa0f88000b', null, '111', 'cds', '0', null, '0', '2022-03-15 03:51:03', null);
INSERT INTO `goods_comment` VALUES ('2c9f80e57f635810017f8c2550fb001b', '2c9f80e57f635810017f8bad7bc80011', null, '111', '111', '1', null, '0', '2022-03-15 05:55:30', null);
INSERT INTO `goods_comment` VALUES ('2c9f80e57f635810017f8c29af6c001c', '2c9f80e57f635810017f8bad7bc80011', '2c9f80e57f635810017f8c2550fb001b', '111', 'good', '0', null, '0', '2022-03-15 06:00:16', null);
INSERT INTO `goods_comment` VALUES ('2c9f80e57f635810017f95bf34d70034', '2c9f80e57f635810017f95be70c70032', null, '333', 'good', '0', null, '0', '2022-03-17 02:40:10', null);

-- ----------------------------
-- Table structure for goods_pic
-- ----------------------------
DROP TABLE IF EXISTS `goods_pic`;
CREATE TABLE `goods_pic` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `userid` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `goodsid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `src` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `upload_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of goods_pic
-- ----------------------------
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f8bbde6890017', '1', '2c9f80e57f635810017f8bad7bc80011', 'group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '1', 'recycle_shop_type', '2022-03-15 04:02:33');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f8bcb756a0019', '', '2c9f80e57f635810017f8bcb34d50018', 'group1/M00/00/02/rB8AQ2IwE0-AdRfnAAEbLT6tR2U653.jpg', '1', 'activity_img', '2022-03-15 04:17:21');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f8ca3aba30026', '1', '2c9f80e57f635810017f8ca3499b0024', 'group1/M00/00/02/rB8AQ2IwSpSAN_QUAA-67Xw26eg362.jpg', '1', 'recycle_shop_type', '2022-03-15 08:13:31');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f8cd00a62002a', '', '2c9f80e57f635810017f8ccfd6320029', 'group1/M00/00/02/rB8AQ2IwVgSAVIoSAAEbLT6tR2U919.jpg', '1', 'activity_img', '2022-03-15 09:01:59');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f95be71820033', '2c9f80e57f63578c017f8d02d5e60047', '2c9f80e57f635810017f95be70c70032', 'group1/M00/00/02/rB8AQ2IynyqAFOltAAGig5N2elc687.jpg', '1', 'recycle_shop_type', '2022-03-17 02:39:20');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f96648925003a', '1', '2c9f80e57f635810017f966488690039', 'group1/M00/00/02/rB8AQ2IyyduADaR3AAE8qm2IAe4541.png', '1', 'recycle_shop_type', '2022-03-17 05:40:45');
INSERT INTO `goods_pic` VALUES ('2c9f80e57f635810017f9675c860003f', '1', '2c9f80e57f635810017f9675c69b003e', 'group1/M00/00/02/rB8AQ2IyzkeANBasAAzTUWPu6aQ961.png', '1', 'recycle_shop_type', '2022-03-17 05:59:36');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2d7bf290002', '1', null, 'group1/M00/00/02/rB8AQ2JGXBOAZIjwAAMff4rK6jw158.png', '1', 'recycle_shop_type', '2022-04-01 01:57:44');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2da67830004', '1', '2c9f80e57fe2c9b5017fe2da65900003', 'group1/M00/00/02/rB8AQ2JGXMGAOrc6AAE89R9EuQ8870.png', '1', 'recycle_shop_type', '2022-04-01 02:00:38');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2e7cf810006', '1', '2c9f80e57fe2c9b5017fe2e7cd7e0005', 'group1/M00/00/02/rB8AQ2JGYC-AWqhqAAEpqU3KAdc757.png', '1', 'recycle_shop_type', '2022-04-01 02:15:17');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2f0c2860008', '1', '2c9f80e57fe2c9b5017fe2f0c0820007', 'group1/M00/00/02/rB8AQ2JGYnuAfV6QAADCDvgAME0736.png', '1', 'recycle_shop_type', '2022-04-01 02:25:04');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2f861ec000a', '1', '2c9f80e57fe2c9b5017fe2f85fd90009', 'group1/M00/00/02/rB8AQ2JGZG6AT1yPAAR71ryftpc230.png', '1', 'recycle_shop_type', '2022-04-01 02:33:23');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2fa9b6d000c', '1', '2c9f80e57fe2c9b5017fe2fa9969000b', 'group1/M00/00/02/rB8AQ2JGZQCAcp1lAAEvOihYHB0165.png', '1', 'recycle_shop_type', '2022-04-01 02:35:49');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe2ff1ae2000e', '1', '2c9f80e57fe2c9b5017fe2ff18cf000d', 'group1/M00/00/02/rB8AQ2JGZieAR_cdAAMff4rK6jw209.png', '1', 'recycle_shop_type', '2022-04-01 02:40:44');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fe9c57bc90035', '1', '2c9f80e57fe2c9b5017fe9c57ab00034', 'group1/M00/00/02/rB8AQ2JIIiiAIpjWAAElNmYdKfA269.png', '1', 'recycle_shop_type', '2022-04-02 10:15:08');
INSERT INTO `goods_pic` VALUES ('2c9f80e57fe2c9b5017fff4c72d3003a', '1', '2c9f80e57fe2c9b5017fff4c6de10039', 'group1/M00/00/02/rB8AQ2JNpPSACcn_AAB7TyEFYOI274.png', '1', 'recycle_shop_type', '2022-04-06 14:34:35');

-- ----------------------------
-- Table structure for grade
-- ----------------------------
DROP TABLE IF EXISTS `grade`;
CREATE TABLE `grade` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `grade` int DEFAULT NULL,
  `min_value` int DEFAULT NULL,
  `max_value` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of grade
-- ----------------------------
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb77be3c0001', '1', '1', '1', '0', '2021-10-29 09:53:15', '2021-11-14 15:23:17');
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb77e6b50002', '2', '10', '20', '1', '2021-10-29 09:53:25', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb7806c50003', '3', '20', '30', '1', '2021-10-29 09:53:33', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb7825f80004', '4', '30', '100', '1', '2021-10-29 09:53:41', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb784e730005', '5', '100', '200', '1', '2021-10-29 09:53:52', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb7877b80006', '6', '200', '500', '1', '2021-10-29 09:54:02', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb7893f20007', '7', '500', '1000', '1', '2021-10-29 09:54:10', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb78c86e0008', '8', '1000', '99999', '1', '2021-10-29 09:54:23', null);
INSERT INTO `grade` VALUES ('402848817ccb746b017ccb792a2b0009', '0', '0', '0', '0', '2021-10-29 09:54:48', '2021-10-29 09:59:03');

-- ----------------------------
-- Table structure for grade_goods
-- ----------------------------
DROP TABLE IF EXISTS `grade_goods`;
CREATE TABLE `grade_goods` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `goods_category_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `grade_goods_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `grade_count` int DEFAULT NULL,
  `goods_count` int DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of grade_goods
-- ----------------------------
INSERT INTO `grade_goods` VALUES ('402848817d36c1ad017d36cdd5550002', '402848817ca72d90017ca832fcf90004', '米奇', '10', '117', '1', '2021-11-19 06:06:39', '2022-03-15 04:28:49');
INSERT INTO `grade_goods` VALUES ('402848817d36c1ad017d371d8d940005', '402848817ca1d92b017ca1dc3a580001', '皮卡丘', '10', '11', '0', '2021-11-19 07:33:43', '2022-04-08 06:24:53');
INSERT INTO `grade_goods` VALUES ('8a8aa5097d79af71017d7a3a042b0001', '402848817ca1d92b017ca1dc3a580001', '玩偶', '111', '111', '0', '2021-12-02 08:19:22', null);
INSERT INTO `grade_goods` VALUES ('8a8aa5097d79af71017d7a7f8da70004', '402848817ca1d92b017ca1dc3a580001', '游戏机', '3121', '0', '1', '2021-12-02 09:35:19', '2021-12-02 09:35:30');

-- ----------------------------
-- Table structure for order_list
-- ----------------------------
DROP TABLE IF EXISTS `order_list`;
CREATE TABLE `order_list` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `user_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `goods_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '订单物流表',
  `address_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `express_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `order_status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `product_count` double(11,0) DEFAULT NULL,
  `goods_count_price` double(255,0) DEFAULT NULL,
  `order_amount_total` double(255,0) DEFAULT NULL,
  `pay_channel` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `order_settlement_status` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `order_settlement_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `delivey_time` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `send_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of order_list
-- ----------------------------
INSERT INTO `order_list` VALUES ('2c9f80e57fe9b0fb017fff4cae18000d', '1', '2c9f80e57fe2c9b5017fff4c6de10039', '2c9f80e57f63578c017f95b5ce230067', '111', '10005', '1', '1', '0', null, null, '10005', null, '2022-04-06 14:34:50', null, '2022-04-06  22:34:40', null);
INSERT INTO `order_list` VALUES ('402848817d2ce94c017d2d3a24280014', '2c9f80e57f63578c017f8d02d5e60047', '2c9f80e57f635810017f8ca3499b0024', '402848817d7a70b1017d7a90cc0e0003', '圆通快递', '10006', '0', '123', '123', '支付宝', '123', '10006', '2021-11-17 09:28:55', '2021-11-17 09:28:45', '2021-11-17 09:28:55', '2021-11-17 17:28:39', null);

-- ----------------------------
-- Table structure for points
-- ----------------------------
DROP TABLE IF EXISTS `points`;
CREATE TABLE `points` (
  `id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `userid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `grade` int DEFAULT NULL,
  `count` int DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of points
-- ----------------------------
INSERT INTO `points` VALUES ('402848817ccbfa13017ccc5d9a4c0001', '13', 'c', '1', '1', '0', '2021-10-29 14:04:19', null);
INSERT INTO `points` VALUES ('402848817ccbfa13017ccc837a710004', '12', '11', '1', '1', '0', '2021-10-29 14:45:41', null);
INSERT INTO `points` VALUES ('8a8aa5097cd0530e017cd053c88d0000', '402848817cb6ed16017cb6eee9200000', '123', '5', '171', '1', '2021-10-30 08:32:00', '2021-11-24 05:44:59');
INSERT INTO `points` VALUES ('8a8ad3f27cd3c760017cd3fbac790000', '12', '1', '1', '1', '1', '2021-10-31 01:34:19', null);
INSERT INTO `points` VALUES ('402848817d61266f017d61adcc460000', '1', 'ccc', '1', '1111', '1', '2021-11-27 13:55:20', '2022-04-08 06:24:52');
INSERT INTO `points` VALUES ('2c9f80e57f90afff017f90b0a10d0000', '2c9f80e57f63578c017f8d02d5e60047', null, '1', '10', '1', '2022-03-16 03:06:09', '2022-03-17 02:36:06');

-- ----------------------------
-- Table structure for recycle_goods
-- ----------------------------
DROP TABLE IF EXISTS `recycle_goods`;
CREATE TABLE `recycle_goods` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `submit_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `category_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `weight` double(255,0) DEFAULT NULL,
  `old_price` double(255,2) DEFAULT NULL,
  `single_price` double(255,2) DEFAULT NULL,
  `count` int DEFAULT NULL,
  `count_price` double(255,2) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `update_date` datetime DEFAULT NULL,
  `postage_price` double DEFAULT NULL,
  `is_postage` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`) USING BTREE,
  CONSTRAINT `recycle_goods_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `recycle_goods_category` (`id`) ON DELETE SET NULL ON UPDATE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of recycle_goods
-- ----------------------------
INSERT INTO `recycle_goods` VALUES ('2c9f80e57f635810017f8bad7bc80011', '一些杂物', '2c9f80e57f63578c017f8d02d5e60047', '402848817ca1d92b017ca1dc69c00003', '12', '1.00', '10.00', '1', '10.00', '0', '2022-03-15 03:44:37', '2022-03-16 08:29:56', '1', '到付', '11');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57f635810017f8ca3499b0024', 'xjj', '1', '402848817ca72d90017ca832fcf90004', '12', '50.00', '100.00', '50', '5000.00', '0', '2022-03-15 08:13:06', null, '12', '不包邮', '11');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57f635810017f95be70c70032', 'pad', '2c9f80e57f63578c017f8d02d5e60047', '402848817ca72d90017ca834fb27000a', '20', '2000.00', '1000.00', '1', '1000.00', '0', '2022-03-17 02:39:20', null, '20', '不包邮', 'pad good');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57f635810017f966488690039', 'waste', '1', '402848817ca1d92b017ca1dc69c00003', '15', '55.00', '66.00', '12', '792.00', '0', '2022-03-17 05:40:45', null, '15', '不包邮', 'waste');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57f635810017f9675c69b003e', 'yifi', '1', '402848817ca1d92b017ca1dc69c00003', '12', '12.00', '58.00', '15', '870.00', '0', '2022-03-17 05:59:35', null, '45', '不包邮', '123');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57fe2c9b5017fe2f85fd90009', '1111111', '1', '402848817ca72d90017ca834fb27000a', '111', '111.00', '11.00', '111', '1221.00', '0', '2022-04-01 02:33:23', null, '11', '不包邮', '111');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57fe2c9b5017fe2fa9969000b', '11111111', '1', '402848817ca1d92b017ca1dc69c00003', '111', '111.00', '11.00', '111', '1221.00', '0', '2022-04-01 02:35:48', null, '11', '不包邮', '1111');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57fe2c9b5017fe2ff18cf000d', '2222222', '1', '402848817ce96bf9017ce9999a6f0000', '222', '222.00', '22.00', '22', '484.00', '0', '2022-04-01 02:40:43', null, '22', '不包邮', '2');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57fe2c9b5017fe9c57ab00034', '1111', '1', '402848817ca1d92b017ca1dc3a580001', '111', '11.00', '11.00', '111', '1221.00', '0', '2022-04-02 10:15:08', null, '11', '包邮', '1111');
INSERT INTO `recycle_goods` VALUES ('2c9f80e57fe2c9b5017fff4c6de10039', 'test', '1', '402848817ca1d92b017ca1dc3a580001', '1', '1.00', '1.00', '1', '1.00', '0', '2022-04-06 14:34:33', null, '1', '包邮', 'test');

-- ----------------------------
-- Table structure for recycle_goods_category
-- ----------------------------
DROP TABLE IF EXISTS `recycle_goods_category`;
CREATE TABLE `recycle_goods_category` (
  `id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `points` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `update_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of recycle_goods_category
-- ----------------------------
INSERT INTO `recycle_goods_category` VALUES ('402848817ca1d92b017ca1dc3a580001', '美妆', '10', '1', '2021-10-21 07:58:57', '2021-11-14 15:10:31');
INSERT INTO `recycle_goods_category` VALUES ('402848817ca1d92b017ca1dc69c00003', '衣服 ', '100', '1', '2021-10-21 07:59:09', '2021-10-21 08:09:26');
INSERT INTO `recycle_goods_category` VALUES ('402848817ca72d90017ca83226ad0002', '箱包', '1000', '1', '2021-10-22 13:30:30', null);
INSERT INTO `recycle_goods_category` VALUES ('402848817ca72d90017ca832d0a70003', '配件', '10000', '1', '2021-10-22 13:31:15', null);
INSERT INTO `recycle_goods_category` VALUES ('402848817ca72d90017ca832fcf90004', '鞋品', '1001', '1', '2021-10-22 13:31:26', null);
INSERT INTO `recycle_goods_category` VALUES ('402848817ca72d90017ca834fb27000a', '电子产品', '1', '1', '2021-10-22 13:33:37', null);
INSERT INTO `recycle_goods_category` VALUES ('402848817ce96bf9017ce9999a6f0000', '潮鞋', '0', '1', '2021-11-04 06:18:50', '2021-11-14 15:13:58');
INSERT INTO `recycle_goods_category` VALUES ('402848817ce96bf9017ce999d5bd0001', '户外运动', '0', '1', '2021-11-04 06:19:06', null);
INSERT INTO `recycle_goods_category` VALUES ('402848817ce96bf9017ce99a21680002', '其他', '0', '1', '2021-11-04 06:19:25', null);

-- ----------------------------
-- Table structure for shop_cart
-- ----------------------------
DROP TABLE IF EXISTS `shop_cart`;
CREATE TABLE `shop_cart` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `price` varchar(255) DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_order_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of shop_cart
-- ----------------------------
INSERT INTO `shop_cart` VALUES ('2', '2', 'http://49.7.205.140:8888/group1/M00/00/02/rB8AQ2JAUSqAZPttAABLOOn9ZJA866.png', '2', '1', '1', '1', '1', '2022-03-29 12:13:51', '2022-03-29 12:14:33', '2022-03-29 12:14:29');
INSERT INTO `shop_cart` VALUES ('2c90863a7fd42980017fd42a52a20000', '1', 'http://49.7.205.140:8888/group1/M00/00/02/rB8AQ2JAUSqAZPttAABLOOn9ZJA866.png', '1', '1', '12', '1', '1', '2022-03-29 05:33:38', '2022-03-29 06:33:38', null);
INSERT INTO `shop_cart` VALUES ('2c9f80e57fff6824018001cbe54e0001', '11', 'http://49.7.205.140:8888/group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '一些杂物', '10', '1', 'recycle_goods', '1', '2022-04-07 02:13:01', null, null);
INSERT INTO `shop_cart` VALUES ('2c9f80e580089547018012f710ac0000', '11', 'http://49.7.205.140:8888/group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '一些杂物', '10', '1', 'recycle_goods', '1', '2022-04-10 10:13:42', null, null);
INSERT INTO `shop_cart` VALUES ('2c9f80e580089547018012f710ac0001', '11', 'http://49.7.205.140:8888/group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg', '一些杂物', '10', '1', 'recycle_goods', '1', '2022-04-10 10:13:42', null, null);
