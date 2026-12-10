class Mox < Formula
  desc "Single-binary local node runtime, E2EE relay, and CLI control plane for Leefast Mox"
  homepage "https://mox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_arm64.tar.gz"
      sha256 "7650dbd256f415e53d65f14208a384473ec52bf3565312da6424efd72d1fdfbe"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_amd64.tar.gz"
      sha256 "568ea8485e6947a759a0bf427ca7b52f29a6a93315188130be12728abff666de"
    end
  end

  on_linux do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_arm64.tar.gz"
      sha256 "3981be6221ff28beaa7e26ce9110274b7ad9fdcdcd7da7cce885b5d7f23a916d"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_amd64.tar.gz"
      sha256 "f1e076a20dc2af37eb69016ebbbe9c4f8f3a5818b903a1719475f07d08197b88"
    end
  end

  def install
    bin.install "mox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mox version")
  end
end
