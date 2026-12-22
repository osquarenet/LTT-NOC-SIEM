#!/usr/bin/env bash
# Creates a PUBLIC GitHub repo from this folder. Needs git and the GitHub CLI (gh).
set -euo pipefail
cd "$(dirname "$0")"
gh auth status >/dev/null 2>&1 || gh auth login
[ -d .git ] || git init -b main
git add README.md .gitignore docs config
git commit -m "Add LibreNMS build notes and configs"
gh repo create LTT-NOC-SIEM --public --source=. --remote=origin --push
gh repo view --json url -q .url
