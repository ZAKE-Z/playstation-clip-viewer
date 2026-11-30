# PS5 Media Gallery for Linux

**English** · [简体中文](#简体中文)

This fork turns [PlayStation Clip Viewer](https://github.com/CallMeTak/playstation-clip-viewer) into a **headless Linux service**: a PlayStation-styled web dashboard that archives your own PS5 clips and screenshots to a NAS folder or WebDAV, automatically and on a schedule. No Flutter, no desktop session, no browser on the server.

> Documentation of the original Flutter desktop app lives in [README.upstream.md](README.upstream.md). This fork does not change or execute the upstream app; see [linux-headless/README.md](linux-headless/README.md) for how the editions differ.

## Features

- Bilingual (English / 简体中文) web gallery with previews, filters, and status per capture
- Staging folder → verified backup to a **local folder** (`/data/media`) **or WebDAV** (choose one in Storage settings)
- Automatic syncing for videos and screenshots every 5 minutes, with per-file failure history, retry controls, and tasks that survive restarts
- SHA-256 verified cleanup of staged files; captures keep their Sony titles and are filed by game

## Docker (recommended)

Images are built by GitHub Actions: `ghcr.io/zake-z/ps5-media-gallery` (amd64 + arm64). Preset web port is **8095** on the host (host networking, so LAN access rules keep working).

```yaml
services:
  ps5-media-gallery:
    image: ghcr.io/zake-z/ps5-media-gallery:latest
    container_name: ps5-media-gallery
    network_mode: host
    environment:
      PORT: "8095"
      # PSCLIPS_PROXY: http://proxy.example:3128
    volumes:
      - ./ps5-media:/data/media     # required
      - ./ps5-config:/data/config
    restart: unless-stopped
```

```sh
mkdir -p ps5-media ps5-config
docker compose up -d
# open http://<host-ip>:8095/
```

`/data/media` is required and holds your captures. `/data/config` keeps the database, settings, and credentials. Sony OAuth client credentials are supplied by the operator via `/data/config` (see [linux-headless/README.md](linux-headless/README.md)); none are included in the image. The proxy is optional and configured only through the `PSCLIPS_PROXY` environment variable.

## Script deployment

`linux-headless/install.sh` installs a systemd service instead of a container; see [linux-headless/README.md](linux-headless/README.md) (English) or [linux-headless/README.zh-CN.md](linux-headless/README.zh-CN.md) (简体中文) for the full guide.

## Acknowledgements

- Upstream app and reverse-engineered PSN endpoints: [CallMeTak/playstation-clip-viewer](https://github.com/CallMeTak/playstation-clip-viewer) — see [README.upstream.md](README.upstream.md).
- This fork only adds the Linux web edition; it does not include or modify the upstream Flutter code. Unofficial software; not affiliated with Sony.

---

## 简体中文

本分叉把 [PlayStation Clip Viewer](https://github.com/CallMeTak/playstation-clip-viewer) 扩展成 **无桌面的 Linux 服务**：通过仿 PS5 风格的双语网页，把 PS5 录屏和截图自动、定时备份到 NAS 目录或 WebDAV。服务器不需要 Flutter、桌面环境或浏览器。

> 原 Flutter 桌面版的文档在 [README.upstream.md](README.upstream.md)。本分叉不修改、不运行上游应用；版本差异见 [linux-headless/README.zh-CN.md](linux-headless/README.zh-CN.md)。

### 功能

- 中英文双语网页图库：预览、筛选、每个素材的云端/暂存/备份状态
- 素材先进暂存目录，再备份到 **本地目录**（`/data/media`）**或 WebDAV**（在「存储」中二选一），备份后回读校验
- 视频和截图默认每 5 分钟自动同步；逐文件失败记录、一键重试，批量任务重启后续跑
- 按游戏归档、保留 Sony 标题；校验通过后才清理暂存

### Docker（推荐）

镜像由 GitHub Actions 构建：`ghcr.io/zake-z/ps5-media-gallery`（amd64 + arm64）。预设网页端口为宿主机 **8095**（host 网络，保留局域网访问限制）。

```yaml
services:
  ps5-media-gallery:
    image: ghcr.io/zake-z/ps5-media-gallery:latest
    container_name: ps5-media-gallery
    network_mode: host
    environment:
      PORT: "8095"
      # PSCLIPS_PROXY: http://proxy.example:3128
    volumes:
      - ./ps5-media:/data/media     # 必选
      - ./ps5-config:/data/config
    restart: unless-stopped
```

```sh
mkdir -p ps5-media ps5-config
docker compose up -d
# 浏览器打开 http://<宿主机IP>:8095/
```

`/data/media` 为必选映射，保存下载的素材；`/data/config` 保存数据库、设置和凭据。Sony OAuth 客户端凭据由部署者通过 `/data/config` 提供（见 [linux-headless/README.zh-CN.md](linux-headless/README.zh-CN.md)），镜像内不含任何凭据。代理仅通过 `PSCLIPS_PROXY` 环境变量配置。

### 脚本部署

`linux-headless/install.sh` 安装 systemd 服务（非容器）；完整步骤见 [linux-headless/README.zh-CN.md](linux-headless/README.zh-CN.md) 或英文版 [linux-headless/README.md](linux-headless/README.md)。

### 致谢

- 上游应用与 PSN 接口逆向：[CallMeTak/playstation-clip-viewer](https://github.com/CallMeTak/playstation-clip-viewer)，原文档见 [README.upstream.md](README.upstream.md)。
- 本分叉仅新增 Linux 网页版；不包含、不修改上游 Flutter 代码。非官方软件，与 Sony 无关。
