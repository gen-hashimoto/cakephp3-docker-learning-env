#!/bin/sh

set -eu

BASE_DIR="../cakephp3-docker"

echo "Creating CakePHP 3 Docker learning environment..."

# ディレクトリ作成
mkdir -p \
  "$BASE_DIR/docker" \
  "$BASE_DIR/app" \
  "$BASE_DIR/db-data"

# 空ファイル作成（既存なら何もしない）
touch \
  "$BASE_DIR/docker/Dockerfile" \
  "$BASE_DIR/docker-compose.yml"

echo "Done."
echo
echo "Directory structure:"
find "$BASE_DIR" -maxdepth 2 -print