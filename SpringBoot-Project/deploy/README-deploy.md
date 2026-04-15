# Deploy Guide

## Requirements

1. Install `JDK 8`
2. Install `MySQL 5.7` or `MySQL 8.x`
3. Install `Redis 6.x` or `Redis 7.x`

## First-time setup

1. Create database: `springbootproject`
2. Import `db.sql`
3. Open `config/application.yml` and update:
   - MySQL host
   - MySQL username and password
   - Redis host and port
4. Make sure `upload/` and `SpringBootproject.jar` are in the same folder
5. Double-click `start-server.bat`

## Default URLs

- Frontend: `http://localhost:8080/SpringBootproject/front/front/index.html`
- Admin: `http://localhost:8080/SpringBootproject/admin/admin/dist/index.html#/login`

## Build release package

Run in `SpringBoot-Project`:

```bat
package-release.bat
```

It will generate:

```text
SpringBoot-Project\release
```

You can send the entire `release` folder to others.
