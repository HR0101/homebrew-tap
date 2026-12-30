cask "quickmemo" do
  version "0.13.1"
  sha256 "e93f93637e897e26e7912b38837b32f4db2a7f62c007f2a5cca5bd50f1670bcd"

  url "https://github.com/HR0101/QuickMemo/releases/download/v#{version}/QuickMemo-v#{version}-macos-universal.zip"
  name "QuickMemo"
  desc "Per-tab floating scratchpad for AI CLI workflows"
  homepage "https://github.com/HR0101/QuickMemo"

  depends_on macos: :ventura

  app "QuickMemo-v#{version}-macos-universal/QuickMemo.app"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo", target: "memo"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo", target: "m"
  bash_completion "QuickMemo-v#{version}-macos-universal/completions/quick-memo.bash"
  fish_completion "QuickMemo-v#{version}-macos-universal/completions/quick-memo.fish"
  fish_completion "QuickMemo-v#{version}-macos-universal/completions/quick-memo.fish", target: "memo"
  fish_completion "QuickMemo-v#{version}-macos-universal/completions/quick-memo.fish", target: "m"
  zsh_completion "QuickMemo-v#{version}-macos-universal/completions/_quick-memo"

  uninstall quit: "io.github.hr0101.quickmemo"

  zap trash: [
    "~/Library/Application Support/QuickMemo",
    "~/Library/Preferences/io.github.hr0101.quickmemo.plist",
  ]

  caveats <<~EOS
    QuickMemo is ad-hoc signed and not notarized by Apple, so macOS blocks it
    until you allow it. After checking that you trust this release, run:
      xattr -dr com.apple.quarantine "#{appdir}/QuickMemo.app" "#{staged_path}"
    This is needed again after every upgrade.

    Upgrading or uninstalling quits QuickMemo. Unless you turned on saving,
    this discards all memos, so export anything you need first (memo --export).
  EOS
end
