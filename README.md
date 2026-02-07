# WireGuard UI Service

一个基于 **WireGuard** 的点对点组网管理服务，后端使用 **Java**，支持 Docker 部署。

---

## 镜像地址

**Docker Hub**
```
ldxw/wireguard-ui-service:latest
ldxw/wireguard-ui-service:YYYYMMDD
```

**GHCR**
```
ghcr.io/ldxw/wireguard-ui-service:latest
ghcr.io/ldxw/wireguard-ui-service:YYYYMMDD
```

---

## 启动方式

```bash
docker compose up -d
```

---

## 说明

- Java 服务默认端口：`10000`
- API 前缀：`/api`
- Docker 环境中服务之间请使用 **服务名或容器 IP** 通信，不要使用 `127.0.0.1`
- 小内存服务器建议限制 JVM 内存并开启 swap

---

## 作者

**QQ：982257633**
