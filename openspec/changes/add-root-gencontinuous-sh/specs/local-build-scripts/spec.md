# Spec Delta

## Purpose

開発者が手元で IG をビルドするためのスクリプト群（単発ビルド、継続ビルド、IG Publisher 更新、用語パッケージ更新）を定める。あわせて、各 OS で決まった起動方法が提供され、開発者向けドキュメントの記載と実際のファイル構成が一致していることを保証する。

## ADDED Requirements

### Requirement: Linux/Mac 用継続ビルドスクリプトの提供
リポジトリのルートには `_gencontinuous.sh` が存在しなければならない（SHALL）。`bash _gencontinuous.sh` で実行すると、単発ビルドスクリプト `_genonce.sh` に `-rapido -watch` オプションを付けて起動し、IG Publisher を Rapido 監視モードで動かさなければならない（SHALL）。

#### Scenario: リポジトリのルートから継続ビルドを起動する
- **GIVEN** Rapido 監視モードに対応した IG Publisher（`input-cache/publisher.jar` または親フォルダの `publisher.jar`）が配置されている
- **WHEN** 開発者が Linux/Mac/Git Bash 上でリポジトリのルートから `bash _gencontinuous.sh` を実行する
- **THEN** `_genonce.sh` と同じ前処理（オンライン判定、Java オプションの設定）を経て、IG Publisher が `-ig . -rapido -watch` 付きで起動する
- **AND** 初回ビルドの完了後も、IG Publisher は終了せずにソースの変更を監視し続ける

#### Scenario: _genonce.sh に実行権限がない
- **GIVEN** `_genonce.sh` の Git 上のファイルモードが `100644`（実行権限なし）のまま clone されている
- **WHEN** 開発者が `bash _gencontinuous.sh` を実行する
- **THEN** Permission denied で失敗せず、継続ビルドが起動する

### Requirement: 継続ビルドはカレントディレクトリに依存しない
`_gencontinuous.sh` は、どのディレクトリから実行されても、スクリプト自身が置かれたリポジトリのルートを対象にビルドしなければならない（SHALL）。

#### Scenario: サブディレクトリから実行する
- **WHEN** 開発者が `input/` などのサブディレクトリから `bash ../_gencontinuous.sh` を実行する
- **THEN** リポジトリのルートを対象に IG Publisher が監視モードで起動し、`input-cache/publisher.jar` が見つからないことによる中断は起きない

### Requirement: 継続ビルドへの追加引数の受け渡し
`_gencontinuous.sh` に渡された追加の引数は、`-rapido -watch` に加えて、そのまま `_genonce.sh`（つまり IG Publisher）に渡されなければならない（SHALL）。

#### Scenario: 追加引数を付けて実行する
- **WHEN** 開発者が `bash _gencontinuous.sh <追加引数>` を実行する
- **THEN** IG Publisher は `-rapido -watch` と `<追加引数>` の両方を受け取って起動する

### Requirement: Windows 用継続ビルドスクリプトの提供
リポジトリのルートには `_gencontinuous.bat` が存在しなければならない（SHALL）。実行すると `_genonce.bat` に `-rapido -watch` を付けて起動しなければならない（SHALL）。

#### Scenario: Windows で継続ビルドを起動する
- **WHEN** 開発者が Windows のリポジトリのルートで `_gencontinuous.bat` を実行する
- **THEN** `_genonce.bat -rapido -watch` が実行され、IG Publisher が Rapido 監視モードで起動する

### Requirement: 継続ビルドスクリプトの配置の一本化
継続ビルドスクリプト（`_gencontinuous.sh` / `_gencontinuous.bat`）は、リポジトリのルートにだけ置かなければならない（SHALL）。`script/` などの他のディレクトリに同名の複製を置いてはならない（MUST NOT）。

#### Scenario: 継続ビルドスクリプトの所在を確認する
- **WHEN** リポジトリ内で `_gencontinuous.*` という名前のファイルを検索する
- **THEN** 見つかるのはルート直下の `_gencontinuous.sh` と `_gencontinuous.bat` の 2 ファイルだけである

### Requirement: シェルスクリプトは Linux/Mac で clone 直後に実行できる
ルート直下のビルド用シェルスクリプト（`*.sh`）は、LF 改行でリポジトリに保存しなければならない（SHALL）。Linux/Mac で clone した直後に、改行コードを変換しなくても `bash` で実行できなければならない（SHALL）。

#### Scenario: Linux で clone 直後に実行する
- **GIVEN** `core.autocrlf` を設定していない Linux 環境でリポジトリを clone した
- **WHEN** `bash _gencontinuous.sh` を実行する
- **THEN** `$'\r': command not found` のような改行コード起因のエラーは発生しない

### Requirement: IG Publisher 更新処理はプロジェクト管理のスクリプトを上書きしない
`_updatePublisher.sh` と `_updatePublisher.bat` は、プロジェクトが独自に管理しているスクリプト（`_genonce.sh`、`_gencontinuous.sh`、`_gencontinuous.bat`、`_updatePublisher.sh`）を HL7 配布版で上書きしてはならない（MUST NOT）。

#### Scenario: IG Publisher を更新した後の継続ビルドスクリプトを確認する
- **GIVEN** ルートにプロジェクト管理の `_gencontinuous.sh` と `_gencontinuous.bat` がある
- **WHEN** 開発者が `bash _updatePublisher.sh` または `_updatePublisher.bat` を実行する
- **THEN** 実行後の `_gencontinuous.sh` と `_gencontinuous.bat` の内容は実行前と変わらない

### Requirement: 開発者向けドキュメントに記載されたビルドコマンドが実在する
`CLAUDE.md` の Initial Setup 節と Build Commands 節に載っているスクリプトは、すべて記載どおりのパスに存在しなければならない（SHALL）。

#### Scenario: CLAUDE.md のビルドコマンドを照合する
- **WHEN** `CLAUDE.md` の Initial Setup 節と Build Commands 節から `_*.sh` / `_*.bat` のファイル名を抜き出し、リポジトリのルートで存在を確認する
- **THEN** 抜き出したファイル（`_updateTx.*`、`_updatePublisher.*`、`_genonce.*`、`_gencontinuous.*`）がすべて存在する

### Requirement: 継続ビルドの前提条件をドキュメントに明記する
`CLAUDE.md` の Build Commands 節は、継続ビルドが IG Publisher の Rapido 監視モード（`-rapido -watch`）を使うこと、そのため最新の IG Publisher が必要であること、更新後に `_updateTx` を再実行する必要があることを明記しなければならない（SHALL）。

#### Scenario: 古い IG Publisher を使っている開発者が継続ビルドの説明を読む
- **WHEN** 開発者が `CLAUDE.md` の Build Commands 節で継続ビルドの説明を読む
- **THEN** Rapido 監視モードを使うこと、最新の IG Publisher が必要なこと、`_updatePublisher` で更新できることが分かる
- **AND** IG Publisher を更新するとパッケージキャッシュが消えることがあり、そのあと `_updateTx` を再実行する必要があることが分かる
