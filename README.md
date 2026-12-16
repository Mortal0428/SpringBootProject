# SpringBootProject · 明星周边产品销售网站

基于 Spring Boot + MyBatis-Plus 的全栈电商（商城）系统：用户端可浏览商品、加购物车、下单与余额支付，管理端可管理商品、订单、退款审批与销售统计。

[![GitHub stars](https://img.shields.io/github/stars/Mortal0428/SpringBootProject?style=flat-square)](https://github.com/Mortal0428/SpringBootProject/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/Mortal0428/SpringBootProject?style=flat-square)](https://github.com/Mortal0428/SpringBootProject/forks)
[![Last commit](https://img.shields.io/github/last-commit/Mortal0428/SpringBootProject?style=flat-square)](https://github.com/Mortal0428/SpringBootProject/commits)
[![Repo size](https://img.shields.io/github/repo-size/Mortal0428/SpringBootProject?style=flat-square)](https://github.com/Mortal0428/SpringBootProject)

## 功能特性

### 用户端（前台，Layui + Vue）

- 商品浏览、搜索、详情查看与商品收藏；
- 购物车与收货地址管理；
- 在线下单与余额支付，订单支付 / 取消 / 退款申请 / 确认收货；
- 订单评价（自动关联已完成订单）、商品资讯浏览、在线客服。

### 管理端（后台，Vue + Element UI）

- 用户管理，商品分类与商品信息管理（含库存、价格）；
- 订单全状态管理（未支付 / 已支付 / 已发货 / 已完成 / 退款中 / 已退款 / 已取消）；
- 退款审批：同意退款自动退回用户余额，驳回需填写原因；
- 订单评价管理与审核、轮播图配置、在线客服回复；
- 销售统计报表（ECharts 可视化）。

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端框架 | Spring Boot 2.2.2（JDK 1.8） |
| 持久层 | MyBatis-Plus 2.3 / MyBatis |
| 数据库 | MySQL 5.7+ / 8.x，连接池 HikariCP |
| 权限 | Apache Shiro 1.3.2 |
| 前台 UI | Layui + Vue.js 2.x |
| 后台 UI | Vue.js 2.x + Element UI，图表 ECharts |
| 构建 | Maven（自带 mvnw） |

## 快速开始

环境要求：**JDK 1.8**（不支持 JDK 11+）、MySQL 5.7 或 8.x、Maven 3.6+；不需要 Redis、Node.js 等额外服务。

```bash
git clone https://github.com/Mortal0428/SpringBootProject.git
cd SpringBootProject
```

1. 初始化数据库：

```sql
CREATE DATABASE springbootproject DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE springbootproject;
SOURCE springbootproject.sql;   -- 推荐脚本；db.sql 为备用
```

2. 修改数据库配置：编辑 `SpringBoot-Project/src/main/resources/application.yml` 中 `spring.datasource` 的 `url` / `username` / `password` 为你本地的 MySQL 信息（不要把真实密码提交到仓库）。

3. 启动项目（三选一）：

```bash
# 方式一：Maven 命令行
cd SpringBoot-Project
mvn spring-boot:run

# 方式二：打包运行
mvn clean package -DskipTests
java -jar target/SpringBootproject-0.0.1-SNAPSHOT.jar
```

方式三：用 IntelliJ IDEA 打开 `SpringBoot-Project` 目录导入为 Maven 项目，运行启动类 `com.SpringbootSchemaApplication`。

4. 访问系统（上下文路径为 `/SpringBootproject`，注意大小写）：

| 页面 | URL |
|------|-----|
| 前台首页 | http://localhost:8080/SpringBootproject/front/front/index.html |
| 后台登录 | http://localhost:8080/SpringBootproject/admin/admin/dist/index.html |

默认演示账号见[原 README 存档](docs/ORIGINAL-README.md)；用户也可在前台自行注册。图片不显示时请确认仓库根目录 `upload/` 存在，且以项目根目录为工作目录启动。

## 项目结构

```text
SpringBootProject/
├── SpringBoot-Project/              # Spring Boot 主工程
│   ├── pom.xml                      # Maven 依赖（Spring Boot 2.2.2 / JDK 1.8）
│   ├── src/main/java/com/
│   │   ├── controller/              # 控制器（商品/购物车/订单/用户/客服/统计等）
│   │   ├── service/                 # 服务层
│   │   ├── dao/                     # 数据访问层（Mapper）
│   │   ├── entity/                  # 实体类
│   │   ├── config/                  # 全局配置（Shiro、CORS 等）
│   │   ├── interceptor/             # 拦截器
│   │   └── utils/                   # 工具类
│   └── src/main/resources/
│       ├── application.yml          # 应用配置（端口 8080，上下文 /SpringBootproject）
│       ├── mapper/                  # MyBatis XML 映射
│       ├── front/front/             # 前台静态页面（Layui + Vue）
│       └── admin/admin/             # 后台管理页面（Vue + Element UI）
├── springbootproject.sql            # 数据库初始化脚本（推荐）
├── db.sql                           # 数据库初始化脚本（备用）
├── upload/                          # 上传文件目录（含默认商品图片）
└── docs/ORIGINAL-README.md          # 标准化前的原 README 存档（含 FAQ）
```

## 文档

- [原 README 存档](docs/ORIGINAL-README.md)：完整的功能清单、默认账号、访问地址与常见问题（数据库连接失败、表不存在、404、图片不显示、Maven 镜像等）。

## 许可证

本仓库未声明开源许可证（无 LICENSE 文件）；原 README 注明本项目仅供学习交流使用，请勿用于商业用途。
