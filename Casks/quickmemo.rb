cask "quickmemo" do
  version "0.11.0"
  sha256 "075fe876bb9a6936b6ab5857b809a150b3897b7cf85eebf2e12c20f0088a26ca"

  url "https://github.com/HR0101/QuickMemo/releases/download/v#{version}/QuickMemo-v#{version}-macos-universal.zip"
  name "QuickMemo"
  desc "Per-tab floating scratchpad for AI CLI workflows"
  homepage "https://github.com/HR0101/QuickMemo"

  depends_on macos: :ventura

  app "QuickMemo-v#{version}-macos-universal/QuickMemo.app"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo", target: "memo"
  binary "QuickMemo-v#{version}-macos-universal/bin/quick-memo", target: "m"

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
