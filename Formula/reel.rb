class Reel < Formula
  desc "Agent-native product demo video director with Chrome CDP and FFmpeg rendering"
  homepage "https://reel.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://reel.leefast.com/api/v1/cli/downloads/reel-darwin-arm64", using: :nounzip
      sha256 "00974ac8c019742132039a4f5664ebb67b76667a730715aa2382a68e6198464c"
    end

    on_intel do
      url "https://reel.leefast.com/api/v1/cli/downloads/reel-darwin-amd64", using: :nounzip
      sha256 "db7994de750ab02fc22689fd7b09794f6d9923dffb01b515fdca6b43cd75d457"
    end
  end

  on_linux do
    on_arm do
      url "https://reel.leefast.com/api/v1/cli/downloads/reel-linux-arm64", using: :nounzip
      sha256 "d727a73aa5c47339f994b40032afba8733bea8335418650c5cb8ec9b855528c3"
    end

    on_intel do
      url "https://reel.leefast.com/api/v1/cli/downloads/reel-linux-amd64", using: :nounzip
      sha256 "882f5a6785a0951bb1050de19ba756094928bc9af5e761ea9116747ce5b2442d"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "reel-#{os}-#{arch}" => "reel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reel --version")
  end
end
