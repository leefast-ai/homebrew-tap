class LeefastCrawl < Formula
  desc "Pure Go zero-dependency CLI and local MCP server for HTML-to-Markdown and llms.txt"
  homepage "https://github.com/leefast-ai/leefast-crawl"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leefast-ai/leefast-crawl/releases/download/v0.1.0/leefast-crawl-darwin-arm64", using: :nounzip
      sha256 "b251c8d0f2aecd03d94b9605b0a1658bbfb2865d1f233d79eaf741e85b37665a"
    end

    on_intel do
      url "https://github.com/leefast-ai/leefast-crawl/releases/download/v0.1.0/leefast-crawl-darwin-amd64", using: :nounzip
      sha256 "c35c393eb9293d56866d3136fea42aab2d016fc2e25590f5dfb1eecbfe6bd51d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leefast-ai/leefast-crawl/releases/download/v0.1.0/leefast-crawl-linux-arm64", using: :nounzip
      sha256 "eb92bc17648e69dd642b017e3e751004069b9bedc53cf3b8944530c1cb37e71a"
    end

    on_intel do
      url "https://github.com/leefast-ai/leefast-crawl/releases/download/v0.1.0/leefast-crawl-linux-amd64", using: :nounzip
      sha256 "732fdf7ad8c7851befe9953b14e86083f63fabd2f0237c27759b8738a8891889"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-crawl-#{os}-#{arch}" => "leefast-crawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-crawl --version")
  end
end