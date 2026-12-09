class Launch < Formula
  desc "CLI scaffolder for the Go, React 19, and SQLite Leefast Launch SaaS starter"
  homepage "https://launch.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-darwin-arm64", using: :nounzip
      sha256 "1bebf4b1b110b579655e9d5e8b0531fe04d80b166fb04f706765fe4e33c30746"
    end

    on_intel do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-darwin-amd64", using: :nounzip
      sha256 "9fb5de13dd8366d314862a060ffb8c43d5b01aee8c826d838a01426c76b401fa"
    end
  end

  on_linux do
    on_arm do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-linux-arm64", using: :nounzip
      sha256 "2d76bf25e977ba42db5353af42ad1634af1fe8d0d62f5055061b80d2cffed0aa"
    end

    on_intel do
      url "https://launch.leefast.com/api/v1/cli/downloads/launch-linux-amd64", using: :nounzip
      sha256 "0c8e2b01dc412e677e95836a2a6fd898477ddf9e2f183e2748c4cc8df5d3d247"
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
