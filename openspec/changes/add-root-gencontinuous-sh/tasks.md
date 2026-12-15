# Tasks

## 1. ブランチ準備

- [x] 1.1 develop を最新化し、作業ブランチ `fix/issue-978-gencontinuous-sh` を作成する（確認: `git branch --show-current` がこのブランチ名を返す）

## 2. ルートに継続ビルドスクリプトを置く（design D1〜D3）

- [x] 2.1 `git mv script/_gencontinuous.sh _gencontinuous.sh` でルートへ移す（確認: `git status` に `renamed: script/_gencontinuous.sh -> _gencontinuous.sh` と出る）
- [x] 2.2 `_gencontinuous.sh` の中身を design D2 のとおりに書き換える。内容は shebang `#!/usr/bin/env bash`、コメント、`cd "$(dirname "$0")" || exit 1`、`exec bash ./_genonce.sh -watch "$@"`（確認: `bash -n _gencontinuous.sh` が構文エラーなしで終わる）
- [x] 2.3 `git update-index --chmod=+x _gencontinuous.sh` で実行ビットを立てる（確認: `git ls-files -s _gencontinuous.sh` が `100755` を示す）
- [x] 2.4 java のスタブで引数の受け渡しを確認する。スタブはスクラッチディレクトリに置き、`pwd` と受け取った引数を表示するだけの `java` とする。`PATH="<stub>:$PATH" bash _gencontinuous.sh extra-arg` をルートで実行する（確認: カレントディレクトリがルートで、引数に `-ig . ` に続いて `-watch extra-arg` が含まれる）
- [x] 2.5 同じスタブで、カレントディレクトリに依存しないことを確認する。`cd input && PATH="<stub>:$PATH" bash ../_gencontinuous.sh` を実行する（確認: 表示されるカレントディレクトリがリポジトリのルートで、`IG Publisher NOT FOUND` が出ない）

## 3. `script/` 配下の重複を削除する（design D5）

- [x] 3.1 `git rm script/_gencontinuous.bat` で重複していた bat を削除する（確認: `git ls-files | grep _gencontinuous` の出力がルートの `_gencontinuous.sh` と `_gencontinuous.bat` の 2 行だけになる）
- [x] 3.2 削除したパスへの参照が残っていないことを確かめる（確認: `git grep -n "script/_gencontinuous"` と `git grep -n "script\\\\_gencontinuous"` が何もヒットしない）

## 4. `_updatePublisher.*` のコメントを更新する（design D6）

- [x] 4.1 `_updatePublisher.sh` 118 行目のコメントに、`_genonce.sh` / `_gencontinuous.sh` / `_updatePublisher.sh` はプロジェクト独自に管理しているため上書きしない、という趣旨を書き足す（確認: `bash -n _updatePublisher.sh` が通り、`git diff _updatePublisher.sh` の差分がコメント行だけである）
- [x] 4.2 `_updatePublisher.bat` の `:dl_script_5` の直前に、同じ趣旨の `REM` コメントを追加する（確認: `git diff _updatePublisher.bat` の差分が `REM` 行の追加だけである）
- [x] 4.3 `.sh` のダウンロード処理が無効のままであることを確かめる（確認: `grep -n "gencont_sh_url\|gen_sh_url\|update_sh_url" _updatePublisher.sh _updatePublisher.bat` でヒットした行が、変数定義の行と `#` / `REM` で始まる行だけである）

## 5. 統合確認とコミット

- [x] 5.1 `CLAUDE.md` に載っているビルドスクリプトがすべて存在することを確かめる（確認: `grep -oE '_[A-Za-z]+\.(sh|bat)' CLAUDE.md | sort -u | xargs ls` がエラーなしで 8 ファイルを列挙する）
- [x] 5.2 Windows 用の `_gencontinuous.bat` を変更していないことを確かめる（確認: `git diff develop -- _gencontinuous.bat` が空である）
- [x] 5.3 変更をステージし、index 上の改行コードを確かめる（確認: `git ls-files --eol _gencontinuous.sh` が `i/lf` を示す）
- [x] 5.4 design D1 のとおり 2 コミットに分けてコミットする。1 つ目は `git mv` のみ、2 つ目は残りの変更で、メッセージに `Closes #978` を含める（確認: 次の 3 点がすべて成り立つ）
  - `git show --summary HEAD~1` が `rename script/_gencontinuous.sh => _gencontinuous.sh (100%)` だけを示す
  - `git show --stat --summary HEAD` に `mode change 100644 => 100755 _gencontinuous.sh`、`delete mode 100644 script/_gencontinuous.bat`、`_updatePublisher.sh` と `_updatePublisher.bat` の変更が含まれる
  - `git log --follow --oneline _gencontinuous.sh` に 2022 年の移動コミット `7a2d8d94` が表示される
