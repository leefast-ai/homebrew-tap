class Parse < Formula
  desc "Layout-aware PDF and document parser CLI for LLM-ready Markdown and JSON"
  homepage "https://parse.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://parse.leefast.com/downloads/parse-darwin-arm64", using: :nounzip
      sha256 "853a715fbea71ce773eb8632b62cfdd891b49b48bbf41a9e6b38bc19b1e378f9"
    end

    on_intel do
      url "https://parse.leefast.com/downloads/parse-darwin-amd64", using: :nounzip
      sha256 "223559d89f7761c5fbab5b60586a754374c05787bc780cd13e156e9bc7d87668"
    end
  end

  on_linux do
    on_arm do
      url "https://parse.leefast.com/downloads/parse-linux-arm64", using: :nounzip
      sha256 "eaf1f86fba7adafe6833940018cf07db7502e4d072ed7865f2d5b7682b6fa205"
    end

    on_intel do
      url "https://parse.leefast.com/downloads/parse-linux-amd64", using: :nounzip
      sha256 "067213243f54cd9294b60cb0509ccc34f915a2b00419f7a0e49b4ff81fbfa319"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "parse-#{os}-#{arch}" => "parse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parse --version")
  end
end
