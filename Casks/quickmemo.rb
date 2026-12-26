cask "quickmemo" do
  version "0.4.0"
  sha256 "0d9262fa3b184afd26756031a6e50f0a5e310e5bdd91fbbea352a8ab28926f35"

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

  zap trash: "~/Library/Preferences/io.github.hr0101.quickmemo.plist"

  caveats <<~EOS
    QuickMemo is ad-hoc signed and not notarized by Apple, so macOS blocks it
    until you allow it. After checking that you trust this release, run:
      xattr -dr com.apple.quarantine "#{appdir}/QuickMemo.app" "#{staged_path}"
    This is needed again after every upgrade.

    Memos are kept in memory only. Upgrading or uninstalling quits QuickMemo
    and discards them, so export anything you need first (memo --export).
  EOS
end
