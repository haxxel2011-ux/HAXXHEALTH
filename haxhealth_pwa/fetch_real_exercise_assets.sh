#!/usr/bin/env bash
set -euo pipefail
mkdir -p www/assets
echo "Downloading 800+ public-domain real-human exercise images from yuhonas/free-exercise-db..."
git clone --depth 1 https://github.com/yuhonas/free-exercise-db.git /tmp/free-exercise-db
mkdir -p www/assets/exercises
cp -r /tmp/free-exercise-db/exercises/* www/assets/exercises/
cp /tmp/free-exercise-db/dist/exercises.json www/assets/exercises/exercises.json
rm -rf /tmp/free-exercise-db
echo "Done! Real human exercise images saved to www/assets/exercises/"
