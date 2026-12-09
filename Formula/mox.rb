class Mox < Formula
  desc "Single-binary local node runtime, E2EE relay, and CLI control plane for Leefast Mox"
  homepage "https://mox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_arm64.tar.gz"
      sha256 "10a9dedfb538972752654d89c19a72f6588b028d1af767cd5cc23b2d592ed613"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_amd64.tar.gz"
      sha256 "4eb95a742452b7a2c4f86777c812da9eab79362060d7d2a420870de3d500580d"
    end
  end

  on_linux do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_arm64.tar.gz"
      sha256 "dbd29bff882fbcf079e5b231fb7cd9f5cea9ea013e0be2159e58a2aa4cca6ccf"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_amd64.tar.gz"
      sha256 "c2fe64e197d6f301313419b89dcbfd0906e8636017aab484c4220f3800994633"
    end
  end

  def install
    bin.install "mox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mox version")
  end
end
