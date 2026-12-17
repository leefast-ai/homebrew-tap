class LeefastPost < Formula
  desc "Pure-Go multi-platform social media publisher, local scheduler daemon, and MCP server"
  homepage "https://github.com/leefast-ai/leefast-post"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leefast-ai/leefast-post/releases/download/v0.1.0/leefast-post-darwin-arm64", using: :nounzip
      sha256 "5cf314253fd9837200779302fdaf0278de3061e078a2e61f3242e8a5d1a1d7ec"
    end

    on_intel do
      url "https://github.com/leefast-ai/leefast-post/releases/download/v0.1.0/leefast-post-darwin-amd64", using: :nounzip
      sha256 "329b44ab834b9689a918117b7a0e4d41eb9910a35bfaa892da836b57cbec7c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leefast-ai/leefast-post/releases/download/v0.1.0/leefast-post-linux-arm64", using: :nounzip
      sha256 "388531460324ed364a1de19b4727c77658519a43c32d5a296c00db1062a210d8"
    end

    on_intel do
      url "https://github.com/leefast-ai/leefast-post/releases/download/v0.1.0/leefast-post-linux-amd64", using: :nounzip
      sha256 "cd77faaa12ffa49eaa53d6e8787b009038aa4d49ece7bba8888af4d0e8486b77"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-post-#{os}-#{arch}" => "leefast-post"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-post --version")
  end
end