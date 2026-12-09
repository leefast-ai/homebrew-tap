class Mox < Formula
  desc "Single-binary local node runtime, E2EE relay, and CLI control plane for Leefast Mox"
  homepage "https://mox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_arm64.tar.gz"
      sha256 "d65d655d002fcded816d14a47defef6bb1f3b56e8f55e09a7df84822ab8112f2"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_amd64.tar.gz"
      sha256 "5de394564ffcacd88b1443149fc758961c4dfc7d56e0f4195faeef171a5ebdf2"
    end
  end

  on_linux do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_arm64.tar.gz"
      sha256 "a77e6f5fa4e823c120a9de2eed3a92b0ba9adb6fcf3344630e375ea33e347b63"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_amd64.tar.gz"
      sha256 "2ba7617674d98a3506faf7a9dfb761553a8af8de5b9cb6828e2f73b004be3d8a"
    end
  end

  def install
    bin.install "mox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mox version")
  end
end
