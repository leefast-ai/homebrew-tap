class Snap < Formula
  desc "Web design token extractor compiling sites to Tailwind v4, Vela, and SKILL.md"
  homepage "https://snap.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-arm64", using: :nounzip
      sha256 "1df7752219285f6222125bf242a8270f5923e715c68483a40dd169704ad202f7"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-darwin-amd64", using: :nounzip
      sha256 "ac33865b98184013a26aeb0531fdd96efca6cf75a4d84761963344180f85d8b5"
    end
  end

  on_linux do
    on_arm do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-arm64", using: :nounzip
      sha256 "716e89a08742baa27e01dcf83a1851332402fd54fdb1bfe140cb644d1e548adb"
    end

    on_intel do
      url "https://snap.leefast.com/api/v1/cli/downloads/snap-linux-amd64", using: :nounzip
      sha256 "740c8836cd265dc54bd3b897448b167fbf24505f87bf1b61010a5a455d43950d"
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
