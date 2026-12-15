#!/usr/bin/env bash
# 継続ビルド（ソース変更を監視して自動再ビルド）: Linux / Mac / Git Bash 用
# IG Publisher の Rapido 監視モード（-rapido -watch）を使うため、最新の IG Publisher が必要（_updatePublisher で更新）
# 本ファイルはプロジェクト独自管理のため、_updatePublisher では上書きしない
cd "$(dirname "$0")" || exit 1
exec bash ./_genonce.sh -rapido -watch "$@"
