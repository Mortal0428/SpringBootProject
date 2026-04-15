/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80020
 Source Host           : localhost:3306
 Source Schema         : springbootproject

 Target Server Type    : MySQL
 Target Server Version : 80020
 File Encoding         : 65001

 Date: 15/04/2026 12:01:11
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '地址',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收货地址',
  `phone` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261805366 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '地址' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, '2025-04-24 18:47:42', 1, '宇宙银河系金星1号', '金某', '13823888881', '是');
INSERT INTO `address` VALUES (2, '2025-04-24 18:47:42', 2, '宇宙银河系金星2号', 'Jin', '13823888882', '是');
INSERT INTO `address` VALUES (3, '2021-04-24 18:47:42', 3, '宇宙银河系金星3号', '水某', '13823888883', '是');
INSERT INTO `address` VALUES (4, '2021-04-24 18:47:42', 4, '宇宙银河系金星4号', '火某', '13823888884', '是');
INSERT INTO `address` VALUES (5, '2021-04-24 18:47:42', 5, '宇宙银河系金星5号', '土某', '13823888885', '是');
INSERT INTO `address` VALUES (6, '2021-04-24 18:47:42', 6, '宇宙银河系金星6号', '月某', '13823888886', '是');
INSERT INTO `address` VALUES (1619261805365, '2021-04-24 18:56:44', 1619261761781, '广东省梅州市梅江区江南街道白马四巷作新小学', '陈一', '12312312312', '是');

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `goodid` bigint(0) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品名称',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '图片',
  `buynumber` int(0) NOT NULL COMMENT '购买数量',
  `price` float DEFAULT NULL COMMENT '单价',
  `discountprice` float DEFAULT NULL COMMENT '会员折扣价格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619262094089 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '购物车表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for chat
-- ----------------------------
DROP TABLE IF EXISTS `chat`;
CREATE TABLE `chat`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `adminid` bigint(0) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '提问',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '回复',
  `isreply` int(0) DEFAULT NULL COMMENT '是否回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261995371 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '在线客服' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat
