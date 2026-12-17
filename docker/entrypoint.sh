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

# IG Publisher を取得する。_updatePublisher.sh は常に最新版を取得するため使わず、
# docker-compose.yml で指定したバージョンを使う。ダウンロード済みなら再利用する。
publisher_jar="publisher-${IG_PUBLISHER_VERSION:?is not set}.jar"
mkdir -p input-cache
if [ ! -f "input-cache/$publisher_jar" ]; then
    echo "Downloading IG Publisher $IG_PUBLISHER_VERSION..."
    rm -f input-cache/publisher*.jar input-cache/publisher*.jar.tmp
    if ! curl -sSfL -o "input-cache/$publisher_jar.tmp" \
        "https://github.com/HL7/fhir-ig-publisher/releases/download/$IG_PUBLISHER_VERSION/publisher.jar"; then
        echo "Failed to download IG Publisher $IG_PUBLISHER_VERSION."
        exit 1
    fi
    mv "input-cache/$publisher_jar.tmp" "input-cache/$publisher_jar"
fi
# _genonce.sh は input-cache/publisher.jar を参照する
ln -sf "$publisher_jar" input-cache/publisher.jar

echo "Running IG Publisher..."
export JAVA_TOOL_OPTIONS='-Xmx4g -Xms512m -Dfile.encoding=UTF-8'
# develop の CI と同じく、用語サーバーは使わない (-tx n/a)。tx.fhir.org は IG Publisher 2.0.25 の
# リクエスト方式を拒否するため、使うと IG の内容と無関係なエラーが大量に出る。
bash _genonce.sh -tx n/a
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
