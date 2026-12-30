# typed: false
# frozen_string_literal: true

class WtGc < Formula
  desc "Safely clean up git worktrees whose pull requests are merged or closed"
  homepage "https://github.com/HR0101/wt-gc"
  url "https://github.com/HR0101/wt-gc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "aa4fb37a3861fc297736eaa14529fe83861097059debc15d0860c001aec9ae79"
  license "MIT"
  head "https://github.com/HR0101/wt-gc.git", branch: "main"

  depends_on "gh"
  depends_on macos: :sonoma

  uses_from_macos "swift" => :build, since: :sequoia # Swift 6

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/wt-gc"
  end

  def caveats
    <<~EOS
      リポジトリを置いている場所が ~/Projects でない場合は，指定してください:
        export WT_GC_ROOT="$HOME/src"

      最初は，何も変更しない次のコマンドで一覧を確かめてください:
        wt-gc status --dry-run
        wt-gc prune

      wt-gc prune --apply は，worktree を実際に削除します．
    EOS
  end

  test do
    ENV["DEVFLOW_STATE_DIR"] = (testpath/"state").to_s
    system "git", "init", "-b", "main", testpath/"src/demo"
    output = shell_output("#{bin}/wt-gc status --no-gh --root #{testpath}/src")
    assert_match(/^demo\s+main\s.*\skeep$/, output)
    assert_equal 0600, (testpath/"state/worktrees.json").stat.mode & 0777
    assert_match "export DEVFLOW_PORT=", shell_output("#{bin}/wt-gc env --path #{testpath}/src/demo")
  end
end
