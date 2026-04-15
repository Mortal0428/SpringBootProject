# SpringBootproject

这是一个前后端一体化的 Spring Boot 电商项目。

项目包含：

- 前台门户：`/front/front/index.html`
- 后台管理：`/admin/admin/dist/index.html#/login`
- 后端服务：Spring Boot + MyBatis + Shiro + Redis + MySQL

## 环境要求

- JDK 8
- MySQL 5.7 / 8.x
- Redis 6.x / 7.x

## 首次运行

1. 创建数据库：`springbootproject`
2. 导入项目根目录下的 `db.sql`
3. 修改 `src/main/resources/application.yml`

需要确认的配置：

- MySQL 地址
- MySQL 用户名与密码
- Redis 地址与端口

## 启动方式

### 后端

IDEA 中启动：

```text
com.SpringbootSchemaApplication
```

或命令行：

```bat
mvnw.cmd spring-boot:run
```

### 访问地址

- 前台首页：
  `http://localhost:8080/SpringBootproject/front/front/index.html`
- 后台登录：
  `http://localhost:8080/SpringBootproject/admin/admin/dist/index.html#/login`

## 生成发布包

在 `SpringBoot-Project` 目录执行：

```bat
package-release.bat
```

执行完成后会生成：

```text
release/
```

把整个 `release` 目录交给别人即可。

## 推荐提交到 GitHub 的内容

- `src/`
- `pom.xml`
- `mvnw`
- `mvnw.cmd`
- `db.sql`
- `deploy/`
- `README.md`

## 不建议提交的内容

- `target/`
- `release/`
- `node_modules/`
- 本地上传文件
- 日志文件
- 真实数据库密码
