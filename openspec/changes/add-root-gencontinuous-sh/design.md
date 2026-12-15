# Design

## Context

変更の動機は proposal.md の Why を参照。設計に関係する現状は次のとおり。

- `_genonce.sh` は相対パス（`./input-cache/`、`-ig .`）を使う。このため、リポジトリのルートをカレントディレクトリにして実行することが前提になっている。引数は `$*`（クォートなし）で IG Publisher に渡している。
- ルートの `*.sh` は Git 上のファイルモードがすべて `100644` で、実行権限がない。ドキュメントでは `bash xxx.sh` の形で呼び出している。
- このマシンでは `core.autocrlf=true`、`core.filemode=false` に設定されている。既存の `*.sh` は index 上 LF（`i/lf`）で、作業ツリー上は CRLF になっている。`.gitattributes` は存在しない。
- HL7 の上流 `_gencontinuous.sh` は `#!/bin/bash` + `./_genonce.sh -watch` の 2 行だけで、実行権限とカレントディレクトリに依存する。
- `script/_gencontinuous.bat` とルートの `_gencontinuous.bat` は同じ blob（`ca2867a5`）である。
- `_updatePublisher.sh` / `_updatePublisher.bat` は、`*.sh` をダウンロードする処理がすでにコメントアウト（`REM`）されている。一方、`_genonce.bat` と `_gencontinuous.bat` は今も HL7 から上書きダウンロードしている。
- IG Publisher の `-watch` の扱い（実装中に確認）:
  - 1.8.1（2024-12）: `java.lang.Error: Watch mode (-watch) is no longer supported` で終了する。
  - 3.0.11（2026-12、最新）: `-watch` だけでは無視される。`-rapido`（または `-cascais`）と一緒に指定したときだけ監視モードになり、`Watching for changes (Cascais:Rapido mode)` を表示して変更を待つ。起動時には「Report issues to Grahame on Zulip」と表示される。

## Goals / Non-Goals

**Goals:**
- `bash _gencontinuous.sh` を、clone 直後の Linux/Mac/Git Bash でそのまま動かせるようにする（実行権限、改行コード、カレントディレクトリに左右されない）。
- 継続ビルドの起動処理を `_genonce.sh` に任せ、Java オプションやオンライン判定のロジックを複製しない。

**Non-Goals:**
- 既存の `_genonce.sh` / `_updateTx.sh` / `_updatePublisher.sh` について、shebang、ファイルモード、引数処理（`$*`）を見直すこと。
- `.gitattributes` を導入して改行コードをリポジトリ全体で強制すること。
- IG Publisher の `-watch` 以外の監視方法（inotify、fswatch など）を導入すること。

## Decisions

### D1: `git mv` だけのコミットでルートに戻し、内容の書き換えは次のコミットで行う
`git mv script/_gencontinuous.sh _gencontinuous.sh` だけを 1 つ目のコミットにする（類似度 100% の rename）。内容の書き換えは 2 つ目のコミットで行う。
- 理由: 2022 年の移動（`7a2d8d94`）以前の履歴とつながり、`git log --follow` で経緯を追える。同時に `script/` 側の削除も済む。
- 2 コミットに分ける理由: 元の 2 行は 2 行とも書き換わり、類似度が 0% になる。そのため、移動と書き換えを 1 コミットにまとめると、Git は rename ではなく「作成と削除」として記録し、履歴がつながらない（実装中に `git diff --cached --summary -M` で確認した）。
- 代替案: ルートに新規作成し、`script/` 側は `git rm` する。結果は同じだが、履歴が切れるので採用しない。

