# HaxHealth — Futuristic Fitness, Nutrition & Step Counter
**Developed by Haxxel**

## Included Deployment Programs & Files (14 Files)
1. `index.html` — Futuristic Glassmorphic HUD Web App (1,190+ Foods, GymMane Interactive Body Map + Holo-Trainer, HaxHealth Step Counter, 8 Theme Presets, 108+ Google Fonts, 20-Q Onboarding)
2. `manifest.json` & `sw.js` — Offline PWA manifest & Network-First Service Worker
3. `icon-192.png` & `icon-512.png` — Adaptive Android/PWA icons
4. `package.json` & `capacitor.config.json` — Capacitor Android APK project configuration
5. `health-connect-bridge.js` — Native Google Health Connect & hardware step counter bridge
6. `android-permissions.xml` — `ACTIVITY_RECOGNITION` & Health Connect permissions for `AndroidManifest.xml`
7. `build_apk.sh` — One-command local Android APK builder
8. `.github/workflows/build-android-apk.yml` — Cloud GitHub Actions workflow to auto-build `.apk` without Android Studio
9. `deploy_cloudflare.sh` & `wrangler.toml` — Cloudflare Pages/Workers deployment
10. `Dockerfile` & `docker-compose.yml` — Self-hosted container deployment

## Option A: Build Android APK in the Cloud (Zero Local Setup)
1. Push this folder to a GitHub repository.
2. Open the **Actions** tab → **Build HaxHealth Android APK** → **Run workflow**.
3. Download the compiled `app-debug.apk` artifact directly onto your phone!

## Option B: Build Android APK Locally
```bash
chmod +x build_apk.sh
./build_apk.sh
```

## Option C: Deploy as PWA on Cloudflare
```bash
chmod +x deploy_cloudflare.sh
./deploy_cloudflare.sh
```
