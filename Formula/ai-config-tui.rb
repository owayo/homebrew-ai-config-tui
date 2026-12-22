class AiConfigTui < Formula
  desc "Terminal editor for Claude Code and Codex configuration profiles"
  homepage "https://github.com/owayo/ai-config-tui"
  url "https://github.com/owayo/ai-config-tui/releases/download/v26.12.101/ai-config-tui-26.12.101-aarch64-apple-darwin.tar.gz"
  sha256 "b321353117d62f277291deacdc459d5a5422d688af71f417c5cf343d92a0bfc1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ai-config-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-config-tui --version")
  end
end
