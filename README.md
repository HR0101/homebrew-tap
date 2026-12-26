# HR0101/homebrew-tap

[AttendanceSystem](https://github.com/HR0101/AttendanceSystem) と [QuickMemo](https://github.com/HR0101/QuickMemo) を Homebrew で導入するための tap です．

## インストール

```sh
brew install HR0101/tap/attendance
brew install --cask HR0101/tap/quickmemo
```

`attendance` では，仮想環境・Python 依存ライブラリ・Playwright（Chromium）・`att` コマンドがまとめて導入されます．設定ファイル・予定・ログは既定で `~/AttendanceSystem`（環境変数 `ATTENDANCE_HOME` で変更可能）に保存されます．

`quickmemo` は Apple の公証を受けていないため，インストールと更新のたびに，表示される `xattr` コマンドで実行を許可する必要があります．

## アップデート

```sh
brew update
brew upgrade attendance
brew upgrade --cask quickmemo
```

## 収録 Formula

| Formula | 説明 |
| --- | --- |
| `attendance` | 大学の出席確認・登録を行う macOS 向け CLI/TUI |

## 収録 Cask

| Cask | 説明 |
| --- | --- |
| `quickmemo` | AI CLI の作業向けに，ターミナルのタブごとにメモを表示する macOS アプリ |

## メンテナンス

`Formula/attendance.rb` は AttendanceSystem のリリースワークフロー（`.github/workflows/release.yml`）が生成するファイルです．手動で編集せず，新しいタグのリリースに添付された `attendance.rb` で置き換えてください．

`Casks/quickmemo.rb` も同様に，QuickMemo のリリースに添付された `quickmemo.rb` で置き換えてください．
