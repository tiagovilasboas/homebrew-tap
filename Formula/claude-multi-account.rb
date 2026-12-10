class ClaudeMultiAccount < Formula
  desc "Run multiple Claude accounts side by side on Mac, each with its own Dock icon"
  homepage "https://github.com/tiagovilasboas/claude-multi-account"
  url "https://github.com/tiagovilasboas/claude-multi-account/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "fe106abeb87e78c9c9065ba0958e5e9c9ecbd71bb92db29f40a4532611c47c44"
  license "MIT"
  head "https://github.com/tiagovilasboas/claude-multi-account.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Unofficial; not affiliated with Anthropic.
      Create an account, then sign in once in its own window:
        cma add work --color graphite
        cma open work
      Claude Code aliases (claude-<name>): add to ~/.zshrc
        eval "$(cma shell-init)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cma --version")
    assert_match "No accounts yet", shell_output("HOME=#{testpath} #{bin}/cma list")
  end
end
