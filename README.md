# HR0101/homebrew-tap

[AttendanceSystem](https://github.com/HR0101/AttendanceSystem)，[QuickMemo](https://github.com/HR0101/QuickMemo)，[wt-gc](https://github.com/HR0101/wt-gc) を Homebrew で導入するための tap です．

## インストール

```sh
brew install HR0101/tap/attendance
brew install --cask HR0101/tap/quickmemo
brew install HR0101/tap/wt-gc
```

`attendance` では，仮想環境・Python 依存ライブラリ・Playwright（Chromium）・`att` コマンドがまとめて導入されます．設定ファイル・予定・ログは既定で `~/AttendanceSystem`（環境変数 `ATTENDANCE_HOME` で変更可能）に保存されます．

`quickmemo` は Apple の公証を受けていないため，インストールと更新のたびに，表示される `xattr` コマンドで実行を許可する必要があります．

`wt-gc` は手元でソースからビルドするため，Swift 6 を含む Xcode か Command Line Tools が必要です．PR の確認に使う `gh` も一緒に導入されます．

## アップデート

```sh
brew update
brew upgrade attendance
brew upgrade --cask quickmemo
brew upgrade wt-gc
```

## 収録 Formula

| Formula | 説明 |
| --- | --- |
| `attendance` | 大学の出席確認・登録を行う macOS 向け CLI/TUI |
| `wt-gc` | PR が終わった `git worktree` を，安全を確かめてから片付ける macOS 向け CLI |

## 収録 Cask

| Cask | 説明 |
| --- | --- |
| `quickmemo` | AI CLI の作業向けに，ターミナルのタブごとにメモを表示する macOS アプリ |

## メンテナンス

`Formula/attendance.rb` は AttendanceSystem のリリースワークフロー（`.github/workflows/release.yml`）が生成するファイルです．手動で編集せず，新しいタグのリリースに添付された `attendance.rb` で置き換えてください．

`Casks/quickmemo.rb` も同様に，QuickMemo のリリースに添付された `quickmemo.rb` で置き換えてください．

`Formula/wt-gc.rb` は手動で更新します．wt-gc に新しいタグを付けた後，`url` のタグ名と `sha256` を書き換えてください．値は `curl -sL <url> | shasum -a 256` で求められます．
