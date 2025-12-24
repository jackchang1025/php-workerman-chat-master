# Docker 一键环境（ThinkPHP + Workerman + MySQL）

本目录已补齐 `docker-compose.yml`，包含 4 个服务：

- `mysql`：MySQL 5.7（启动时自动导入 `docker/database/kefu_2025-11-24_08-21-05_mysql.sql`）
- `php`：PHP-FPM（ThinkPHP Web 站点，PHP 7.4）
- `nginx`：对外提供 Web（默认 `8088`）
- `workerman`：运行 `websocket/start.php`（PHP 8.1 CLI，默认 WebSocket `2020`、HTTP API `2945`）

## 启动

在 `php-workerman-chat-master` 目录执行：

```bash
docker compose up -d --build
```

> 配置项（端口、数据库密码等）已从 `docker-compose.yml` 移到项目根目录的 `.env` 文件中：先按需修改 `.env` 再启动即可。
>
> - 首次使用：`cp .env.example .env`（如果你本地没有 `.env`）
> - `.env` 已加入 `.gitignore`，避免把密码提交到仓库（建议只提交 `.env.example`）

查看状态：

```bash
docker compose ps
docker compose logs -f workerman
```

## 访问地址（默认）

- Web：`http://localhost:8088`（可用 `WEB_PORT` 覆盖）
- WebSocket：`ws://localhost:2020`（可用 `WS_PORT` 覆盖）
- Workerman HTTP API：`http://localhost:2945`（可用 `API_PORT` 覆盖）

常见后台入口（ThinkPHP 5.1 常用写法）：

- 管理后台：`http://localhost:8088/admin/login/index.html`
- 商户后台：`http://localhost:8088/seller/login/index.html`
（如果你改了 `WEB_PORT`，把上面的 `8088` 换成对应端口即可）

## 数据库（默认）

- 数据库连接信息请以 `.env` 为准（`MYSQL_*` / `DB_*`）。

> 默认 **不再把 MySQL 暴露到宿主机 3306**，避免与本机已有 MySQL 冲突。如果你需要宿主机直连，可以在 `docker-compose.yml` 给 `mysql` 加上端口映射，例如：`"3307:3306"`。

> 注意：SQL 初始化脚本只会在 **MySQL 数据卷首次创建** 时自动导入。想重新导入请执行 `docker compose down -v` 后再 `up`。

## 默认账号（来自你提供的 SQL + 项目加盐规则）

- 管理员：`admin`
- 密码：`123123`

## 配置项（环境变量覆盖）

本次改造把以下配置改为可用环境变量覆盖（不破坏原默认值）：

- ThinkPHP 数据库：`DB_HOST/DB_PORT/DB_NAME/DB_USER/DB_PASS/DB_CHARSET`（见 `config/database.php`）
- Workerman 数据库/端口/SSL：
  - `DB_HOST/DB_PORT/DB_NAME/DB_USER/DB_PASS/DB_CHARSET`
  - `WS_PORT`（默认 `2020`）、`API_PORT`（默认 `2945`）
  - `WS_SSL`（默认 `true`，compose 里设置为 `0`）
  - `WS_SSL_CERT`、`WS_SSL_KEY`（当 `WS_SSL=1` 时需要提供容器内绝对路径）
- Web 页面拼接 websocket 地址：
  - `SERVICE_PROTOCOL`（如 `ws://` 或 `wss://`）
  - `SERVICE_SOCKET`（如 `localhost:2020`）
  - `SERVICE_DOMAIN`（如 `http://localhost:8088`）