- [x] 5.5 Linux 環境（WSL または Docker の `ubuntu` イメージ）で、ローカルのコミットを `core.autocrlf` を設定せずに clone し、スタブの java で `bash _gencontinuous.sh` と `./_gencontinuous.sh` を実行する（確認: `Permission denied` も `$'\r': command not found` も出ず、スタブに `-watch` が渡る）
## 6. Rapido 監視モードへの切り替え（design D6〜D8、実装中の発見による追加）

- [x] 6.1 `_gencontinuous.sh` の `-watch` を `-rapido -watch` に変える（確認: `bash -n _gencontinuous.sh` が通る。スタブの java で、ルートからの `bash _gencontinuous.sh extra-arg` と `cd input && bash ../_gencontinuous.sh` の両方で、カレントディレクトリがルートになり、引数に `-ig . -rapido -watch` が含まれる）
- [x] 6.2 `_gencontinuous.bat` を `CALL ./_genonce.bat -rapido -watch` に変え、プロジェクト独自管理である旨の `REM` コメント（ASCII）を足す（確認: スタブの `java.cmd` を PATH の先頭に置いて `cmd //c _gencontinuous.bat` を実行し、引数に `-ig . -rapido -watch` が含まれる）
- [x] 6.3 `_updatePublisher.sh` の `_gencontinuous.bat` ダウンロード（`curl` / `cp` / `rm` の 3 行）をコメントアウトし、理由をコメントで書く（確認: `bash -n _updatePublisher.sh` が通る。`grep -n "gencont_bat_url\|_gencontinuous.new" _updatePublisher.sh` でヒットした行が、変数定義の行と `#` で始まる行だけである）
- [x] 6.4 `_updatePublisher.bat` の `:dl_script_3` は、ラベルを残して本体を `REM` にし、理由を `REM`（ASCII）で書く（確認: `grep -n "gencont_bat_url\|_gencontinuous.new" _updatePublisher.bat` でヒットした行が、`SET` の行と `REM` で始まる行だけである。`:dl_script_3` のラベルが残っている）
- [x] 6.5 `CLAUDE.md` の Build Commands 節に、継続ビルドは Rapido 監視モード（`-rapido -watch`）を使うこと、最新の IG Publisher が必要で `_updatePublisher` で更新できることを、コメント行で書き足す（確認: 5.1 のコマンドが引き続き 8 ファイルを列挙する。`grep -n "rapido" CLAUDE.md` が Build Commands 節の注記にヒットする）
- [x] 6.6 3 つ目のコミットを作る（確認: 次の 2 点が成り立つ）
  - `git show --stat HEAD` に `_gencontinuous.sh`、`_gencontinuous.bat`、`_updatePublisher.sh`、`_updatePublisher.bat`、`CLAUDE.md` が含まれる
  - `git ls-files --eol _gencontinuous.sh` が `i/lf` を示す
- [x] 6.7 WSL で 5.5 と同じ確認をもう一度行う（確認: `Permission denied` も `$'\r'` も出ず、スタブに `-rapido -watch` が渡る）
- [x] 6.8 最新の IG Publisher で実機確認する。最新の `publisher.jar` をスクラッチディレクトリにダウンロードし、今の `input-cache/publisher.jar` を退避してから入れ替える。Git Bash で `bash _gencontinuous.sh` を実行し、初回ビルドの後に `Watching for changes (Cascais:Rapido mode)` が出て変更待ちに入ったら止める。最後に退避した jar を戻す（確認: 監視のメッセージが出て、プロセスが終了せずに待機する。戻した jar のチェックサムが退避前と一致する）
- [x] 6.9 `CLAUDE.md` の継続ビルドの注記に、IG Publisher を更新するとパッケージキャッシュ（`~/.fhir/packages`）が消えることがあるので、そのあと `_updateTx` を再実行する、という一文を書き足し、4 つ目のコミットにする（確認: `grep -n "_updateTx" CLAUDE.md` が Build Commands 節の注記にヒットする。5.1 のコマンドが引き続き 8 ファイルを列挙する。`git show --stat HEAD` が `CLAUDE.md` だけを含む）

## 7. PR

- [ ] 7.1 ブランチを push し、develop 向けの PR を作成する。PR 本文には次の 4 点を書く（確認: PR が作成され、CI（develop.yaml のビルド）が成功する）
  - `Closes #978`
  - `script/_gencontinuous.*` を削除し、今後はルートのスクリプトを使うという移行案内
  - 継続ビルドを Rapido 監視モードに切り替えた理由と、最新の IG Publisher が必要なこと
  - 動作確認の結果

## Workflow follow-up

- PR が develop にマージされたら、この change を archive し、`openspec/specs/local-build-scripts/spec.md` が生成されたことを確認する。
- 別 Issue の候補: `.gitattributes` に `*.sh text eol=lf` を追加すること。既存の `*.sh` の shebang（`/bin/env`）とファイルモードを統一すること。`README.md` に継続ビルドの手順を追記すること。
