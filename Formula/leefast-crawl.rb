class LeefastCrawl < Formula
  desc "Web-to-Markdown crawler CLI and self-host binary"
  homepage "https://crawl.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://crawl.leefast.com/downloads/leefast-crawl-darwin-arm64", using: :nounzip
      sha256 "f5585bd3a8d8fa0dae6aaf8fb1548fb581359ec91856ea58eaa0ec477b3ad2ac"
    end

    on_intel do
      url "https://crawl.leefast.com/downloads/leefast-crawl-darwin-amd64", using: :nounzip
      sha256 "e148aea7877f7445d2a9628adb16448ae3b6e1508ff4f4cc6948a1c5eae55a9f"
    end
  end

  on_linux do
    on_arm do
      url "https://crawl.leefast.com/downloads/leefast-crawl-linux-arm64", using: :nounzip
      sha256 "d7c6d344d791e27dc9c0d82ba21541c92bccda0306bafa6e4abc3683e01134d4"
    end

    on_intel do
      url "https://crawl.leefast.com/downloads/leefast-crawl-linux-amd64", using: :nounzip
      sha256 "d7f2a62c1e7eff70519ac3bb76e113ee0af70b4dbd5301a105d231280207f528"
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
