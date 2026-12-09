class Vela < Formula
  desc "CLI and local MCP server for the Vela React 19 + Tailwind CSS v4 design system"
  homepage "https://vela.leefast.com"
  version "1.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://vela.leefast.com/downloads/vela-darwin-arm64", using: :nounzip
      sha256 "37a282c8b30151691aaa85297f05a128caf7002870033db8754844e99a0348e4"
    end

    on_intel do
      url "https://vela.leefast.com/downloads/vela-darwin-amd64", using: :nounzip
      sha256 "840ff28531359123630d3e86112d953619eb6e4ce202dbf815ab8eb88d0aa1d0"
    end
  end

  on_linux do
    on_arm do
      url "https://vela.leefast.com/downloads/vela-linux-arm64", using: :nounzip
      sha256 "3d2e35f8f967ee4b589d363ecd4e01aced6739b57e44f112eb9b84dd6cb2cdc6"
    end

    on_intel do
      url "https://vela.leefast.com/downloads/vela-linux-amd64", using: :nounzip
      sha256 "bb51b31c8af9eefc38ac7cd1add94c79691692f7a00e5598c2edfabab8e0df30"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "vela-#{os}-#{arch}" => "vela"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vela --version")
  end
end
