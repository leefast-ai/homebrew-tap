class Deck < Formula
  desc "Cross-agent local control plane for skills, MCP servers, and context budgets"
  homepage "https://deck.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-darwin-arm64", using: :nounzip
      sha256 "f78448a54ff86e61524c3ca908b8f9ffc1d89eb80a19b6b988e5e5b8700c32ec"
    end

    on_intel do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-darwin-amd64", using: :nounzip
      sha256 "357c27d9a0ec3bf3a254a20f3921fdffd4f03cd061e66a5d15e4150c27c8127e"
    end
  end

  on_linux do
    on_arm do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-linux-arm64", using: :nounzip
      sha256 "527c90591a41ff1069308f5bebec0c422d384f695cbc194bcba97db95674ac12"
    end

    on_intel do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-linux-amd64", using: :nounzip
      sha256 "97b86f9f113fd50e9276cb2f322a7be5df0e9edc143298ee24ff71a08af75ef0"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "deck-#{os}-#{arch}" => "deck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deck --version")
  end
end
