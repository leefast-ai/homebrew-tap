class LeefastAudit < Formula
  desc "Vibe-coding security, SEO and GEO audit CLI"
  homepage "https://audit.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://audit.leefast.com/downloads/leefast-audit-darwin-arm64", using: :nounzip
      sha256 "185fb4412c13e456cfa696af0cede9714af50839f8b7817f4e2beffe091b9b61"
    end

    on_intel do
      url "https://audit.leefast.com/downloads/leefast-audit-darwin-amd64", using: :nounzip
      sha256 "0f0ac1601242f2a584543da297b764b2455c31a43f1b7fec6b6ca4f94eb883c3"
    end
  end

  on_linux do
    on_arm do
      url "https://audit.leefast.com/downloads/leefast-audit-linux-arm64", using: :nounzip
      sha256 "cfa92d0df13aa07969a938b8d477afa8a9a9dae73b4e4704c1558ec382d3dc77"
    end

    on_intel do
      url "https://audit.leefast.com/downloads/leefast-audit-linux-amd64", using: :nounzip
      sha256 "0a2ab558b1e0bc93c39fc61ea13d93081372e0e6bd06b95fac43d081ba788a06"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-audit-#{os}-#{arch}" => "leefast-audit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-audit --version")
  end
end
