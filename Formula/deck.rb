class Deck < Formula
  desc "Cross-agent local control plane for skills, MCP servers, and context budgets"
  homepage "https://deck.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-darwin-arm64", using: :nounzip
      sha256 "fa1292982a6acc33f0064b50410139c9b263075469dd43474b61834d3e95ab9f"
    end

    on_intel do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-darwin-amd64", using: :nounzip
      sha256 "5436adf9f35b4d50cbd0e5916c2398aa6f4685675532994f57d676f653ae4da4"
    end
  end

  on_linux do
    on_arm do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-linux-arm64", using: :nounzip
      sha256 "85fbb22d26a0970cb4c9e60cfc0749fe852df049d244ad13551cd8955f706356"
    end

    on_intel do
      url "https://deck.leefast.com/api/v1/cli/downloads/deck-linux-amd64", using: :nounzip
      sha256 "9dfd17f8a9d0228b7811709d9afad4e29cd573886d194d59873ffa7518fc9270"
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
