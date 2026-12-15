#!/usr/bin/env bash
# Docker コンテナで IG をビルドする。
# 処理内容は `docker compose up --build` と同じ (entrypoint.sh)。終了後にコンテナを削除し、所要時間を表示する。
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$SCRIPT_DIR"

START_TIME=$SECONDS

# 終了時に総所要時間を表示
show_elapsed() {
    local status=$?
    local elapsed=$((SECONDS - START_TIME))

    printf '\n==================================\n'
    printf 'Total elapsed time: %02d:%02d:%02d\n' \
        $((elapsed / 3600)) \
        $(((elapsed % 3600) / 60)) \
        $((elapsed % 60))
    printf '==================================\n'

    if [ "$status" -ne 0 ]; then
        echo "Build failed (exit code: $status)"
    fi
}
trap show_elapsed EXIT

echo "=== Docker build ==="
docker compose build ig_compiler

# 出力先を事前に作成する (未作成だと Linux では Docker が root 所有で作成するため)
mkdir -p "$PROJECT_DIR/output"

echo "=== Docker run ==="
docker compose run --rm ig_compiler

echo "=== IG Publisher build completed ==="
