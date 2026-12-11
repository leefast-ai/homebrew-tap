class Mox < Formula
  desc "Single-binary local node runtime, E2EE relay, and CLI control plane for Leefast Mox"
  homepage "https://mox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_arm64.tar.gz"
      sha256 "875ca74906a1733df8ffe83914cf1a2e4c62d8443b1a2e4261ea1679e43bc15b"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_amd64.tar.gz"
      sha256 "364ab34d5d034b86c8a1ee7ee0c443f4e2635cc89a3b05515444ccd27a291c10"
    end
  end

  on_linux do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_arm64.tar.gz"
      sha256 "393f8dba335828a07109251001036eeb4cf1d7093464cbfab3f39e115655d678"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_amd64.tar.gz"
      sha256 "95b47787cbe650ed84f68a7be1d0e68e394a3ac4aacf6f0c4ea7ae77b3d16885"
    end
  end

  def install
    bin.install "mox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mox version")
  end
end
