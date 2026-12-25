#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REMOTE_DIR="/home/ubuntu/coil"

rsync -az --delete \
  --exclude '.git/' \
  --exclude 'bazel-*' \
  --exclude 'MODULE.bazel.lock' \
  "$ROOT/" "rattle-dev:${REMOTE_DIR}/"

ssh rattle-dev "cd ${REMOTE_DIR} && bazel run //:program"
