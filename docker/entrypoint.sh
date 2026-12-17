#!/bin/bash

# FHIRパッケージキャッシュを完全クリア（アトミック削除エラー回避）
# IG Publisherが起動時にキャッシュをクリアしようとして失敗するため、
# 事前に全てのパッケージを削除し、必要なものだけを保持する
echo "Clearing FHIR package cache to avoid atomic delete errors..."
rm -rf /root/.fhir/packages/hl7.fhir.uv.*
rm -rf /root/.fhir/packages/hl7.terminology.*
rm -rf /root/.fhir/packages/*.lock
rm -rf /root/.fhir/packages/packages.ini
find /root/.fhir/packages -name "*.lock" -delete 2>/dev/null || true
find /root/.fhir/packages -type d -name "#*" -exec rm -rf {} + 2>/dev/null || true

# リポジトリ (/source) を作業用ボリューム (/repository) へ同期する。
# Docker Desktop の bind mount は I/O が遅いため、ビルドはボリューム上で行う。
# ビルド生成物 (input-cache 等) は同期対象から除外し、ボリューム内に残して次回のビルドで再利用する。
echo "Syncing source to work volume..."
if ! command -v rsync > /dev/null; then
    echo "rsync is not installed. The Docker image is outdated. Please run 'docker compose build'."
    exit 1
fi
if ! rsync -rlt --delete --omit-dir-times --no-perms --no-owner --no-group \
    --exclude='/.git' \
    --exclude='/output/' \
    --exclude='/temp/' \
    --exclude='/input-cache/' \
    --exclude='/fsh-generated/' \
    --exclude='/node_modules/' \
    /source/ /repository/; then
    echo "Failed to sync source. Please check the rsync error above."
    exit 1
fi

cd /repository || exit 1
bash _updatePublisher.sh -y

echo "Running IG Publisher..."
export JAVA_TOOL_OPTIONS='-Xmx4g -Xms512m -Dfile.encoding=UTF-8'
bash _genonce.sh
result=$?

if [ $result -ne 0 ]; then
    echo "An error occurred. Please check the process."
    exit $result
fi

# ビルド結果をホストの output フォルダ (/destination) へコピーする
echo "Copying output to host..."
if [ ! -d /repository/output ]; then
    echo "Output folder was not generated. Please check the process."
    exit 1
fi
if ! rsync -rlt --delete --omit-dir-times --no-perms --no-owner --no-group \
    /repository/output/ /destination/; then
    echo "Failed to copy output. Please check the process."
    exit 1
fi

echo "Compilation completed successfully. Exiting."
