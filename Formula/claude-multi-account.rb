class ClaudeMultiAccount < Formula
  desc "Run multiple Claude accounts side by side on Mac, each with its own Dock icon"
  homepage "https://github.com/tiagovilasboas/claude-multi-account"
  url "https://github.com/tiagovilasboas/claude-multi-account/archive/refs/tags/v0.1.12.tar.gz"
  sha256 "17f17e1e6a9b4959128c431ecbde6600d7c47eb018199d543daeb4434986bd1c"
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
