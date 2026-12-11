class Launch < Formula
  desc "CLI scaffolder for the Go, React 19, and SQLite Leefast Launch SaaS starter"
  homepage "https://launch.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-darwin-arm64", using: :nounzip
      sha256 "7d73b0b715a1c8990acf8b4f5314208fd31f531a7c15a711a5bd1648e971563e"
    end

    on_intel do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-darwin-amd64", using: :nounzip
      sha256 "e2012608357e320ff3377771faa01eadd7e43fe916ddb8d2a56c4c59b22138ef"
    end
  end

  on_linux do
    on_arm do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-linux-arm64", using: :nounzip
      sha256 "e6539fe530c0c3c3656ceca2064a92e7f5c2192ef5299dcd8c6678ebf0124c0f"
    end

    on_intel do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-linux-amd64", using: :nounzip
      sha256 "360ecafba21e686e7a1a1379f1142f1a82396bfa2a0e02f04f07b1a7f532ebcb"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "launch-#{os}-#{arch}" => "launch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/launch --version")
  end
end
