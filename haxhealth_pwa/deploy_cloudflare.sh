#!/usr/bin/env bash
set -euo pipefail
mkdir -p www
cp index.html manifest.json sw.js icon-192.png icon-512.png health-connect-bridge.js www/
npx wrangler pages deploy www --project-name=haxhealth
