# Proposal

## Why

`CLAUDE.md` の Build Commands 節には Linux/Mac 向けの継続ビルドとして `bash _gencontinuous.sh` が載っています。しかし、リポジトリのルートには `_gencontinuous.sh` がありません（Issue #978）。このため、Linux/Mac の開発者は書かれた手順のままでは継続ビルドを起動できず、ドキュメントと実際のファイル構成が食い違っています。

調査で分かった事実は次のとおりです。

- コミット `7a2d8d94`（2022-05）で `_gencontinuous.sh` / `_gencontinuous.bat` は `script/` 配下に移されました。その後、ルートの `_gencontinuous.bat` だけが `_updatePublisher` によって HL7 から再ダウンロードされて復活しました。`.sh` のダウンロードはコメントアウトされているため、ルートには戻っていません。
- `script/_gencontinuous.sh` の中身は `./_genonce.sh -watch` です。これには 2 つの問題があります。
  - リポジトリのルート以外から実行すると失敗します。
  - Git 上のファイルモードが `100644` なので、Linux/Mac では `./_genonce.sh` を直接実行できません（Permission denied）。
- `script/_gencontinuous.*` を参照しているファイルは、リポジトリ内にありません。
- 実装中の実機確認で、`-watch` だけでは OS を問わず継続ビルドにならないことが分かりました（Windows の `_gencontinuous.bat` も同様です）。
  - IG Publisher 1.8.1（2024-12）は、`-watch` を渡すと `Watch mode (-watch) is no longer supported` で終了します。
  - 最新版の 3.0.11（2026-12）では、`-watch` だけを渡しても無視され、1 回ビルドして終了します。監視が有効になるのは、Rapido（Cascais）モードと組み合わせた `-rapido -watch` のときだけです。
  - HL7 配布の `_gencontinuous.sh` / `.bat` は、今も `-watch` だけを渡す古い内容のままです。`_updatePublisher` を実行すると、ルートの `_gencontinuous.bat` がこの内容で上書きされます。

## What Changes

- リポジトリのルートに Linux/Mac 用の継続ビルドスクリプト `_gencontinuous.sh` を追加します。
  - `_genonce.sh` に `-rapido -watch` を付けて実行します。追加の引数もそのまま渡します。
  - どのディレクトリから実行しても、リポジトリのルートでビルドします。
  - `_genonce.sh` に実行権限がなくても動くよう、`bash` 経由で呼び出します。
- Windows 用の `_gencontinuous.bat` も `-rapido -watch` を渡すように変えます。
- `script/_gencontinuous.sh` と `script/_gencontinuous.bat` を削除し、継続ビルドの入口をルートに一本化します。**BREAKING**（軽微）: `script/` 配下のスクリプトを直接呼んでいた手順は使えなくなります。リポジトリ内に参照箇所はありません。
- `_updatePublisher.sh` / `_updatePublisher.bat` を次のように変えます。
  - `_gencontinuous.sh` のダウンロード処理は、無効のまま残します。コメントは「プロジェクト独自に管理しているため上書きしない」という趣旨に改めます。
  - `_gencontinuous.bat` のダウンロード処理も無効にします。**BREAKING**（軽微）: `_gencontinuous.bat` は HL7 配布版と自動では同期されなくなります。
- `CLAUDE.md` の Build Commands 節に、継続ビルドは IG Publisher の Rapido 監視モードを使うこと、そのため最新の IG Publisher が必要なことを書き足します。

## Capabilities

### New Capabilities
- `local-build-scripts`: ルート直下のローカルビルド用スクリプト群（`_genonce.*`、`_gencontinuous.*`、`_updatePublisher.*`、`_updateTx.*`）が提供すべき起動手段と、開発者向けドキュメントとの整合性

### Modified Capabilities
<!-- 既存 spec なし -->

## Impact

- **追加**: `_gencontinuous.sh`（ルート）
- **削除**: `script/_gencontinuous.sh`、`script/_gencontinuous.bat`
- **変更**:
  - `_gencontinuous.bat`（`-rapido -watch`）
  - `_updatePublisher.sh` / `_updatePublisher.bat`（`_gencontinuous.bat` のダウンロードを無効化し、コメントを追記）
  - `CLAUDE.md`（Build Commands 節に注記）
- **前提**: 継続ビルドには、Rapido 監視モードに対応した最新の IG Publisher（3.0.11 で確認）が必要です。古い IG Publisher のままの開発者は、`_updatePublisher` で更新する必要があります。
- **影響なし**:
  - `README.md`
  - CI（`.github/workflows/*.yaml` は IG Publisher を直接起動しており、ビルドスクリプトを使っていない）
  - `docker/entrypoint.sh`（`_genonce.sh` のみ使用）
  - FSH や IG の成果物
- **対象外**:
  - `README.md` への継続ビルド手順の追記
  - `.gitattributes` による改行コードの明示
  - `_genonce.sh` の shebang（`/bin/env`）の見直し
