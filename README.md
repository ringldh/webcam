# Mobile Camera Watermark Webpage

## Features
- Invoke mobile camera (front/back switch)
- Take photo and add watermark automatically:
  - Place (auto locate + manual override)
  - Time (`YYYY-MM-DD HH:mm`)
- Save image by download
- System share support (when browser supports file sharing)

## Windows quick start
1. Double click `run-local.bat`
2. Keep that terminal window open
3. Open on phone browser: `http://<your-lan-ip>:8090`

PowerShell alternative:

```powershell
py -3 -m http.server 8090 --bind 0.0.0.0
```

For camera/geolocation on mobile, HTTPS is recommended (or localhost during local testing).

## If LAN access fails
1. Start server with `run-local.bat`
2. Run PowerShell as Administrator, then:

```powershell
powershell -ExecutionPolicy Bypass -File .\allow-firewall-8090.ps1
```

3. Make sure phone/computer are on same Wi-Fi and router AP isolation is disabled.

## Important platform notes
- Web pages cannot silently write directly into iOS/Android photo album without user interaction.
- Android Chrome usually saves downloads into gallery/download folder.
- iPhone Safari usually needs `Share -> Save Image` to put it into Photos.

## Deploy suggestion
Deploy this page to HTTPS hosting (for example: Vercel, Netlify, GitHub Pages + custom HTTPS).

## Nginx backend proxy for Tencent key
- Frontend now calls `/api/reverse-geocode` (same domain).
- Tencent key is configured in Nginx, not in frontend files.
- `key.ini` is no longer required.

Use config template:
- [nginx-webcam.conf.example](C:\Users\jin\Desktop\webcam\nginx-webcam.conf.example)

Minimal steps:
1. Replace `server_name`, `root`, and `YOUR_TENCENT_KEY` in the template.
2. Put it into `/etc/nginx/sites-available/` and enable it.
3. Run:

```bash
sudo nginx -t && sudo systemctl reload nginx
```
