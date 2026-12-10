#!/usr/bin/env bash
# Publish the site: copy index.html and assets from main to the live branch, which is what the public sees.
# Refuses to run unless the pre-launch check passes. Run from the repo root on a clean main.
set -e
cd "$(dirname "$0")/.."
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "Run this on main."; exit 2; }
[ -z "$(git status --porcelain)" ] || { echo "Commit or stash your changes first."; exit 2; }
bash scripts/prelaunch-check.sh || { echo "Not promoting."; exit 1; }
git fetch origin live
git checkout -B live origin/live
git checkout main -- index.html assets
git commit -m "Publish site from main" || echo "Nothing new to publish."
git push origin live
git checkout main
