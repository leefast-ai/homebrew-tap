class Snap < Formula
  desc "Web design token extractor compiling sites to Tailwind v4, Vela, and SKILL.md"
  homepage "https://snap.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-arm64", using: :nounzip
      sha256 "83d0d08513df876308d039c5ed99e6b3832c395c1a376b57e506292cdcd198d5"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-amd64", using: :nounzip
      sha256 "7f11b4416bcfca7cbd6f430485b4669d39b691b7f72108f2842c63057721476c"
    end
  end

  on_linux do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-arm64", using: :nounzip
      sha256 "5d526b85109b5d3dcf12fc27147c571863f92b952a22e75aff519ed008366677"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-amd64", using: :nounzip
      sha256 "0b350d9f8c95eacdc5876f934f781c6643ca22c6f4d2137f8e9c85ff147fac89"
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
