class Vela < Formula
  desc "CLI and local MCP server for the Vela React 19 + Tailwind CSS v4 design system"
  homepage "https://vela.leefast.com"
  version "1.0.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://vela.leefast.com/downloads/vela-darwin-arm64", using: :nounzip
      sha256 "56a132ba611258420744cffd6b4218139393e8f3c94a9314105e76c798bfb33e"
    end

    on_intel do
      url "https://vela.leefast.com/downloads/vela-darwin-amd64", using: :nounzip
      sha256 "11216587021581fcb7bb7d7cd798d7dd32b70209ebb02de8f1b3042f7b19f153"
    end
  end

  on_linux do
    on_arm do
      url "https://vela.leefast.com/downloads/vela-linux-arm64", using: :nounzip
      sha256 "5d1897cf8a0f2ba8a8dad5082418c20321befcbe8d3c88f6f0641d58fafb9ecd"
    end

    on_intel do
      url "https://vela.leefast.com/downloads/vela-linux-amd64", using: :nounzip
      sha256 "90d44a574dc862c5aa89b7f45c63bd87da6d668508f2e801e2cd517388998412"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "vela-#{os}-#{arch}" => "vela"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vela --version")
  end
end
