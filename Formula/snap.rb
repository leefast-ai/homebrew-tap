class Snap < Formula
  desc "Web design token extractor compiling sites to Tailwind v4, Vela, and SKILL.md"
  homepage "https://snap.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-arm64", using: :nounzip
      sha256 "f42d7c76c27a4a56fb0dc3a20e3c4cef36c665ba8a733e92499b309c70997ded"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-amd64", using: :nounzip
      sha256 "832ffe3dd11b0e759a1102a6e96e06ad2b9989f84b7d8036ece0a0bac96f7743"
    end
  end

  on_linux do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-arm64", using: :nounzip
      sha256 "640a3c37db6a79eb3a73874bfda852fd8be42ed555cc1839aa7ed50ef64f6a0b"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-amd64", using: :nounzip
      sha256 "ad64ae6d3caec954bc6b59684aba34df82ef0258a5b01448df050029097afb85"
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