### D2: スクリプトの中身
```bash
#!/usr/bin/env bash
# 継続ビルド（ソース変更を監視して自動再ビルド）: Linux / Mac / Git Bash 用
# 本ファイルはプロジェクト独自管理のため、_updatePublisher では上書きしない
cd "$(dirname "$0")" || exit 1
exec bash ./_genonce.sh -rapido -watch "$@"
```
- `-rapido -watch` を選んだ理由は D8 を参照。
- `cd "$(dirname "$0")"`: カレントディレクトリへの依存をなくす（spec「カレントディレクトリに依存しない」）。`_genonce.sh` 本体は変更しない。
- `bash ./_genonce.sh`: `_genonce.sh` に実行権限（`100644`）がなくても動かすため。Issue 案 1 の `exec ./_genonce.sh -watch` と上流版は、Linux/Mac で Permission denied になるので採用しない。
- `"$@"`: 追加引数をそのまま渡す（spec「追加引数の受け渡し」）。`$*` ではなく `"$@"` にして、このスクリプトの段階で引数が分割されないようにする。
- `exec`: 中間の bash プロセスを残さない。Ctrl+C のシグナルが直接 IG Publisher 側に届く。
- shebang は `#!/usr/bin/env bash` にする。既存スクリプトの `/bin/env` は macOS に存在しないため。ドキュメント上の呼び出しは `bash _gencontinuous.sh` なので、shebang は `./_gencontinuous.sh` で直接実行するときにだけ使われる。
- 代替案（不採用）:
  - IG Publisher（java）を直接呼ぶ: `_genonce.sh` の前処理が二重管理になる。
  - シンボリックリンク: Windows で clone したときに壊れやすい。

### D3: ファイルモードを `100755` にする
`git update-index --chmod=+x _gencontinuous.sh` で、index 上の実行ビットを立てる。この環境は `core.filemode=false` なので、作業ツリーの権限では反映されない。
- 理由: `./_gencontinuous.sh` での直接実行も可能にする。害はない。
- 既存の `*.sh` は `100644` のままにする（Non-Goal）。ファイルモードがそろわない点は許容する。

### D4: 改行コードは `core.autocrlf` に任せ、index 上で確認する
このマシンは `core.autocrlf=true` なので、コミット時に LF へ正規化される。`.gitattributes` は追加しない（Non-Goal）。代わりに、コミット前に `git ls-files --eol _gencontinuous.sh` が `i/lf` を示すことを確認する手順を tasks に入れる。

### D5: `script/_gencontinuous.*` は削除する（委譲スタブは残さない）
- 理由:
  - リポジトリ内に参照がない。
  - `script/_gencontinuous.sh` は Linux/Mac では Permission denied で元々動かない。
  - `script/` は Ruby/Python のユーティリティ置き場であり、ビルドの入口を置く場所ではない。
- 代替案: `exec bash "$(dirname "$0")/../_gencontinuous.sh" "$@"` のような委譲スタブを残す。後方互換は保てるが、入口が 2 つある状態が続くので採用しない。

### D6: `_updatePublisher.*` は `_gencontinuous.bat` のダウンロードを無効にし、理由をコメントで示す
`.sh` のダウンロード処理の無効化は維持する。そのうえで、`_gencontinuous.sh` がプロジェクト独自に管理するファイルであることをコメントで明示する。
- `_gencontinuous.bat` のダウンロードも無効にする（D8）。HL7 配布版は `-watch` だけを渡すので、ダウンロードを続けると、`_updatePublisher` を実行するたびに `-rapido -watch` が消えてしまう。
  - `.sh` 側: 該当する `curl` / `cp` / `rm` の 3 行をコメントアウトする。
  - `.bat` 側: `:dl_script_3` のラベルは残し（ほかの分岐からの `goto` 先になっているため）、本体を `REM` にする。
- `_genonce.bat` のダウンロードは今回は変えない（範囲外）。
- `.sh` 側: 既存のコメント（118 行）に `_gencontinuous.sh` も対象であることを書き足す。
- `.bat` 側: `:dl_script_5` の直前に同じ趣旨の `REM` コメントを足す。`_updatePublisher.bat` は ASCII だけで書かれているので、cmd.exe の文字コード（cp932 と UTF-8）の食い違いによる誤動作を避けるため、コメントは英語で書く。
- ロジックには手を加えない。

### D7: `CLAUDE.md` は Build Commands 節に注記を足すだけにし、`README.md` は変更しない
`CLAUDE.md` のコマンド行（`bash _gencontinuous.sh` / `_gencontinuous.bat`）は変えない。その代わり、継続ビルドが Rapido 監視モードを使うこと、最新の IG Publisher が必要で `_updatePublisher` で更新できることを、コメント行で書き足す（D8）。`README.md` は継続ビルドに触れていないので、今回の不整合とは関係がない（追記は別 Issue で扱う）。

