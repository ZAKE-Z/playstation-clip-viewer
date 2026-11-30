# PS5 Media Gallery for Linux

[简体中文](README.zh-CN.md) · English

A headless Debian companion that archives your own PlayStation clips and screenshots to WebDAV. Its bilingual, PlayStation-inspired web interface supports previews, batch downloads with restart recovery, per-file retries, and verified local-video cleanup. It does not need Flutter, a desktop session, or a browser installed on the server.

This is an unofficial companion to [PlayStation Clip Viewer](https://github.com/CallMeTak/playstation-clip-viewer). The upstream Flutter app is unchanged; this companion lives in `linux-headless/`. It uses Sony endpoints that may change or reject nonstandard clients. No Sony credentials are distributed with the companion.

## Quick start

1. On a Debian 13 host with Python 3.11+ and systemd, enter `linux-headless/` and run `sudo sh install.sh`.
2. Edit `/etc/psclips/psclips.env` as root. Supply `PSCLIPS_OAUTH_CLIENT_ID`, `PSCLIPS_OAUTH_CLIENT_SECRET`, and `PSCLIPS_OAUTH_REDIRECT_URI` for an OAuth client you are authorized to use with the PSN gallery flow. The redirect URI must match the registered one. Optionally set `PSCLIPS_OAUTH_SCOPES` and `PSCLIPS_PROXY` (an HTTP proxy URL). Without valid client configuration, the dashboard works but cannot import a Sony session. Restart with `sudo systemctl restart psclips`.
3. Grant a trusted SSH user access to the dashboard socket on the server: `sudo usermod -aG psclips YOUR_LINUX_USERNAME`. Reconnect so the group change takes effect. The group grants full web administration through the socket; add only trusted users.
4. On your computer, open this tunnel and leave it running:

   ```sh
   ssh -N -o ExitOnForwardFailure=yes \
     -L 127.0.0.1:18765:/run/psclips/admin.sock YOUR_LINUX_USERNAME@YOUR_SERVER
   ```

   Open <http://127.0.0.1:18765/>. No LAN HTTP port is opened by default.
5. In **System Settings → Sony sign-in**, open Sony's sign-in and session pages in the same browser session. Finish sign-in and paste only the `npsso` value into the dashboard. Do not put it in an issue, log, or command line. Then set a writable WebDAV destination under **System Settings → WebDAV storage**; HTTPS is recommended.

Use **EN / 中文** in the dashboard header to change the interface language. The choice is saved in the current browser.

## Daily use

- Click a thumbnail to preview; filter by type or status, then select and download. Normal downloads skip previously verified uploads. **Force redownload** can restore a missing backup without overwriting a conflicting file of the same name.
- Work is filed by game and retains the Sony capture title. The extension matches the downloaded media format. Local files live in `/var/lib/psclips/captures/`.
- Open **Task history** for per-file problems and retry controls. A restart resumes from the next pending file; a complete local copy can go straight to upload. Partial downloads restart from the beginning. Clearing failure history keeps retryable entries and does not delete media.
- Automatic downloads for videos and screenshots are both on by default. The service checks every five minutes once Sony and WebDAV are configured. Use the two header switches to opt out independently. Only captures available in Sony's cloud can be downloaded.
- **Delete local videos** verifies the current WebDAV copy against the original SHA-256 before removing the local copy. It never deletes screenshots, the cloud copy, or the WebDAV copy.
