class LeefastPixel < Formula
  desc "GPU background removal, upscale and store-screenshot CLI"
  homepage "https://pixel.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://pixel.leefast.com/downloads/leefast-pixel-darwin-arm64", using: :nounzip
      sha256 "a316a3f34f8f84533c675bb53af794065c744961ff63c1f2815858c208d434ff"
    end

    on_intel do
      url "https://pixel.leefast.com/downloads/leefast-pixel-darwin-amd64", using: :nounzip
      sha256 "e16f5a7013d27b5eebfd7f7b589c3e35d47b3029e027be38a65244c876267baa"
    end
  end

  on_linux do
    on_arm do
      url "https://pixel.leefast.com/downloads/leefast-pixel-linux-arm64", using: :nounzip
      sha256 "bd73c3e51b5eff9076562f70904443c5e3aa5746d5288ecee1c224b30139f21b"
    end

    on_intel do
      url "https://pixel.leefast.com/downloads/leefast-pixel-linux-amd64", using: :nounzip
      sha256 "5ed6073dba396c10c7df17693ae4b24690576d64a3446085a5dee65811ead3c8"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-pixel-#{os}-#{arch}" => "leefast-pixel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-pixel --version")
  end
end
