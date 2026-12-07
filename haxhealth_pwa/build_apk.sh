#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Installing Capacitor & Health Connect dependencies..."
npm install

echo "[2/4] Preparing www/ bundle..."
npm run prepare:www

if [ ! -d "android" ]; then
  echo "[3/4] Initializing Android platform..."
  npx cap add android
fi

echo "[4/4] Syncing web assets & building Debug APK..."
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
echo "APK ready at: android/app/build/outputs/apk/debug/app-debug.apk"
