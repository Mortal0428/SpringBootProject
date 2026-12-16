# 🛒 明星周边产品销售网站（SpringBoot Project）

> 基于 **Spring Boot + MyBatis-Plus + Layui + Vue (Element UI)** 的全栈电商系统，提供用户端商品浏览/下单/支付与管理端订单管理/退款审批/商品管理等完整功能。

**仓库地址**：[https://github.com/Mortal0428/SpringBootProject](https://github.com/Mortal0428/SpringBootProject)

---

## 📋 目录

- [功能特性](#功能特性)
- [技术栈](#技术栈)
- [项目结构](#项目结构)
- [环境要求](#环境要求)
- [快速开始](#快速开始)
- [访问地址](#访问地址)
- [默认账号](#默认账号)
- [常见问题](#常见问题)
- [许可证](#许可证)

---

## 功能特性

### 用户端（前台）
- 商品浏览、搜索、详情查看
- 购物车管理
- 收货地址管理
- 在线下单与余额支付
- 订单管理（支付 / 取消 / 退款申请 / 确认收货）
- 退款申请需填写退款理由，提交后等待管理员审核
- 订单评价（自动关联已完成订单）
- 商品收藏
- 在线客服
- 商品资讯浏览

### 管理端（后台）
- 用户管理
- 商品分类 / 商品信息管理（含库存、价格）
- 订单全状态管理（未支付 / 已支付 / 已发货 / 已完成 / 退款中 / 已退款 / 已取消）
- **退款审批**：管理员可审核退款申请，支持同意退款（自动退回用户余额）或驳回（需填写驳回原因）
- 订单评价管理与审核
- 销售统计报表（ECharts 可视化）
- 轮播图配置
- 在线客服回复

---

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端框架 | Spring Boot 2.2.2 |
| 持久层 | MyBatis-Plus 2.3 |
| 数据库 | MySQL 5.7+ / 8.x |
| 连接池 | HikariCP |
| 权限 | Apache Shiro 1.3.2 |
| JSON | FastJSON 1.2.8 |
| 工具库 | Hutool 4.0、Commons-Lang3 |
| 前台UI | Layui + Vue.js 2.x |
| 后台UI | Vue.js 2.x + Element UI |
| 图表 | ECharts |
| 构建 | Maven |

---

## 项目结构

```
SpringBootProject/
├── SpringBoot-Project/                    # Spring Boot 主工程
│   ├── pom.xml                            # Maven 依赖配置
│   ├── src/main/java/com/
│   │   ├── annotation/                    # 自定义注解
│   │   ├── config/                        # 全局配置（Shiro、CORS等）
│   │   ├── controller/                    # 控制器层
│   │   ├── dao/                           # 数据访问层（Mapper）
│   │   ├── entity/                        # 实体类
│   │   ├── interceptor/                   # 拦截器
│   │   ├── service/                       # 服务层
│   │   └── utils/                         # 工具类
│   ├── src/main/resources/
│   │   ├── application.yml                # 应用配置（数据库连接等）
│   │   ├── mapper/                        # MyBatis XML 映射文件
│   │   ├── front/front/                   # 前台静态页面（Layui + Vue）
│   │   └── admin/admin/                   # 后台管理页面（Vue + Element UI）
│   └── src/main/resources/static/         # 静态资源
├── springbootproject.sql                  # 数据库初始化脚本（推荐使用）
├── db.sql                                 # 数据库初始化脚本（备用）
├── upload/                                # 上传文件目录（含默认商品图片）
└── README.md                              # 项目说明文档
```

---

## 环境要求

| 软件 | 版本要求 | 说明 |
|------|----------|------|
| JDK | **1.8**（必须） | 不支持 JDK 11+，请使用 JDK 8 |
| MySQL | 5.7 或 8.x | 字符集使用 `utf8` |
| Maven | 3.6+ | 若使用 IDE 自带 Maven 可忽略 |
| IDE | IntelliJ IDEA / Eclipse | 推荐 IDEA |

> **注意**：本项目 **不需要** Redis、Node.js 等额外服务，开箱即用。

---

## 快速开始

### 第一步：克隆项目

```bash
git clone https://github.com/Mortal0428/SpringBootProject.git
cd SpringBootProject
```

### 第二步：初始化数据库

1. 打开 MySQL 客户端（Navicat / MySQL Workbench / 命令行均可）

2. 创建数据库：

```sql
CREATE DATABASE springbootproject DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
```

3. 选择该数据库，导入根目录下的 SQL 脚本：

```sql
USE springbootproject;
SOURCE springbootproject.sql;
```

**或者**在 Navicat 中：右键数据库 → 运行 SQL 文件 → 选择 `springbootproject.sql`

### 第三步：修改数据库配置

编辑文件：`SpringBoot-Project/src/main/resources/application.yml`

找到以下配置，修改为你本地的 MySQL 信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/springbootproject?useUnicode=true&characterEncoding=utf-8&serverTimezone=Asia/Shanghai&useSSL=false&autoReconnect=true&allowPublicKeyRetrieval=true
    username: root          # ← 改为你的 MySQL 用户名
    password: 123456        # ← 改为你的 MySQL 密码
```

### 第四步：启动项目

#### 方式一：使用 IDE 启动（推荐）

1. 用 IDEA 打开 `SpringBoot-Project` 目录（作为 Maven 项目导入）
2. 等待 Maven 依赖下载完成
3. 找到启动类 `com.SpringbootSchemaApplication`
4. 右键 → `Run`

#### 方式二：使用 Maven 命令行启动

```bash
cd SpringBoot-Project
mvn spring-boot:run
```

#### 方式三：打包后运行

```bash
cd SpringBoot-Project
mvn clean package -DskipTests
java -jar target/SpringBootproject-0.0.1-SNAPSHOT.jar
```

### 第五步：访问系统

启动成功后，控制台会显示 `Started SpringbootSchemaApplication`，此时打开浏览器访问即可。

---

## 访问地址

| 页面 | URL |
|------|-----|
| **前台首页** | [http://localhost:8080/SpringBootproject/front/front/index.html](http://localhost:8080/SpringBootproject/front/front/index.html) |
| **后台登录** | [http://localhost:8080/SpringBootproject/admin/admin/dist/index.html](http://localhost:8080/SpringBootproject/admin/admin/dist/index.html) |

---

## 默认账号

| 角色 | 用户名 | 密码 | 登录入口 |
|------|--------|------|----------|
| 管理员 | `abo` | `aboo` | 后台管理页面 |
| 用户 | `1` | `11` | 前台用户登录 |

> 用户也可以通过前台页面自行注册新账号。

---

## 常见问题

### Q1：启动报 `Communications link failure` 或数据库连接失败

**原因**：MySQL 未启动或连接配置不正确。

**解决**：
1. 确认 MySQL 服务已启动
2. 检查 `application.yml` 中的 `url`、`username`、`password` 是否正确
3. 如果 MySQL 端口不是 `3306`，请修改 URL 中的端口号

### Q2：启动报 `Table 'xxx' doesn't exist`

**原因**：数据库未导入或导入的 SQL 文件不正确。

**解决**：重新执行第二步的数据库初始化操作，确保使用 `springbootproject.sql` 文件。

### Q3：访问页面显示 404

**原因**：端口或上下文路径不匹配。

**解决**：确认访问地址包含 `/SpringBootproject/` 上下文路径（注意大小写）。

### Q4：图片不显示

**原因**：`upload` 目录未正确放置。

**解决**：确保项目根目录下的 `upload/` 文件夹存在且包含图片文件。如果是通过 IDE 启动，工作目录应设置为项目根目录。

### Q5：Maven 依赖下载缓慢

**解决**：在 Maven 的 `settings.xml` 中配置阿里云镜像：

```xml
<mirror>
  <id>aliyun</id>
  <name>Aliyun Maven</name>
  <url>https://maven.aliyun.com/repository/public</url>
  <mirrorOf>central</mirrorOf>
</mirror>
```

---

## 许可证

本项目仅供学习交流使用，请勿用于商业用途。
