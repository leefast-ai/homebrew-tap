class LeefastPixel < Formula
  desc "GPU background removal, upscale and store-screenshot CLI"
  homepage "https://pixel.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://pixel.leefast.com/downloads/leefast-pixel-darwin-arm64", using: :nounzip
      sha256 "990f9ba35c5e798e0a015b671826148361c2dafedb76e195ee872ccfb3708d64"
    end

    on_intel do
      url "https://pixel.leefast.com/downloads/leefast-pixel-darwin-amd64", using: :nounzip
      sha256 "5a6bb8c6e9ff839fa763b3513797190ac06033374767187bbab3706bdc4d854b"
    end
  end

  on_linux do
    on_arm do
      url "https://pixel.leefast.com/downloads/leefast-pixel-linux-arm64", using: :nounzip
      sha256 "127c87052e6a6bf8ef9a14f3132b06c5fe2c634a8da798fcd82deb3e879cbd6f"
    end

    on_intel do
      url "https://pixel.leefast.com/downloads/leefast-pixel-linux-amd64", using: :nounzip
      sha256 "877f8dec13aaf719168112c06ed505859bebec39cbd668230d2b0d769dd0ea86"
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