-- ----------------------------
INSERT INTO `chat` VALUES (61, '2021-04-24 18:47:42', 1, 1, '提问1', '回复1', 1);
INSERT INTO `chat` VALUES (62, '2021-04-24 18:47:42', 2, 2, '提问2', '回复2', 2);
INSERT INTO `chat` VALUES (63, '2021-04-24 18:47:42', 3, 3, '提问3', '回复3', 3);
INSERT INTO `chat` VALUES (64, '2021-04-24 18:47:42', 4, 4, '提问4', '回复4', 4);
INSERT INTO `chat` VALUES (65, '2021-04-24 18:47:42', 5, 5, '提问5', '回复5', 5);
INSERT INTO `chat` VALUES (66, '2021-04-24 18:47:42', 6, 6, '提问6', '回复6', 6);
INSERT INTO `chat` VALUES (1619261936328, '2021-04-24 18:58:56', 1619261761781, NULL, '请问现在下单什么时候发货', NULL, 0);
INSERT INTO `chat` VALUES (1619261995370, '2021-04-24 18:59:54', 1619261761781, 1, NULL, '明天', NULL);

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '配置参数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png');
INSERT INTO `config` VALUES (2, 'picture2', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png');
INSERT INTO `config` VALUES (3, 'picture3', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png');
INSERT INTO `config` VALUES (6, 'homepage', NULL);

-- ----------------------------
-- Table structure for dingdanpingjia
-- ----------------------------
DROP TABLE IF EXISTS `dingdanpingjia`;
CREATE TABLE `dingdanpingjia`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '订单编号',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品名称',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品分类',
  `pingfen` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '评分',
  `tianjiatupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '添加图片',
  `pingjianeirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '评价内容',
  `pingjiariqi` date DEFAULT NULL COMMENT '评价日期',
  `yonghuming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '用户',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '手机',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619262179417 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单评价' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dingdanpingjia
-- ----------------------------
INSERT INTO `dingdanpingjia` VALUES (41, '2021-04-24 18:47:42', '订单编号1', '商品名称1', '商品分类1', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容1', '2021-04-24', '用户1', '手机1', '是', '');
INSERT INTO `dingdanpingjia` VALUES (42, '2021-04-24 18:47:42', '订单编号2', '商品名称2', '商品分类2', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容2', '2021-04-24', '用户2', '手机2', '是', '');
INSERT INTO `dingdanpingjia` VALUES (43, '2021-04-24 18:47:42', '订单编号3', '商品名称3', '商品分类3', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容3', '2021-04-24', '用户3', '手机3', '是', '');
INSERT INTO `dingdanpingjia` VALUES (44, '2021-04-24 18:47:42', '订单编号4', '商品名称4', '商品分类4', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容4', '2021-04-24', '用户4', '手机4', '是', '');
INSERT INTO `dingdanpingjia` VALUES (45, '2021-04-24 18:47:42', '订单编号5', '商品名称5', '商品分类5', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容5', '2021-04-24', '用户5', '手机5', '是', '');
INSERT INTO `dingdanpingjia` VALUES (46, '2021-04-24 18:47:42', '订单编号6', '商品名称6', '商品分类6', '1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '评价内容6', '2021-04-24', '用户6', '手机6', '是', '');
INSERT INTO `dingdanpingjia` VALUES (1619262179416, '2021-04-24 19:02:58', '20214241859628187604', '肖战马克杯', '杯子', '5', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '物流很快，杯子不错', '2021-04-24', '1', '12312312312', '是', '感谢支持');

-- ----------------------------
-- Table structure for discussshangpinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discussshangpinxinxi`;
CREATE TABLE `discussshangpinxinxi`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(0) NOT NULL COMMENT '关联表id',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `nickname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '用户',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 127 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品信息评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of discussshangpinxinxi
-- ----------------------------
INSERT INTO `discussshangpinxinxi` VALUES (121, '2021-04-24 18:47:42', 1, 1, '用户1', '评论内容1', '回复内容1');
INSERT INTO `discussshangpinxinxi` VALUES (122, '2021-04-24 18:47:42', 2, 2, '用户2', '评论内容2', '回复内容2');
INSERT INTO `discussshangpinxinxi` VALUES (123, '2021-04-24 18:47:42', 3, 3, '用户3', '评论内容3', '回复内容3');
INSERT INTO `discussshangpinxinxi` VALUES (124, '2021-04-24 18:47:42', 4, 4, '用户4', '评论内容4', '回复内容4');
INSERT INTO `discussshangpinxinxi` VALUES (125, '2021-04-24 18:47:42', 5, 5, '用户5', '评论内容5', '回复内容5');
INSERT INTO `discussshangpinxinxi` VALUES (126, '2021-04-24 18:47:42', 6, 6, '用户6', '评论内容6', '回复内容6');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
  `introduction` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '简介',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '图片',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261721182 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品资讯' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (111, '2021-04-24 18:47:42', '标题1', '简介1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容1</p>');
INSERT INTO `news` VALUES (112, '2021-04-24 18:47:42', '标题2', '简介2', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容2</p>');
INSERT INTO `news` VALUES (113, '2021-04-24 18:47:42', '标题3', '简介3', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容3</p>');
INSERT INTO `news` VALUES (114, '2021-04-24 18:47:42', '标题4', '简介4', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容4</p>');
INSERT INTO `news` VALUES (115, '2021-04-24 18:47:42', '标题5', '简介5', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容5</p>');
INSERT INTO `news` VALUES (116, '2021-04-24 18:47:42', '标题6', '简介6', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>内容6</p>');
INSERT INTO `news` VALUES (1619261721181, '2021-04-24 18:55:20', '商品优惠资讯', '商品优惠活动', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '<p>全场商品参与618优惠活动，具体详见商品详情页</p><p><img src=\"http://localhost:8080/SpringBootproject/upload/1770087593856.png\"></p>');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '订单编号',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `goodid` bigint(0) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品名称',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品图片',
  `buynumber` int(0) NOT NULL COMMENT '购买数量',
  `price` float NOT NULL DEFAULT 0 COMMENT '价格/积分',
  `discountprice` float DEFAULT 0 COMMENT '折扣价格',
  `total` float NOT NULL DEFAULT 0 COMMENT '总价价格/总积分',
  `discounttotal` float DEFAULT 0 COMMENT '折扣总价',
  `type` int(0) DEFAULT 1 COMMENT '支付类型',
  `status` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '状态',
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '收货',
  `remark` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '退款备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `orderid`(`orderid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619262100720 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1619261947031, '2021-04-24 18:59:06', '20214241859628187604', 'shangpinxinxi', 1619261761781, 1619261686914, '肖战马克杯', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', 3, 59, 59, 177, 177, 1, '已完成', '广东省梅州市梅江区江南街道白马四巷作新小学', '12312312312', '陈一');
INSERT INTO `orders` VALUES (1619262100719, '2021-04-24 19:01:39', '20214241913975053973', 'shangpinxinxi', 1619261761781, 34, '商品名称4', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', 2, 99.9, 99.9, 199.8, 199.8, 1, '已支付', '广东省梅州市梅江区江南街道白马四巷作新小学', '12312312312', '陈一');

-- ----------------------------
-- Table structure for shangpinfenlei
-- ----------------------------
DROP TABLE IF EXISTS `shangpinfenlei`;
CREATE TABLE `shangpinfenlei`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品分类',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shangpinfenlei`(`shangpinfenlei`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261659178 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangpinfenlei
-- ----------------------------
INSERT INTO `shangpinfenlei` VALUES (21, '2021-04-24 18:47:42', '商品分类1');
INSERT INTO `shangpinfenlei` VALUES (22, '2021-04-24 18:47:42', '商品分类2');
INSERT INTO `shangpinfenlei` VALUES (23, '2021-04-24 18:47:42', '商品分类3');
INSERT INTO `shangpinfenlei` VALUES (24, '2021-04-24 18:47:42', '商品分类4');
INSERT INTO `shangpinfenlei` VALUES (25, '2021-04-24 18:47:42', '商品分类5');
INSERT INTO `shangpinfenlei` VALUES (26, '2021-04-24 18:47:42', '商品分类6');
INSERT INTO `shangpinfenlei` VALUES (1619261652794, '2021-04-24 18:54:12', '杯子');
INSERT INTO `shangpinfenlei` VALUES (1619261659177, '2021-04-24 18:54:18', '抱枕');

-- ----------------------------
-- Table structure for shangpinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `shangpinxinxi`;
CREATE TABLE `shangpinxinxi`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品名称',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品分类',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '图片',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '规格',
  `shangpinxiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '商品详情',
  `clicktime` datetime(0) DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(0) DEFAULT 0 COMMENT '点击次数',
  `price` float NOT NULL COMMENT '价格',
  `onelimittimes` int(0) DEFAULT -1 COMMENT '单限',
  `alllimittimes` int(0) DEFAULT -1 COMMENT '库存',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261686915 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangpinxinxi
-- ----------------------------
INSERT INTO `shangpinxinxi` VALUES (31, '2021-04-24 18:47:42', '商品名称1', '商品分类1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格1', '<p>商品详情1</p>', '2021-04-24 18:51:08', 2, 99.9, 1, 99);
INSERT INTO `shangpinxinxi` VALUES (32, '2021-04-24 18:47:42', '商品名称2', '商品分类2', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格2', '<p>商品详情2</p>', '2021-04-24 18:51:19', 3, 99.9, 2, 99);
INSERT INTO `shangpinxinxi` VALUES (34, '2021-04-24 18:47:42', '商品名称4', '商品分类4', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格4', '<p>商品详情4</p>', '2021-04-24 19:01:47', 20, 99.9, 6, 0);
INSERT INTO `shangpinxinxi` VALUES (35, '2021-04-24 18:47:42', '商品名称5', '商品分类5', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格5', '<p>商品详情5</p>', '2021-04-24 18:56:08', 8, 99.9, 5, 99);
INSERT INTO `shangpinxinxi` VALUES (36, '2021-04-24 18:47:42', '商品名称6', '商品分类6', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格6', '<p>商品详情6</p>', '2021-04-24 18:47:42', 6, 99.9, 6, 99);
INSERT INTO `shangpinxinxi` VALUES (1619261686914, '2021-04-24 18:54:46', '肖战马克杯', '杯子', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '单支装', '<p>商品介绍</p><p><img src=\"http://localhost:8080/SpringBootproject/upload/1770087593856.png\"></p>', '2021-04-24 18:59:14', 7, 59, 5, 47);

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `refid` bigint(0) DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261910841 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', 'b7u7cl5kbxpwjrwfebkjpiic7lkt3u5p', '2021-04-24 18:49:35', '2021-04-24 20:03:16');
INSERT INTO `token` VALUES (2, 1619261761781, '1', 'yonghu', '用户', 'c4wh61yhi3erm088yy23wdz7uz1wln7k', '2021-04-24 18:56:07', '2021-04-24 20:02:22');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'abo', 'aboo', '管理员', '2021-04-24 18:47:42');

-- ----------------------------
-- Table structure for xiaoshoutongji
-- ----------------------------
DROP TABLE IF EXISTS `xiaoshoutongji`;
CREATE TABLE `xiaoshoutongji`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品名称',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '商品分类',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '图片',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '规格',
  `shuliang` int(0) DEFAULT NULL COMMENT '数量',
  `jiage` int(0) DEFAULT NULL COMMENT '价格',
  `zongjine` int(0) DEFAULT NULL COMMENT '总金额',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `beizhu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619262013246 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '销售统计' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of xiaoshoutongji
-- ----------------------------
INSERT INTO `xiaoshoutongji` VALUES (51, '2021-04-24 18:47:42', '商品名称1', '商品分类1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格1', 1, 1, 1, '2021-04-24', '备注1');
INSERT INTO `xiaoshoutongji` VALUES (52, '2021-04-24 18:47:42', '商品名称2', '商品分类2', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格2', 2, 2, 4, '2021-04-24', '备注2');
INSERT INTO `xiaoshoutongji` VALUES (53, '2021-04-24 18:47:42', '商品名称3', '商品分类3', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格3', 3, 3, 3, '2021-04-24', '备注3');
INSERT INTO `xiaoshoutongji` VALUES (54, '2021-04-24 18:47:42', '商品名称4', '商品分类4', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格4', 4, 4, 4, '2021-04-24', '备注4');
INSERT INTO `xiaoshoutongji` VALUES (55, '2021-04-24 18:47:42', '商品名称5', '商品分类5', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格5', 5, 5, 5, '2021-04-24', '备注5');
INSERT INTO `xiaoshoutongji` VALUES (56, '2021-04-24 18:47:42', '商品名称6', '商品分类6', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '规格6', 6, 6, 36, '2021-04-29', '备注6');
INSERT INTO `xiaoshoutongji` VALUES (1619262013245, '2021-04-24 19:00:12', '肖战马克杯', '杯子', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '单支装', 3, 59, 177, '2021-04-24', NULL);

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '姓名',
  `touxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '头像',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '手机',
  `money` float DEFAULT 0 COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yonghuming`(`yonghuming`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1619261761782 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (11, '2021-04-24 18:47:42', '用户1', '123456', '姓名1', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888881', 100);
INSERT INTO `yonghu` VALUES (12, '2021-04-24 18:47:42', '用户2', '123456', '姓名2', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888882', 100);
INSERT INTO `yonghu` VALUES (13, '2021-04-24 18:47:42', '用户3', '123456', '姓名3', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888883', 100);
INSERT INTO `yonghu` VALUES (14, '2021-04-24 18:47:42', '用户4', '123456', '姓名4', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888884', 100);
INSERT INTO `yonghu` VALUES (15, '2021-04-24 18:47:42', '用户5', '123456', '姓名5', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888885', 100);
INSERT INTO `yonghu` VALUES (16, '2021-04-24 18:47:42', '用户6', '123456', '姓名6', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '13823888886', 100);
INSERT INTO `yonghu` VALUES (1619261761781, '2021-04-24 18:56:01', '1', '11', '陈一', 'http://localhost:8080/SpringBootproject/upload/1770087593856.png', '男', '12312312312', 623.2);

SET FOREIGN_KEY_CHECKS = 1;