### D8: 継続ビルドは IG Publisher の Rapido 監視モード（`-rapido -watch`）を使う
実装中の実機確認で、`-watch` だけでは、古い IG Publisher ではエラーになり、最新版では無視されることが分かった（Context を参照）。そこで `_gencontinuous.sh` と `_gencontinuous.bat` の両方で `-rapido -watch` を渡す。
- 理由: 最新の IG Publisher で継続ビルド（監視して自動再ビルド）を実現する方法は、これしかない。Rapido は差分ビルドなので、2 回目以降のビルドも速くなる。
- 代替案（不採用）:
  - 継続ビルドを廃止し、スクリプトと `CLAUDE.md` の記載を削除する: Linux/Mac で継続ビルドを使えるようにしたいという方針に反する。
  - `-watch` だけのまま残す: どの版の IG Publisher でも継続ビルドにならない。
  - 独自に監視ループを書く（ファイル変更を検知して `_genonce.sh` を実行し直す）: Non-Goal。毎回フルビルドになり遅い。

## Risks / Trade-offs

- [Windows で `core.autocrlf=false` の開発者が編集すると、CRLF のままコミットされ、Linux/Mac で `$'\r'` エラーになる] → 今回はコミット前の `git ls-files --eol` 確認で防ぐ。恒久対策（`.gitattributes` で `*.sh text eol=lf`）は別 Issue として提案する。
- [`script/_gencontinuous.*` を手元の手順やエディタ設定で直接呼んでいる開発者がいる] → リポジトリ内には参照がない。PR 説明に「ルートの `_gencontinuous.sh` / `.bat` を使う」旨の移行案内を書く。
- [`_genonce.sh` が `$*` で IG Publisher に渡すため、空白を含む引数は分割される] → 既存の挙動であり、今回の範囲外とする。`_gencontinuous.sh` 側は `"$@"` にして、この挙動を悪化させない。
- [`-watch` の実機確認にはフルビルドが必要で、時間とメモリを使う] → 引数とカレントディレクトリの確認は、java をスタブに置き換えた軽量テストで行う。実機での起動確認は、監視開始を確かめたら中断してよい。
- [Rapido モードは HL7 側でまだ試験的な扱いである（起動時に「Report issues to Grahame on Zulip」と表示される）] → 継続ビルドは開発者の手元での利便機能にとどめ、CI と単発ビルド（`_genonce.*`）では使わない。不具合が出たら単発ビルドで代替できる。
- [古い IG Publisher（1.8.x など）のままの開発者が継続ビルドを実行すると、`-rapido` を解釈できないか `-watch` でエラーになる] → `CLAUDE.md` に、最新の IG Publisher が必要なことと `_updatePublisher` での更新方法を書く。
- [`_gencontinuous.bat` が HL7 配布版と自動で同期されなくなる] → HL7 配布版は `-watch` だけの古い内容なので、同期しないほうが正しい。今後 HL7 側で継続ビルドの方法が変わったら、手動で追従する。
- [検証で使う最新の `publisher.jar` は、開発者の `input-cache/publisher.jar`（Git 管理外）とは別物である] → 確認の間だけ一時的に入れ替え、終わったら元の jar に戻す（チェックサムで確認する）。
- [IG Publisher 3.x はパッケージキャッシュの形式が新しい（`FilesystemPackageCacheManager` の `CACHE_VERSION = "4"`）。`~/.fhir/packages/packages.ini` のバージョンが一致しないと、キャッシュの中身をすべて消してから作り直す。1.8.x から最新に更新すると、`_updateTx` で入れた `jpfhir-terminology` なども一度消える（実装中の検証で実際に起きた）] → 検証では `-package-cache-folder` で別のフォルダを指定し、開発者のキャッシュに触れないようにする。IG Publisher を更新した後は `_updateTx` を再実行する必要がある。

## Migration Plan

1. ブランチ `fix/issue-978-gencontinuous-sh` を develop から作成する（直近の Issue 対応 PR の命名に合わせる）。
2. 次の 2 コミットに分けて実施し、develop 向けに PR を作成する。PR 本文で `Closes #978` とし、`script/` 配下を削除したことを明記する。
   - 1 つ目: `git mv script/_gencontinuous.sh _gencontinuous.sh` のみ（D1）
   - 2 つ目: D2〜D6 の残り（中身の書き換え、実行ビット、`script/_gencontinuous.bat` の削除、`_updatePublisher.*` のコメント）
   - 3 つ目: D8 の Rapido 監視モードへの切り替え（`_gencontinuous.sh` / `.bat`、`_updatePublisher.*` での `_gencontinuous.bat` ダウンロードの無効化、`CLAUDE.md` の注記）
3. ロールバック: 3 つのコミットを revert すれば元に戻る。IG の成果物と CI には影響しない。
