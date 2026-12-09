class Snap < Formula
  desc "Web design token extractor compiling sites to Tailwind v4, Vela, and SKILL.md"
  homepage "https://snap.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-arm64", using: :nounzip
      sha256 "88589f113d3c10f58f87edaaef22d9ca9928fae62380b2fce47d0e3209826a67"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-amd64", using: :nounzip
      sha256 "2be93209c8a9e66b58e1912b92daaf8fffa5800345082d4fd339382eabe1fa77"
    end
  end

  on_linux do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-arm64", using: :nounzip
      sha256 "ce979c003505c1f5914e605fe20029b97ab92b2d0658145d000183f64f8c7afb"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-amd64", using: :nounzip
      sha256 "f0325d33db1f0aa1de5e61d54e9bb57b5f80c33278d0664ffdf6f1667f287f5b"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "snap-#{os}-#{arch}" => "snap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snap --version")
  end
end
